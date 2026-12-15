import 'package:hcs/features/Home/Availability/data/datasources/availability_remote_datasource.dart';
import 'package:hcs/features/Home/Availability/data/models/packages_model.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'availability_repo.g.dart';

@Riverpod(keepAlive: true)
AvailabilityRepository availabilityRepository(Ref ref) =>
    AvailabilityRepository(
      AvailabilityRemoteDatasource(ref.watch(networkServiceProvider)),
    );

class AvailabilityRepository {
  AvailabilityRepository(this._remoteDatasource);

  final AvailabilityRemoteDatasource _remoteDatasource;

  static const String _getPackagesError = 'Failed to Get Packages';

  Future<List<PackagesData>> getPackages() async {
    final result = await _remoteDatasource.getPackages();
    if (!result.hasSucceeded) {
      throw AppException(result.message ?? _getPackagesError);
    }
    return result.data ?? [];
  }
}
