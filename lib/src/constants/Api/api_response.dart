import 'package:hcs/src/constants/Api/pagination.dart';

/// Envelope of every Frappe `highclass.api.*` response:
/// `{status_code, error, message, data, pagination}`.
class ApiResponse<T> {
  ApiResponse(this.status, this.message, this.data, this.pagination);

  ApiResponse.success({this.message, this.data, this.pagination})
    : status = _successStatus;

  ApiResponse.error({this.message, this.error})
    : status = null,
      data = null,
      pagination = null;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT, {
    String? dataKey,
  }) {
    try {
      final statusCode = json[_statusCodeKey] ?? json[_statusKey];
      final hasError =
          json[_errorKey] == _errorFlag ||
          (statusCode != null && statusCode != _successStatus);

      if (hasError) {
        return ApiResponse<T>.error(
          message: json[_messageKey]?.toString() ?? _unknownError,
          error: json[_errorKey],
        );
      }
      if (dataKey != null) {
        return ApiResponse.success(
          message: json[_messageKey],
          data: fromJsonT(json[_dataKey][dataKey]),
        );
      }
      if (T.toString() == 'void') {
        return ApiResponse<T>.success(message: json[_messageKey]);
      }
      final pagination = json[_paginationKey];
      return ApiResponse<T>.success(
        message: json[_messageKey],
        pagination: pagination != null ? Pagination.fromJson(pagination) : null,
        data: fromJsonT(json[_dataKey]),
      );
    } catch (error) {
      return ApiResponse<T>.error(message: error.toString(), error: error);
    }
  }

  static const int _successStatus = 200;
  static const int _errorFlag = 1;
  static const String _statusCodeKey = 'status_code';
  static const String _statusKey = 'status';
  static const String _errorKey = 'error';
  static const String _messageKey = 'message';
  static const String _dataKey = 'data';
  static const String _paginationKey = 'pagination';
  static const String _unknownError = 'Unknown error';

  final int? status;
  final String? message;
  final Pagination? pagination;
  final T? data;
  dynamic error;

  Map<String, dynamic> toJson() => {
    _statusCodeKey: status,
    _messageKey: message,
    _dataKey: data,
    _errorKey: error,
  };

  bool get hasSucceeded => status == _successStatus;
  bool get hasFailed => error != null && error == _errorFlag;
}
