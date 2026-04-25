import 'package:ads_mah_mobile/app/core/utils/media/app_image_video_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/constants/ads_constants.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../domain/entities/chat.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/repositories/i_chat_repository.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service.dart';
import 'package:ads_mah_mobile/app/graph_ql/chat/graph_ql_chat_mutations.dart';
import 'package:ads_mah_mobile/app/graph_ql/chat/graph_ql_chat_queries.dart';

/// Implementation of [IChatRepository] using API calls.
class ChatRepositoryImpl implements IChatRepository {
  final ApiCaller _apiCaller;
  final AuthService _authService;
  final GraphQLService _graphQLService;

  ChatRepositoryImpl({
    required ApiCaller apiCaller,
    required AuthService authService,
    required GraphQLService graphQLService,
  })  : _apiCaller = apiCaller,
        _authService = authService,
        _graphQLService = graphQLService;

  @override
  Future<List<Chat>> getChats() async {
    final List<Chat> chats = [];
    final token = await _authService.token;

    await _apiCaller.get(
      url: '${AppUrls.authorized}/chats',
      token: token,
      onSuccess: (
        dynamic result,
      ) {
        dynamic dataList;
        if (result is List) {
          dataList = result;
        } else if (result is Map) {
          dataList = result['data'] ?? result['chats'] ?? result['items'];
        }

        if (dataList is List) {
          for (final item in dataList) {
            try {
              if (item is Map<String, dynamic>) {
                chats.add(
                  Chat.fromJson(
                    item,
                  ),
                );
              }
            } catch (e) {
              print('Error mapping Chat from REST: $e - Item: $item');
            }
          }
        }
      },
      onError: (
        _,
        message,
      ) {
        throw Exception(
          message,
        );
      },
    );

    return chats;
  }

  @override
  Future<List<ChatMessage>> getChatMessages({
    required int chatId,
    int? beforeMessageId,
    int limit = 20,
  }) async {
    final List<ChatMessage> messages = [];
    final token = await _authService.token;

    final queryParams = <String, dynamic>{
      'limit': limit,
    };
    if (beforeMessageId != null) {
      queryParams['before'] = beforeMessageId;
    }

    final url = '${AppUrls.authorized}/chats/$chatId/messages';
    debugPrint('🌐 ChatRepository: GET $url params: $queryParams');

    await _apiCaller.get(
      url: url,
      token: token,
      queryParameters: queryParams,
      onSuccess: (
        dynamic result,
      ) {
        dynamic dataList;
        if (result is List) {
          dataList = result;
        } else if (result is Map) {
          dataList = result['data'] ?? result['messages'] ?? result['items'];
        }

        if (dataList is List) {
          for (final item in dataList) {
            try {
              if (item is Map<String, dynamic>) {
                messages.add(
                  ChatMessage.fromJson(
                    item,
                  ),
                );
              }
            } catch (e) {
              print('Error mapping ChatMessage from REST: $e - Item: $item');
            }
          }
        }
      },
      onError: (
        _,
        message,
      ) {
        throw Exception(
          message,
        );
      },
    );

    return messages;
  }

  @override
  Future<List<ChatMessage>> getChatMessagesGraphQL({
    required int chatId,
    int? lastMessageId,
  }) async {
    final List<ChatMessage> messages = [];

    final variables = {
      'chatId': chatId,
      'lastMessageId': lastMessageId ?? 0,
    };
    debugPrint(
      '🔍 ChatRepository: GraphQL fetchMoreMessages variables: $variables',
    );

    await _graphQLService.query(
      path: AppUrls.authorized,
      document: GraphQLChatQueries.fetchMoreMessages,
      variables: variables,
      onSuccess: (
        result,
      ) async {
        dynamic chatsList;
        if (result is List) {
          chatsList = result;
        } else {
          chatsList = result['chatMessages'] ?? result['data'];
        }

        if (chatsList is List) {
          for (final chatData in chatsList) {
            if (chatData is Map<String, dynamic>) {
              messages.add(
                ChatMessage.fromGraphQL(
                  chatData,
                  chatId,
                ),
              );
            }
          }
        }
      },
      onFailure: (
        message,
      ) async {
        throw Exception(
          message,
        );
      },
    );

    return messages;
  }

