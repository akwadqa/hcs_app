// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appoitnment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppointmentModel {

@JsonKey(name: 'status_code') int get statusCode;@JsonKey(name: 'error') int get error;@JsonKey(name: 'message') String get message;@JsonKey(name: 'pagination') Pagination get pagination;@JsonKey(name: 'data') List<Appointment> get data;
/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentModelCopyWith<AppointmentModel> get copyWith => _$AppointmentModelCopyWithImpl<AppointmentModel>(this as AppointmentModel, _$identity);

  /// Serializes this AppointmentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppointmentModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppointmentModel&&(identical(other.statusCode, _this.statusCode) || other.statusCode == _this.statusCode)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.pagination, _this.pagination) || other.pagination == _this.pagination)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppointmentModel;
  return Object.hash(runtimeType,_this.statusCode,_this.error,_this.message,_this.pagination,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as AppointmentModel;
  return 'AppointmentModel(statusCode: ${_this.statusCode}, error: ${_this.error}, message: ${_this.message}, pagination: ${_this.pagination}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $AppointmentModelCopyWith<$Res>  {
  factory $AppointmentModelCopyWith(AppointmentModel value, $Res Function(AppointmentModel) _then) = _$AppointmentModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode,@JsonKey(name: 'error') int error,@JsonKey(name: 'message') String message,@JsonKey(name: 'pagination') Pagination pagination,@JsonKey(name: 'data') List<Appointment> data
});


$PaginationCopyWith<$Res> get pagination;

}
/// @nodoc
class _$AppointmentModelCopyWithImpl<$Res>
    implements $AppointmentModelCopyWith<$Res> {
  _$AppointmentModelCopyWithImpl(this._self, this._then);

  final AppointmentModel _self;
  final $Res Function(AppointmentModel) _then;

/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusCode = null,Object? error = null,Object? message = null,Object? pagination = null,Object? data = null,}) {
  return _then(AppointmentModel(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,pagination: null == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as Pagination,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<Appointment>,
  ));
}
/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationCopyWith<$Res> get pagination {
  
  return $PaginationCopyWith<$Res>(_self.pagination, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppointmentModel].
extension AppointmentModelPatterns on AppointmentModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppointmentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppointmentModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppointmentModel value)  $default,){
final _that = this;
switch (_that) {
case _AppointmentModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppointmentModel value)?  $default,){
final _that = this;
switch (_that) {
case _AppointmentModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode, @JsonKey(name: 'error')  int error, @JsonKey(name: 'message')  String message, @JsonKey(name: 'pagination')  Pagination pagination, @JsonKey(name: 'data')  List<Appointment> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppointmentModel() when $default != null:
return $default(_that.statusCode,_that.error,_that.message,_that.pagination,_that.data);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode, @JsonKey(name: 'error')  int error, @JsonKey(name: 'message')  String message, @JsonKey(name: 'pagination')  Pagination pagination, @JsonKey(name: 'data')  List<Appointment> data)  $default,) {final _that = this;
switch (_that) {
case _AppointmentModel():
return $default(_that.statusCode,_that.error,_that.message,_that.pagination,_that.data);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'status_code')  int statusCode, @JsonKey(name: 'error')  int error, @JsonKey(name: 'message')  String message, @JsonKey(name: 'pagination')  Pagination pagination, @JsonKey(name: 'data')  List<Appointment> data)?  $default,) {final _that = this;
switch (_that) {
case _AppointmentModel() when $default != null:
return $default(_that.statusCode,_that.error,_that.message,_that.pagination,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppointmentModel implements AppointmentModel {
  const _AppointmentModel({@JsonKey(name: 'status_code') required this.statusCode, @JsonKey(name: 'error') required this.error, @JsonKey(name: 'message') required this.message, @JsonKey(name: 'pagination') required this.pagination, @JsonKey(name: 'data') required  List<Appointment> data}): _data = data;
  factory _AppointmentModel.fromJson(Map<String, dynamic> json) => _$AppointmentModelFromJson(json);

@override@JsonKey(name: 'status_code') final  int statusCode;
@override@JsonKey(name: 'error') final  int error;
@override@JsonKey(name: 'message') final  String message;
@override@JsonKey(name: 'pagination') final  Pagination pagination;
 final  List<Appointment> _data;
@override@JsonKey(name: 'data') List<Appointment> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentModelCopyWith<_AppointmentModel> get copyWith => __$AppointmentModelCopyWithImpl<_AppointmentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppointmentModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppointmentModel&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.error, error) || other.error == error)&&(identical(other.message, message) || other.message == message)&&(identical(other.pagination, pagination) || other.pagination == pagination)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,statusCode,error,message,pagination,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'AppointmentModel(statusCode: $statusCode, error: $error, message: $message, pagination: $pagination, data: $data)';
}


}

