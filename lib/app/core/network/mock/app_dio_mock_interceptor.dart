import 'dart:convert';

import 'package:dio/dio.dart';

import '../../values/constants/app_urls.dart';
import 'app_mock_config.dart';
import 'mock_database.dart';
import 'mock_graphql_link.dart';

/// Answers the REST calls of the app (auth, user, multipart GraphQL uploads) from the mock backend.
///
/// Added as the first interceptor of [ApiCaller]'s Dio when [AppMockConfig.useMockApi] is on,
/// so no request ever leaves the device.
class AppDioMockInterceptor extends Interceptor {
  final MockGraphQLLink graphQLLink;

  AppDioMockInterceptor({
    MockGraphQLLink? graphQLLink,
  }) : graphQLLink = graphQLLink ?? MockGraphQLLink(latency: Duration.zero);

  MockDatabase get _db => MockDatabase.instance;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await Future<void>.delayed(AppMockConfig.latency);

    final path = _relativePath(options);
    final body = _body(options.data);

    try {
      final (status, data) = _route(
        method: options.method.toUpperCase(),
        path: path,
        body: body,
        options: options,
      );

      handler.resolve(
        Response<dynamic>(
          requestOptions: options,
          statusCode: status,
          data: data,
        ),
      );
    } catch (exception) {
      handler.resolve(
        Response<dynamic>(
          requestOptions: options,
          statusCode: 500,
          data: {
            'isSuccess': false,
            'key': 'mockError',
            'message': exception.toString(),
          },
        ),
      );
    }
  }

  String _relativePath(RequestOptions options) {
    var path = options.path;
    if (path.startsWith('http')) {
      path = path.replaceFirst(AppUrls.apiUrl, '');
    }
    return path.replaceAll(RegExp(r'^/+'), '');
  }

  Map<String, dynamic> _body(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is FormData) {
      return {
        for (final field in data.fields) field.key: field.value,
      };
    }
    if (data is String && data.isNotEmpty) {
      try {
        return (jsonDecode(data) as Map).cast<String, dynamic>();
      } catch (_) {}
    }
    return {};
  }

  int? _userIdFromToken(RequestOptions options) {
    final header = options.headers['Authorization']?.toString() ?? '';
    final match = RegExp(r'mock-token-(\d+)').firstMatch(header);
    return match == null ? _db.loggedInUserId : int.tryParse(match.group(1)!);
  }

  Map<String, dynamic> _restUser(int id) {
    final u = _db.users[id]!;
    return {
      'id': id,
      'email': u['email'],
      'personal_title': 'mr',
      'first_name': (u['username'] as String).split(' ').first,
      'last_name': (u['username'] as String).split(' ').skip(1).join(' '),
      'username': u['username'],
      'date_of_birth': '1998-05-14',
      'created_at': '${u['memberSince']}-01-01 10:00:00',
      'deleted_at': null,
      'email_verified_at': '${u['memberSince']}-01-01 10:05:00',
      'last_seen_at': MockDatabase.formatDate(DateTime.now()),
      'pwd_updated_at': '2025-01-01 10:00:00',
      'updated_at': MockDatabase.formatDate(DateTime.now()),
      'unread_messages_count': 2,
      'bio': u['bio'],
      'address': u['address'],
      'is_online': true,
      'mfa_required': u['mfaRequired'] == true,
      'profile_pic': u['profilePic'],
      'blocked_users': <int>[],
      'governorate': {'id': 2, 'name': 'حلب'},
      'city': {'id': 21, 'name': 'الفرقان'},
      'area': {'id': 211, 'name': 'الفرقان الشمالي'},
    };
  }

  (int, dynamic) _route({
    required String method,
    required String path,
    required Map<String, dynamic> body,
    required RequestOptions options,
  }) {
    // Multipart GraphQL (createAd / updateAd / profile picture / chat image)
    if (path == AppUrls.authorized && body.containsKey('operations')) {
      final operations = (jsonDecode(body['operations'] as String) as Map).cast<String, dynamic>();
      final result = graphQLLink.executeToJson(
        query: operations['query'] as String,
        operationName: operations['operationName'] as String?,
        variables: ((operations['variables'] as Map?) ?? const {}).cast<String, dynamic>(),
      );
      return (200, result);
    }

    switch (path) {
      case 'auth/login':
        final email = body['email']?.toString().trim().toLowerCase() ?? '';
        final password = body['password']?.toString() ?? '';
        final user = _db.users.values.where((u) => (u['email'] as String).toLowerCase() == email);
        if (user.isEmpty || password != AppMockConfig.demoPassword) {
          return (
            422,
            {
              'message': 'البريد الإلكتروني أو كلمة المرور غير صحيحة. جرّب ${AppMockConfig.demoEmail} / ${AppMockConfig.demoPassword}',
              'errors': {
                'email': ['البريد الإلكتروني أو كلمة المرور غير صحيحة'],
              },
            },
          );
        }
        final id = user.first['id'] as int;
        _db.loggedInUserId = id;
        return (200, 'mock-token-$id');
      case 'user':
        final id = _userIdFromToken(options) ?? MockDatabase.currentUserId;
        _db.loggedInUserId = id;
        return (200, _restUser(id));
      case 'auth/logout':
        _db.loggedInUserId = null;
        return (200, {'status': true, 'message': 'تم تسجيل الخروج'});
      case 'auth/register':
      case 'auth/otp':
      case 'auth/verify':
      case 'auth/reset-password':
        return (200, {'status': true, 'message': 'تم بنجاح'});
      case 'authorized/chats':
        return (200, <dynamic>[]);
    }

    // Generic success envelope for the template endpoints the app does not really use.
    return (
      200,
      {
        'isSuccess': true,
        'key': '',
        'message': '',
        'data': null,
        'status': true,
      },
    );
  }
}
