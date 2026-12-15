// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employees_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Employee {

@JsonKey(name: 'name') String get name;@JsonKey(name: 'employee_name') String get employeeName;@JsonKey(name: 'designation') String? get designation;@JsonKey(name: 'service_cost') int get serviceCost;@JsonKey(name: 'shift') String get shift;
/// Create a copy of Employee
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeCopyWith<Employee> get copyWith => _$EmployeeCopyWithImpl<Employee>(this as Employee, _$identity);

  /// Serializes this Employee to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  final _this = this as Employee;
  return 'Employee(name: ${_this.name}, employeeName: ${_this.employeeName}, designation: ${_this.designation}, serviceCost: ${_this.serviceCost}, shift: ${_this.shift})';
}


}

/// @nodoc
abstract mixin class $EmployeeCopyWith<$Res>  {
  factory $EmployeeCopyWith(Employee value, $Res Function(Employee) _then) = _$EmployeeCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name') String name,@JsonKey(name: 'employee_name') String employeeName,@JsonKey(name: 'designation') String? designation,@JsonKey(name: 'service_cost') int serviceCost,@JsonKey(name: 'shift') String shift
});




}
/// @nodoc
class _$EmployeeCopyWithImpl<$Res>
    implements $EmployeeCopyWith<$Res> {
  _$EmployeeCopyWithImpl(this._self, this._then);

  final Employee _self;
  final $Res Function(Employee) _then;

/// Create a copy of Employee
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? employeeName = null,Object? designation = freezed,Object? serviceCost = null,Object? shift = null,}) {
  return _then(Employee(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,employeeName: null == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String,designation: freezed == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String?,serviceCost: null == serviceCost ? _self.serviceCost : serviceCost // ignore: cast_nullable_to_non_nullable
as int,shift: null == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Employee].
extension EmployeePatterns on Employee {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Employee value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Employee() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Employee value)  $default,){
final _that = this;
switch (_that) {
case _Employee():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Employee value)?  $default,){
final _that = this;
switch (_that) {
case _Employee() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String name, @JsonKey(name: 'employee_name')  String employeeName, @JsonKey(name: 'designation')  String? designation, @JsonKey(name: 'service_cost')  int serviceCost, @JsonKey(name: 'shift')  String shift)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Employee() when $default != null:
return $default(_that.name,_that.employeeName,_that.designation,_that.serviceCost,_that.shift);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String name, @JsonKey(name: 'employee_name')  String employeeName, @JsonKey(name: 'designation')  String? designation, @JsonKey(name: 'service_cost')  int serviceCost, @JsonKey(name: 'shift')  String shift)  $default,) {final _that = this;
switch (_that) {
case _Employee():
return $default(_that.name,_that.employeeName,_that.designation,_that.serviceCost,_that.shift);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name')  String name, @JsonKey(name: 'employee_name')  String employeeName, @JsonKey(name: 'designation')  String? designation, @JsonKey(name: 'service_cost')  int serviceCost, @JsonKey(name: 'shift')  String shift)?  $default,) {final _that = this;
switch (_that) {
case _Employee() when $default != null:
return $default(_that.name,_that.employeeName,_that.designation,_that.serviceCost,_that.shift);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Employee extends Employee {
  const _Employee({@JsonKey(name: 'name') required this.name, @JsonKey(name: 'employee_name') required this.employeeName, @JsonKey(name: 'designation') required this.designation, @JsonKey(name: 'service_cost') required this.serviceCost, @JsonKey(name: 'shift') required this.shift}): super._();
  factory _Employee.fromJson(Map<String, dynamic> json) => _$EmployeeFromJson(json);

@override@JsonKey(name: 'name') final  String name;
@override@JsonKey(name: 'employee_name') final  String employeeName;
@override@JsonKey(name: 'designation') final  String? designation;
@override@JsonKey(name: 'service_cost') final  int serviceCost;
@override@JsonKey(name: 'shift') final  String shift;

/// Create a copy of Employee
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmployeeCopyWith<_Employee> get copyWith => __$EmployeeCopyWithImpl<_Employee>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmployeeToJson(this, );
}



@override
String toString() {
    return 'Employee(name: $name, employeeName: $employeeName, designation: $designation, serviceCost: $serviceCost, shift: $shift)';
}


}

/// @nodoc
abstract mixin class _$EmployeeCopyWith<$Res> implements $EmployeeCopyWith<$Res> {
  factory _$EmployeeCopyWith(_Employee value, $Res Function(_Employee) _then) = __$EmployeeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name') String name,@JsonKey(name: 'employee_name') String employeeName,@JsonKey(name: 'designation') String? designation,@JsonKey(name: 'service_cost') int serviceCost,@JsonKey(name: 'shift') String shift
});




}
/// @nodoc
class __$EmployeeCopyWithImpl<$Res>
    implements _$EmployeeCopyWith<$Res> {
  __$EmployeeCopyWithImpl(this._self, this._then);

  final _Employee _self;
  final $Res Function(_Employee) _then;

/// Create a copy of Employee
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? employeeName = null,Object? designation = freezed,Object? serviceCost = null,Object? shift = null,}) {
  return _then(_Employee(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,employeeName: null == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String,designation: freezed == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String?,serviceCost: null == serviceCost ? _self.serviceCost : serviceCost // ignore: cast_nullable_to_non_nullable
as int,shift: null == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
