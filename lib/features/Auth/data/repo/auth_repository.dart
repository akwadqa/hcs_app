import 'package:hcs/features/Auth/data/datasources/auth_remote_datasource.dart';
import 'package:hcs/features/Auth/data/models/login_params.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repository.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) =>
    AuthRepository(AuthRemoteDatasource(ref.watch(networkServiceProvider)));

class AuthRepository {
  final AuthRemoteDatasource _remoteDatasource;

  AuthRepository(this._remoteDatasource);

  /// Returns `(token, fullName)`.
  Future<(String, String)> login(LoginParams params) async {
    final response = await _remoteDatasource.login(params);
    final token = response.data?.token;
    if (token == null) throw AppException(response.message);
    return (token, response.fullName ?? '');
  }

  Future<bool> forgotPassword(String email) async {
    await _remoteDatasource.forgotPassword(email);
    return true;
  }
}
