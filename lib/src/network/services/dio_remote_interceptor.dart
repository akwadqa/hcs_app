import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/Auth/application/auth_service.dart';
import 'package:hcs/features/Auth/presentation/controller/auth_controller.dart';
import 'package:hcs/src/constants/keys.dart';
import 'package:hcs/src/localization/current_language.dart';
import 'package:hcs/src/routing/app_router.gr.dart';
import 'package:hcs/src/routing/app_router_provider.dart';

import '../exception/dio_exceptions.dart';

/// Adds auth/language headers and maps Dio errors to typed [ApiException]s.
class RemoteInterceptor extends Interceptor {
  RemoteInterceptor(this.ref);

  final Ref ref;

  static const String _authorizationHeader = 'Authorization';
  static const String _languageHeader = 'Accept-Language';
  static const String _tokenPrefix = 'token';
  static const String _messageKey = 'message';
  static const String _excTypeKey = 'exc_type';
  static const String _permissionError = 'PermissionError';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final prefs = ref.read(sharedPreferencesProvider).requireValue;
    final token = prefs.getString(Keys.token);
    if (token != null) {
      options.headers[_authorizationHeader] = '$_tokenPrefix $token';
    }
    options.headers[_languageHeader] = ref.read(currentLanguageProvider);
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final statusCode = err.response?.statusCode;
    final responseData = err.response?.data;
    final body = responseData is Map ? responseData : null;

    if (_isUnauthorized(statusCode, body)) {
      ref.read(authControllerProvider.notifier).logout();
      ref.read(appRouterProvider).replaceAll([const LoginRoute()]);
    }

    if (err.type == DioExceptionType.cancel) {
      handler.next(err);
      return;
    }
    handler.reject(_mapError(err, statusCode, body?[_messageKey]?.toString()));
  }

  bool _isUnauthorized(int? statusCode, Map? body) {
    final excType = body?[_excTypeKey]?.toString() ?? '';
    return statusCode == 401 || excType.contains(_permissionError);
  }

  DioException _mapError(DioException err, int? statusCode, String? message) {
    final request = err.requestOptions;
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return DeadlineExceededException(request, message);
      case DioExceptionType.badResponse:
        return switch (statusCode) {
          400 => BadRequestException(request, message),
          401 => UnauthorizedException(request, message),
          403 => AccessForbiddenException(request, message),
          404 => NotFoundException(request, message),
          409 => ConflictException(request, message),
          422 => UnprocessableEntityException(request, message),
          500 => InternalServerErrorException(request, message),
          _ => BadResponseException(request, message),
        };
      case DioExceptionType.unknown:
        return NoInternetConnectionException(request, message);
      case DioExceptionType.badCertificate:
        return BadCertificateException(request, message);
      case DioExceptionType.connectionError:
        return ConnectionErrorException(request, message);
      case DioExceptionType.cancel:
        return err;
    }
  }
}
