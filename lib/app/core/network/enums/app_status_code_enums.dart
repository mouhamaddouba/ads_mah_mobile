import 'package:collection/collection.dart';

enum AppStatusCodeEnum {
// static const urlNotFound = 'urlNotFound';
// static const noInternetConnection = 'noInternetConnection';
// static const supportInformation = 'supportInformation';

  success(
    code: 200,
    messageKey: 'success',
  ),
  badRequest(
    code: 400,
    messageKey: 'badRequest',
  ),
  unAuthorized(
    code: 401,
    messageKey: 'unAuthorized',
  ),
  forbidden(
    code: 403,
    messageKey: 'forbidden',
  ),
  notFound(
    code: 404,
    messageKey: 'notFound',
  ),
  conflict(
    code: 409,
    messageKey: 'conflict',
  ),
  unprocessableEntity(
    code: 422,
    messageKey: 'unprocessableEntity',
  ),
  internalServerError(
    code: 500,
    messageKey: 'internalServerError',
  );

  final int code;
  final String messageKey; // Needs to be translated

  const AppStatusCodeEnum({
    required this.code,
    required this.messageKey,
  });

  factory AppStatusCodeEnum.from({
    required int code,
  }) =>
      AppStatusCodeEnum.values.firstWhereOrNull(
        (element) => element.code == code,
      ) ??
      AppStatusCodeEnum.badRequest;

  static bool isSuccess({
    required int code,
  }) =>
      code >= 200 && code < 300;
}