  @override
  Future<ChatMessage> sendTextMessage({
    required int chatId,
    required String content,
  }) async {
    final user = await _authService.user;
    final senderId = user?.id ?? 0;

    bool isSuccess = false;
    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.createChatMessage,
      variables: {
        'chatId': chatId,
        'senderId': senderId,
        'type': 'text',
        'content': content,
      },
      onSuccess: (
        result,
      ) async {
        final data = result['createChatMessage'] as Map<String, dynamic>?;
        if (data != null && (data['status'] == 'success' || data['status'] == 'true' || data['status'] == true)) {
          isSuccess = true;
        }
      },
      onFailure: (
        message,
      ) async {
        throw Exception(
          message,
        );
      },
    );

    if (!isSuccess) {
      throw Exception(
        'Failed to send message',
      );
    }

    // Since we don't get the message back, we return a local one.
    // The controller will handle optimistic UI.
    return ChatMessage(
      id: -DateTime.now().millisecondsSinceEpoch, // Use negative timestamp as a temporary ID
      chatId: chatId,
      senderId: senderId,
      content: content,
      type: ChatMessageType.text,
      imageUrl: null,
      createdAt: DateTime.now(),
      readAt: null,
      status: MessageStatus.sent,
    );
  }

  @override
  Future<ChatMessage> sendImageMessage({
    required int chatId,
    required String imagePath,
  }) async {
    final user = await _authService.user;
    final senderId = user?.id ?? 0;
    final token = await _authService.token;

    // Compress image before upload
    final webp = await AppImageVideoUtils.xFileToWebpXFileWithCompress(
      originalFile: XFile(imagePath),
      maxWidth: AdsConstants.webpMaxImageWidth,
      maxHeight: AdsConstants.webpMaxImageHeight,
    );

    if (webp == null) {
      throw Exception('Failed to compress image');
    }

    final data = FormData.fromMap(
      {
        'operations': jsonEncode(
          {
            'query': GraphQLChatMutations.createChatImageMessage,
            'variables': {
              'chatId': chatId,
              'senderId': senderId,
              'type': 'image',
              'content': 'Sent an image',
              'file': null,
            },
          },
        ),
        'operationName': 'sendMessage',
        'map': jsonEncode(
          {
            'file': ['variables.file'],
          },
        ),
        'file': await MultipartFile.fromFile(
          webp.path,
          filename: webp.path.split('/').last,
        ),
      },
    );

    bool isSuccess = false;
    String? errorMessage;

    await _apiCaller.postFormData(
      url: AppUrls.authorized,
      token: token,
      data: data,
      onSuccess: (dynamic result) {
        final data = result['data'] as Map<String, dynamic>?;
        final response = data?['createChatMessage'] as Map<String, dynamic>?;
        if (response != null && (response['status'] == 'success' || response['status'] == 'true' || response['status'] == true)) {
          isSuccess = true;
        } else {
          errorMessage = response?['message']?.toString();
        }
      },
      onError: (_, message) {
        throw Exception(message);
      },
    );

    if (!isSuccess) {
      throw Exception(errorMessage ?? 'Failed to send image');
    }

    return ChatMessage(
      id: -DateTime.now().millisecondsSinceEpoch,
      chatId: chatId,
      senderId: senderId,
      content: 'Sent an image',
      type: ChatMessageType.image,
      imageUrl: imagePath,
      createdAt: DateTime.now(),
      readAt: null,
      status: MessageStatus.sent,
    );
  }

  @override
  Future<void> markChatAsRead({
    required int chatId,
    required int receiverId,
  }) async {
    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.markChatAsRead,
      variables: {
        'id': chatId,
        'receiverId': receiverId,
      },
      onSuccess: (
        _,
      ) async {},
      onFailure: (
        message,
      ) async {
        throw Exception(
          message,
        );
      },
    );
  }

  @override
  Future<void> deleteChat({
    required int chatId,
  }) async {
    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.deleteChats,
      variables: {
        'ids': [chatId],
      },
      onSuccess: (
        _,
      ) async {},
      onFailure: (
        message,
      ) async {
        throw Exception(
          message,
        );
      },
    );
  }

  @override
  Future<void> deleteChats({
    required List<int> chatIds,
  }) async {
    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.deleteChats,
      variables: {
        'ids': chatIds,
      },
      onSuccess: (
        _,
      ) async {},
      onFailure: (
        message,
      ) async {
        throw Exception(
          message,
        );
      },
    );
  }

  @override
  Future<void> requestReview({
    required int chatId,
    required int receiverId,
  }) async {
    final user = await _authService.user;
    if (user == null) throw Exception('User not authenticated');

    bool isSuccess = false;
    String? errorMessage;

    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.requestUserReview,
      variables: {
        'chatId': chatId,
        'userId': user.id,
        'targetId': receiverId,
      },
      onSuccess: (result) async {
        final data = result['reviewRequest'] as Map<String, dynamic>?;
        if (data != null && (data['status'] == 'success' || data['status'] == 'true' || data['status'] == true)) {
          isSuccess = true;
        } else {
          errorMessage = data?['message']?.toString();
        }
      },
      onFailure: (
        message,
      ) async {
        throw Exception(
          message,
        );
      },
    );

    if (!isSuccess) {
      throw Exception(
        errorMessage ?? 'Failed to request review',
      );
    }
  }

  @override
  Future<void> ignoreReview({
    required int chatId,
    required int receiverId,
  }) async {
    final user = await _authService.user;
    if (user == null) throw Exception('User not authenticated');

    bool isSuccess = false;
    String? errorMessage;

    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.deleteReviewRequest,
      variables: {
        'userId': receiverId, // user who requested is the target of deletion
        'targetId': user.id, // we are the ones who were requested
      },
      onSuccess: (result) async {
        final data = result['deleteReviewRequest'] as Map<String, dynamic>?;
        if (data != null && (data['status'] == 'success' || data['status'] == 'true' || data['status'] == true)) {
          isSuccess = true;
        } else {
          errorMessage = data?['message']?.toString();
        }
      },
      onFailure: (message) async {
        throw Exception(message);
      },
    );

    if (!isSuccess) {
      throw Exception(
        errorMessage ?? 'Failed to ignore review',
      );
    }
  }

  @override
  Future<void> submitReview({
    required int chatId,
    required int receiverId,
    required int rating,
    required String comment,
  }) async {
    final user = await _authService.user;
    if (user == null) throw Exception('User not authenticated');

    bool isSuccess = false;
    String? errorMessage;

    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.submitUserReview,
      variables: {
        'chatId': chatId,
        'userId': user.id,
        'targetId': receiverId,
        'rating': rating,
        'text': comment,
      },
      onSuccess: (result) async {
        final data = result['review'] as Map<String, dynamic>?;
        if (data != null && (data['status'] == 'success' || data['status'] == 'true' || data['status'] == true)) {
          isSuccess = true;
        } else {
          errorMessage = data?['message']?.toString();
        }
      },
      onFailure: (message) async {
        throw Exception(message);
      },
    );

    if (!isSuccess) {
      throw Exception(
        errorMessage ?? 'Failed to submit review',
      );
    }
  }

  @override
  Future<void> startChat({
    required int adId,
    required int senderId,
    required String content,
  }) async {
    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.sendMessage,
      variables: {
        'adId': adId,
        'senderId': senderId,
        'content': content,
      },
      onSuccess: (
        _,
      ) async {},
      onFailure: (
        message,
      ) async {
        throw Exception(
          message,
        );
      },
    );
  }

  @override
  Future<List<Chat>> fetchChatsGraphQL({
    required int currentUserId,
    int offset = 0,
  }) async {
    final List<Chat> chats = [];

    await _graphQLService.query(
      path: AppUrls.authorized,
      document: GraphQLChatQueries.fetchChats,
      variables: {
        'offset': offset,
      },
      onSuccess: (
        result,
      ) async {
        dynamic chatsList;
        if (result is List) {
          chatsList = result;
        } else {
          chatsList = result['chats'] ?? result['data'];
        }

        if (chatsList is List) {
          for (final chatData in chatsList) {
            if (chatData is Map<String, dynamic>) {
              chats.add(
                Chat.fromGraphQL(
                  chatData,
                  currentUserId,
                ),
              );
            }
          }
        }
      },
      onFailure: (
        message,
      ) async {
        throw Exception(
          message,
        );
      },
    );

    return chats;
  }

  @override
  Future<void> blockUser({
    required int userId,
  }) async {
    final currentUser = await _authService.user;
    if (currentUser == null) throw Exception('User not authenticated');

    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.createBlocklistEntry,
      variables: {
        'blockingUserId': currentUser.id,
        'blockedUserId': userId,
      },
      onSuccess: (_) async {},
      onFailure: (message) async {
        throw Exception(message);
      },
    );
  }

  @override
  Future<void> unblockUser({
    required int userId,
  }) async {
    final currentUser = await _authService.user;
    if (currentUser == null) throw Exception('User not authenticated');

    await _graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLChatMutations.deleteBlocklistEntry,
      variables: {
        'blockingUserId': currentUser.id,
        'blockedUserId': userId,
      },
      onSuccess: (_) async {},
      onFailure: (message) async {
        throw Exception(message);
      },
    );
  }
}
