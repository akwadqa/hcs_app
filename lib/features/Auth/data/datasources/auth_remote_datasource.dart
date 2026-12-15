import 'package:dio/dio.dart';
import 'package:hcs/features/Auth/data/models/login_params.dart';
import 'package:hcs/features/Auth/data/models/login_response_model.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/network_service.dart';

class AuthRemoteDatasource {
  final NetworkService _networkService;

  AuthRemoteDatasource(this._networkService);

  static const int _successStatus = 200;
  static const String _emailKey = 'email';
  static const String _passwordKey = 'password';
  static const String _actionKey = 'action';
  static const String _supervisorAction = 'supervisor';
  static const String _messageKey = 'message';
  static const String _unknownError = 'An unknown error occurred';

  Future<LoginResponse> login(LoginParams params) async {
    final Response response = await _networkService.post(
      ApiConstance.loginPath,
      data: FormData.fromMap({
        _emailKey: params.email,
        _passwordKey: params.pass,
        _actionKey: _supervisorAction,
      }),
    );
    _ensureSuccess(response);
    return LoginResponse.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> forgotPassword(String email) async {
    final Response response = await _networkService.post(
      ApiConstance.forgotPassword(email),
      data: FormData.fromMap({_emailKey: email}),
    );
    _ensureSuccess(response);
  }

  void _ensureSuccess(Response response) {
    if (response.statusCode == _successStatus) return;
    final body = response.data;
    final message = body is Map ? body[_messageKey]?.toString() : null;
    throw AppException(message ?? response.statusMessage ?? _unknownError);
  }
}
