import 'package:dio/dio.dart';
import 'package:hcs/features/app/domain/version_update.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/services/network_service.dart';

class AppDataSource {
  final NetworkService _networkService;

  AppDataSource(this._networkService);

  static const int _successStatus = 200;
  static const String _appVersionKey = 'app_version';
  static const String _loadError = 'Failed to load data';

  Future<ApiResponse<VersionUpdate>> getAppVersion() async {
    final Response response = await _networkService.get(
      ApiConstance.getVersion,
      queryParameters: {},
    );

    final body = response.data;
    if (body == null || response.statusCode != _successStatus) {
      throw Exception(_loadError);
    }

    return ApiResponse.fromJson(
      body as Map<String, dynamic>,
      (json) => VersionUpdate.fromJson(json as Map<String, dynamic>),
      dataKey: _appVersionKey,
    );
  }
}
