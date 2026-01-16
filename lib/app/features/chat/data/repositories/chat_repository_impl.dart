import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';
import 'package:dio/dio.dart';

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

    await _apiCaller.get(
      url: '${AppUrls.authorized}/chats/$chatId/messages',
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
  Future<ChatMessage> sendTextMessage({
    required int chatId,
    required String content,
  }) async {
    ChatMessage? sentMessage;
    final user = await _authService.user;
    final senderId = user?.id ?? 0;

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
        if (data != null) {
          sentMessage = ChatMessage.fromGraphQL(
            data,
            chatId,
          );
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

    if (sentMessage == null) {
      throw Exception(
        'Failed to send message',
      );
    }

    return sentMessage!;
  }

  @override
  Future<ChatMessage> sendImageMessage({
    required int chatId,
    required String imagePath,
  }) async {
    ChatMessage? sentMessage;
    final token = await _authService.token;

    final formData = FormData.fromMap(
      {
        'type': 'image',
        'image': await MultipartFile.fromFile(
          imagePath,
        ),
      },
    );

    await _apiCaller.postFormData(
      url: '${AppUrls.authorized}/chats/$chatId/messages',
      token: token,
      data: formData,
      onSuccess: (
        dynamic result,
      ) {
        final data = result['data'] as Map<String, dynamic>?;
        if (data != null) {
          sentMessage = ChatMessage.fromJson(
            data,
          );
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

    if (sentMessage == null) {
      throw Exception(
        'Failed to send image',
      );
    }

    return sentMessage!;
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
    final token = await _authService.token;

    await _apiCaller.delete(
      url: '${AppUrls.authorized}/chats/$chatId',
      token: token,
      data: {},
      onSuccess: (
        _,
      ) {},
      onError: (
        _,
        message,
      ) {
        throw Exception(
          message,
        );
      },
    );
  }

  @override
  Future<void> requestReview({
    required int chatId,
  }) async {
    final token = await _authService.token;

    await _apiCaller.post(
      url: '${AppUrls.authorized}/chats/$chatId/request-review',
      token: token,
      data: {},
      onSuccess: (
        _,
      ) {},
      onError: (
        _,
        message,
      ) {
        throw Exception(
          message,
        );
      },
    );
  }

  @override
  Future<void> submitReview({
    required int chatId,
    required int rating,
    required String comment,
  }) async {
    final token = await _authService.token;

    await _apiCaller.post(
      url: '${AppUrls.authorized}/chats/$chatId/review',
      token: token,
      data: {
        'rating': rating,
        'comment': comment,
      },
      onSuccess: (
        _,
      ) {},
      onError: (
        _,
        message,
      ) {
        throw Exception(
          message,
        );
      },
    );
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
  Future<List<Chat>> fetchChatsGraphQL() async {
    final List<Chat> chats = [];

    await _graphQLService.query(
      path: AppUrls.authorized,
      document: GraphQLChatQueries.fetchChats,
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
}
