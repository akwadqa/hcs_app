import 'package:hcs/features/Home/Employees/data/models/employees_model.dart';
import 'package:hcs/features/Home/Employees/data/models/get_employees_params.dart';
import 'package:hcs/src/constants/Api/api_response.dart';
import 'package:hcs/src/constants/api_constance.dart';
import 'package:hcs/src/network/services/network_service.dart';

class EmployeesRemoteDatasource {
  EmployeesRemoteDatasource(this._networkService);

  final NetworkService _networkService;

  Future<ApiResponse<List<Employee>>> getEmployees(
    GetEmployeesParams params,
  ) async {
    final response = await _networkService.get(
      ApiConstance.getEmployees(
        serviceType: params.serviceType,
        date: params.date,
        shift: params.shift,
        serviceCategory: params.serviceCategory,
        days: params.days,
        employeeName: params.employeeName,
        overTimeHours: params.overtimeHours,
        page: params.page.toString(),
      ),
    );
    return ApiResponse.fromJson(
      response.data as Map<String, dynamic>,
      (json) => (json as List)
          .map((e) => Employee.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
