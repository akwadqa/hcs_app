import 'package:hcs/features/Home/Employees/data/datasources/employees_remote_datasource.dart';
import 'package:hcs/features/Home/Employees/data/models/employees_model.dart';
import 'package:hcs/features/Home/Employees/data/models/get_employees_params.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/network/exception/dio_exceptions.dart';
import 'package:hcs/src/network/services/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'employees_repository.g.dart';

@Riverpod(keepAlive: true)
EmployeesRepository employeesRepository(Ref ref) => EmployeesRepository(
  EmployeesRemoteDatasource(ref.watch(networkServiceProvider)),
);

class EmployeesRepository {
  EmployeesRepository(this._remoteDatasource);

  final EmployeesRemoteDatasource _remoteDatasource;

  static const String _getEmployeesError = 'Failed to Get Employees';

  Future<ApiResponse<List<Employee>>> getEmployees({
    required GetEmployeesParams getEmployeesParams,
  }) async {
    final result = await _remoteDatasource.getEmployees(getEmployeesParams);
    if (!result.hasSucceeded) {
      throw AppException(result.message ?? _getEmployeesError);
    }
    return result;
  }
}