/// @nodoc
abstract mixin class _$AppointmentModelCopyWith<$Res> implements $AppointmentModelCopyWith<$Res> {
  factory _$AppointmentModelCopyWith(_AppointmentModel value, $Res Function(_AppointmentModel) _then) = __$AppointmentModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode,@JsonKey(name: 'error') int error,@JsonKey(name: 'message') String message,@JsonKey(name: 'pagination') Pagination pagination,@JsonKey(name: 'data') List<Appointment> data
});


@override $PaginationCopyWith<$Res> get pagination;

}
/// @nodoc
class __$AppointmentModelCopyWithImpl<$Res>
    implements _$AppointmentModelCopyWith<$Res> {
  __$AppointmentModelCopyWithImpl(this._self, this._then);

  final _AppointmentModel _self;
  final $Res Function(_AppointmentModel) _then;

/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? error = null,Object? message = null,Object? pagination = null,Object? data = null,}) {
  return _then(_AppointmentModel(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,pagination: null == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as Pagination,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<Appointment>,
  ));
}

/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationCopyWith<$Res> get pagination {
  
  return $PaginationCopyWith<$Res>(_self.pagination, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// @nodoc
mixin _$Appointment {

@JsonKey(name: 'log_id') String get logId;@JsonKey(name: 'employee') String get employee;@JsonKey(name: 'date') String get date;@JsonKey(name: 'service_type') String get serviceType;@JsonKey(name: 'service_shift') String get serviceShift;@JsonKey(name: 'driver_status') String? get driverStatus;@JsonKey(name: 'log_status') String get logStatus;@JsonKey(name: 'creation') String? get creation;@JsonKey(name: 'employee_name') String get employeeName;@JsonKey(name: 'supervisor_name') String? get supervisorName;
/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentCopyWith<Appointment> get copyWith => _$AppointmentCopyWithImpl<Appointment>(this as Appointment, _$identity);

  /// Serializes this Appointment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Appointment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Appointment&&(identical(other.logId, _this.logId) || other.logId == _this.logId)&&(identical(other.employee, _this.employee) || other.employee == _this.employee)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.serviceType, _this.serviceType) || other.serviceType == _this.serviceType)&&(identical(other.serviceShift, _this.serviceShift) || other.serviceShift == _this.serviceShift)&&(identical(other.driverStatus, _this.driverStatus) || other.driverStatus == _this.driverStatus)&&(identical(other.logStatus, _this.logStatus) || other.logStatus == _this.logStatus)&&(identical(other.creation, _this.creation) || other.creation == _this.creation)&&(identical(other.employeeName, _this.employeeName) || other.employeeName == _this.employeeName)&&(identical(other.supervisorName, _this.supervisorName) || other.supervisorName == _this.supervisorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Appointment;
  return Object.hash(runtimeType,_this.logId,_this.employee,_this.date,_this.serviceType,_this.serviceShift,_this.driverStatus,_this.logStatus,_this.creation,_this.employeeName,_this.supervisorName);
}

@override
String toString() {
  final _this = this as Appointment;
  return 'Appointment(logId: ${_this.logId}, employee: ${_this.employee}, date: ${_this.date}, serviceType: ${_this.serviceType}, serviceShift: ${_this.serviceShift}, driverStatus: ${_this.driverStatus}, logStatus: ${_this.logStatus}, creation: ${_this.creation}, employeeName: ${_this.employeeName}, supervisorName: ${_this.supervisorName})';
}


}

/// @nodoc
abstract mixin class $AppointmentCopyWith<$Res>  {
  factory $AppointmentCopyWith(Appointment value, $Res Function(Appointment) _then) = _$AppointmentCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'log_id') String logId,@JsonKey(name: 'employee') String employee,@JsonKey(name: 'date') String date,@JsonKey(name: 'service_type') String serviceType,@JsonKey(name: 'service_shift') String serviceShift,@JsonKey(name: 'driver_status') String? driverStatus,@JsonKey(name: 'log_status') String logStatus,@JsonKey(name: 'creation') String? creation,@JsonKey(name: 'employee_name') String employeeName,@JsonKey(name: 'supervisor_name') String? supervisorName
});




}
/// @nodoc
class _$AppointmentCopyWithImpl<$Res>
    implements $AppointmentCopyWith<$Res> {
  _$AppointmentCopyWithImpl(this._self, this._then);

  final Appointment _self;
  final $Res Function(Appointment) _then;

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? logId = null,Object? employee = null,Object? date = null,Object? serviceType = null,Object? serviceShift = null,Object? driverStatus = freezed,Object? logStatus = null,Object? creation = freezed,Object? employeeName = null,Object? supervisorName = freezed,}) {
  return _then(Appointment(
logId: null == logId ? _self.logId : logId // ignore: cast_nullable_to_non_nullable
as String,employee: null == employee ? _self.employee : employee // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,serviceShift: null == serviceShift ? _self.serviceShift : serviceShift // ignore: cast_nullable_to_non_nullable
as String,driverStatus: freezed == driverStatus ? _self.driverStatus : driverStatus // ignore: cast_nullable_to_non_nullable
as String?,logStatus: null == logStatus ? _self.logStatus : logStatus // ignore: cast_nullable_to_non_nullable
as String,creation: freezed == creation ? _self.creation : creation // ignore: cast_nullable_to_non_nullable
as String?,employeeName: null == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String,supervisorName: freezed == supervisorName ? _self.supervisorName : supervisorName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Appointment].
extension AppointmentPatterns on Appointment {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Appointment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Appointment value)  $default,){
final _that = this;
switch (_that) {
case _Appointment():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Appointment value)?  $default,){
final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'log_id')  String logId, @JsonKey(name: 'employee')  String employee, @JsonKey(name: 'date')  String date, @JsonKey(name: 'service_type')  String serviceType, @JsonKey(name: 'service_shift')  String serviceShift, @JsonKey(name: 'driver_status')  String? driverStatus, @JsonKey(name: 'log_status')  String logStatus, @JsonKey(name: 'creation')  String? creation, @JsonKey(name: 'employee_name')  String employeeName, @JsonKey(name: 'supervisor_name')  String? supervisorName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that.logId,_that.employee,_that.date,_that.serviceType,_that.serviceShift,_that.driverStatus,_that.logStatus,_that.creation,_that.employeeName,_that.supervisorName);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'log_id')  String logId, @JsonKey(name: 'employee')  String employee, @JsonKey(name: 'date')  String date, @JsonKey(name: 'service_type')  String serviceType, @JsonKey(name: 'service_shift')  String serviceShift, @JsonKey(name: 'driver_status')  String? driverStatus, @JsonKey(name: 'log_status')  String logStatus, @JsonKey(name: 'creation')  String? creation, @JsonKey(name: 'employee_name')  String employeeName, @JsonKey(name: 'supervisor_name')  String? supervisorName)  $default,) {final _that = this;
switch (_that) {
case _Appointment():
return $default(_that.logId,_that.employee,_that.date,_that.serviceType,_that.serviceShift,_that.driverStatus,_that.logStatus,_that.creation,_that.employeeName,_that.supervisorName);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'log_id')  String logId, @JsonKey(name: 'employee')  String employee, @JsonKey(name: 'date')  String date, @JsonKey(name: 'service_type')  String serviceType, @JsonKey(name: 'service_shift')  String serviceShift, @JsonKey(name: 'driver_status')  String? driverStatus, @JsonKey(name: 'log_status')  String logStatus, @JsonKey(name: 'creation')  String? creation, @JsonKey(name: 'employee_name')  String employeeName, @JsonKey(name: 'supervisor_name')  String? supervisorName)?  $default,) {final _that = this;
switch (_that) {
case _Appointment() when $default != null:
return $default(_that.logId,_that.employee,_that.date,_that.serviceType,_that.serviceShift,_that.driverStatus,_that.logStatus,_that.creation,_that.employeeName,_that.supervisorName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Appointment implements Appointment {
  const _Appointment({@JsonKey(name: 'log_id') required this.logId, @JsonKey(name: 'employee') required this.employee, @JsonKey(name: 'date') required this.date, @JsonKey(name: 'service_type') required this.serviceType, @JsonKey(name: 'service_shift') required this.serviceShift, @JsonKey(name: 'driver_status') this.driverStatus, @JsonKey(name: 'log_status') required this.logStatus, @JsonKey(name: 'creation') this.creation, @JsonKey(name: 'employee_name') required this.employeeName, @JsonKey(name: 'supervisor_name') required this.supervisorName});
  factory _Appointment.fromJson(Map<String, dynamic> json) => _$AppointmentFromJson(json);

@override@JsonKey(name: 'log_id') final  String logId;
@override@JsonKey(name: 'employee') final  String employee;
@override@JsonKey(name: 'date') final  String date;
@override@JsonKey(name: 'service_type') final  String serviceType;
@override@JsonKey(name: 'service_shift') final  String serviceShift;
@override@JsonKey(name: 'driver_status') final  String? driverStatus;
@override@JsonKey(name: 'log_status') final  String logStatus;
@override@JsonKey(name: 'creation') final  String? creation;
@override@JsonKey(name: 'employee_name') final  String employeeName;
@override@JsonKey(name: 'supervisor_name') final  String? supervisorName;

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentCopyWith<_Appointment> get copyWith => __$AppointmentCopyWithImpl<_Appointment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppointmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Appointment&&(identical(other.logId, logId) || other.logId == logId)&&(identical(other.employee, employee) || other.employee == employee)&&(identical(other.date, date) || other.date == date)&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.serviceShift, serviceShift) || other.serviceShift == serviceShift)&&(identical(other.driverStatus, driverStatus) || other.driverStatus == driverStatus)&&(identical(other.logStatus, logStatus) || other.logStatus == logStatus)&&(identical(other.creation, creation) || other.creation == creation)&&(identical(other.employeeName, employeeName) || other.employeeName == employeeName)&&(identical(other.supervisorName, supervisorName) || other.supervisorName == supervisorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,logId,employee,date,serviceType,serviceShift,driverStatus,logStatus,creation,employeeName,supervisorName);
}

@override
String toString() {
    return 'Appointment(logId: $logId, employee: $employee, date: $date, serviceType: $serviceType, serviceShift: $serviceShift, driverStatus: $driverStatus, logStatus: $logStatus, creation: $creation, employeeName: $employeeName, supervisorName: $supervisorName)';
}


}

