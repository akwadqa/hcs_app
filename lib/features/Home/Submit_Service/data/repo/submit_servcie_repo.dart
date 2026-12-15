import 'package:hcs/features/Home/Submit_Service/data/datasources/submit_service_remote_data_source.dart';
import 'package:hcs/features/Home/Submit_Service/data/models/submit_service_params.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'submit_servcie_repo.g.dart';

@Riverpod(keepAlive: true)
SubmitServiceRepository submitServiceRepository(Ref ref) =>
    SubmitServiceRepository(
      SubmitServiceRemoteDataSource(ref.watch(networkServiceProvider)),
    );

class SubmitServiceRepository {
  SubmitServiceRepository(this._remoteDataSource);

  final SubmitServiceRemoteDataSource _remoteDataSource;

  Future<bool> submitService(SubmitServiceParams data) async {
    try {
      return await _remoteDataSource.submitService(data);
    } catch (error) {
      throw AppException(error.toString());
    }
  }
}