/// @nodoc
abstract mixin class _$AppointmentCopyWith<$Res> implements $AppointmentCopyWith<$Res> {
  factory _$AppointmentCopyWith(_Appointment value, $Res Function(_Appointment) _then) = __$AppointmentCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'log_id') String logId,@JsonKey(name: 'employee') String employee,@JsonKey(name: 'date') String date,@JsonKey(name: 'service_type') String serviceType,@JsonKey(name: 'service_shift') String serviceShift,@JsonKey(name: 'driver_status') String? driverStatus,@JsonKey(name: 'log_status') String logStatus,@JsonKey(name: 'creation') String? creation,@JsonKey(name: 'employee_name') String employeeName,@JsonKey(name: 'supervisor_name') String? supervisorName
});




}
/// @nodoc
class __$AppointmentCopyWithImpl<$Res>
    implements _$AppointmentCopyWith<$Res> {
  __$AppointmentCopyWithImpl(this._self, this._then);

  final _Appointment _self;
  final $Res Function(_Appointment) _then;

/// Create a copy of Appointment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? logId = null,Object? employee = null,Object? date = null,Object? serviceType = null,Object? serviceShift = null,Object? driverStatus = freezed,Object? logStatus = null,Object? creation = freezed,Object? employeeName = null,Object? supervisorName = freezed,}) {
  return _then(_Appointment(
logId: null == logId ? _self.logId : logId // ignore: cast_nullable_to_non_nullable
as String,employee: null == employee ? _self.employee : employee // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,serviceShift: null == serviceShift ? _self.serviceShift : serviceShift // ignore: cast_nullable_to_non_nullable
as String,driverStatus: freezed == driverStatus ? _self.driverStatus : driverStatus // ignore: cast_nullable_to_non_nullable
as String?,logStatus: null == logStatus ? _self.logStatus : logStatus // ignore: cast_nullable_to_non_nullable
as String,creation: freezed == creation ? _self.creation : creation // ignore: cast_nullable_to_non_nullable
as String?,employeeName: null == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String,supervisorName: freezed == supervisorName ? _self.supervisorName : supervisorName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Pagination {

@JsonKey(name: 'page') int get page;@JsonKey(name: 'limit') int get limit;@JsonKey(name: 'total_items') int get totalItems;@JsonKey(name: 'total_pages') int get totalPages;
/// Create a copy of Pagination
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginationCopyWith<Pagination> get copyWith => _$PaginationCopyWithImpl<Pagination>(this as Pagination, _$identity);

  /// Serializes this Pagination to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Pagination;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pagination&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Pagination;
  return Object.hash(runtimeType,_this.page,_this.limit,_this.totalItems,_this.totalPages);
}

@override
String toString() {
  final _this = this as Pagination;
  return 'Pagination(page: ${_this.page}, limit: ${_this.limit}, totalItems: ${_this.totalItems}, totalPages: ${_this.totalPages})';
}


}

/// @nodoc
abstract mixin class $PaginationCopyWith<$Res>  {
  factory $PaginationCopyWith(Pagination value, $Res Function(Pagination) _then) = _$PaginationCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'page') int page,@JsonKey(name: 'limit') int limit,@JsonKey(name: 'total_items') int totalItems,@JsonKey(name: 'total_pages') int totalPages
});




}
/// @nodoc
class _$PaginationCopyWithImpl<$Res>
    implements $PaginationCopyWith<$Res> {
  _$PaginationCopyWithImpl(this._self, this._then);

  final Pagination _self;
  final $Res Function(Pagination) _then;

/// Create a copy of Pagination
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? limit = null,Object? totalItems = null,Object? totalPages = null,}) {
  return _then(Pagination(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Pagination].
extension PaginationPatterns on Pagination {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pagination value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pagination() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pagination value)  $default,){
final _that = this;
switch (_that) {
case _Pagination():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pagination value)?  $default,){
final _that = this;
switch (_that) {
case _Pagination() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'page')  int page, @JsonKey(name: 'limit')  int limit, @JsonKey(name: 'total_items')  int totalItems, @JsonKey(name: 'total_pages')  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pagination() when $default != null:
return $default(_that.page,_that.limit,_that.totalItems,_that.totalPages);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'page')  int page, @JsonKey(name: 'limit')  int limit, @JsonKey(name: 'total_items')  int totalItems, @JsonKey(name: 'total_pages')  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _Pagination():
return $default(_that.page,_that.limit,_that.totalItems,_that.totalPages);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'page')  int page, @JsonKey(name: 'limit')  int limit, @JsonKey(name: 'total_items')  int totalItems, @JsonKey(name: 'total_pages')  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _Pagination() when $default != null:
return $default(_that.page,_that.limit,_that.totalItems,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pagination implements Pagination {
  const _Pagination({@JsonKey(name: 'page') required this.page, @JsonKey(name: 'limit') required this.limit, @JsonKey(name: 'total_items') required this.totalItems, @JsonKey(name: 'total_pages') required this.totalPages});
  factory _Pagination.fromJson(Map<String, dynamic> json) => _$PaginationFromJson(json);

@override@JsonKey(name: 'page') final  int page;
@override@JsonKey(name: 'limit') final  int limit;
@override@JsonKey(name: 'total_items') final  int totalItems;
@override@JsonKey(name: 'total_pages') final  int totalPages;

/// Create a copy of Pagination
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginationCopyWith<_Pagination> get copyWith => __$PaginationCopyWithImpl<_Pagination>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pagination&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,page,limit,totalItems,totalPages);
}

@override
String toString() {
    return 'Pagination(page: $page, limit: $limit, totalItems: $totalItems, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$PaginationCopyWith<$Res> implements $PaginationCopyWith<$Res> {
  factory _$PaginationCopyWith(_Pagination value, $Res Function(_Pagination) _then) = __$PaginationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'page') int page,@JsonKey(name: 'limit') int limit,@JsonKey(name: 'total_items') int totalItems,@JsonKey(name: 'total_pages') int totalPages
});




}
/// @nodoc
class __$PaginationCopyWithImpl<$Res>
    implements _$PaginationCopyWith<$Res> {
  __$PaginationCopyWithImpl(this._self, this._then);

  final _Pagination _self;
  final $Res Function(_Pagination) _then;

/// Create a copy of Pagination
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? limit = null,Object? totalItems = null,Object? totalPages = null,}) {
  return _then(_Pagination(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
