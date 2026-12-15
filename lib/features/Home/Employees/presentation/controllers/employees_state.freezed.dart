// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employees_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EmployeesState {

 int? get currentEmployeesPage; AsyncValue<List<Employee>> get employees; List<Employee> get selectedEmployees; String get employeeSearchedFor; String get serviceCategory;/// Typed hours; `null` means the default of the selected shift.
 String? get overtimeHours;
/// Create a copy of EmployeesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeesStateCopyWith<EmployeesState> get copyWith => _$EmployeesStateCopyWithImpl<EmployeesState>(this as EmployeesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EmployeesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeesState&&(identical(other.currentEmployeesPage, _this.currentEmployeesPage) || other.currentEmployeesPage == _this.currentEmployeesPage)&&(identical(other.employees, _this.employees) || other.employees == _this.employees)&&const DeepCollectionEquality().equals(other.selectedEmployees, _this.selectedEmployees)&&(identical(other.employeeSearchedFor, _this.employeeSearchedFor) || other.employeeSearchedFor == _this.employeeSearchedFor)&&(identical(other.serviceCategory, _this.serviceCategory) || other.serviceCategory == _this.serviceCategory)&&(identical(other.overtimeHours, _this.overtimeHours) || other.overtimeHours == _this.overtimeHours));
}


@override
int get hashCode {
  final _this = this as EmployeesState;
  return Object.hash(runtimeType,_this.currentEmployeesPage,_this.employees,const DeepCollectionEquality().hash(_this.selectedEmployees),_this.employeeSearchedFor,_this.serviceCategory,_this.overtimeHours);
}

@override
String toString() {
  final _this = this as EmployeesState;
  return 'EmployeesState(currentEmployeesPage: ${_this.currentEmployeesPage}, employees: ${_this.employees}, selectedEmployees: ${_this.selectedEmployees}, employeeSearchedFor: ${_this.employeeSearchedFor}, serviceCategory: ${_this.serviceCategory}, overtimeHours: ${_this.overtimeHours})';
}


}

/// @nodoc
abstract mixin class $EmployeesStateCopyWith<$Res>  {
  factory $EmployeesStateCopyWith(EmployeesState value, $Res Function(EmployeesState) _then) = _$EmployeesStateCopyWithImpl;
@useResult
$Res call({
 int? currentEmployeesPage, AsyncValue<List<Employee>> employees, List<Employee> selectedEmployees, String employeeSearchedFor, String serviceCategory, String? overtimeHours
});




}
/// @nodoc
class _$EmployeesStateCopyWithImpl<$Res>
    implements $EmployeesStateCopyWith<$Res> {
  _$EmployeesStateCopyWithImpl(this._self, this._then);

  final EmployeesState _self;
  final $Res Function(EmployeesState) _then;

/// Create a copy of EmployeesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentEmployeesPage = freezed,Object? employees = null,Object? selectedEmployees = null,Object? employeeSearchedFor = null,Object? serviceCategory = null,Object? overtimeHours = freezed,}) {
  return _then(EmployeesState(
currentEmployeesPage: freezed == currentEmployeesPage ? _self.currentEmployeesPage : currentEmployeesPage // ignore: cast_nullable_to_non_nullable
as int?,employees: null == employees ? _self.employees : employees // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Employee>>,selectedEmployees: null == selectedEmployees ? _self.selectedEmployees : selectedEmployees // ignore: cast_nullable_to_non_nullable
as List<Employee>,employeeSearchedFor: null == employeeSearchedFor ? _self.employeeSearchedFor : employeeSearchedFor // ignore: cast_nullable_to_non_nullable
as String,serviceCategory: null == serviceCategory ? _self.serviceCategory : serviceCategory // ignore: cast_nullable_to_non_nullable
as String,overtimeHours: freezed == overtimeHours ? _self.overtimeHours : overtimeHours // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EmployeesState].
extension EmployeesStatePatterns on EmployeesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmployeesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmployeesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmployeesState value)  $default,){
final _that = this;
switch (_that) {
case _EmployeesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmployeesState value)?  $default,){
final _that = this;
switch (_that) {
case _EmployeesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? currentEmployeesPage,  AsyncValue<List<Employee>> employees,  List<Employee> selectedEmployees,  String employeeSearchedFor,  String serviceCategory,  String? overtimeHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmployeesState() when $default != null:
return $default(_that.currentEmployeesPage,_that.employees,_that.selectedEmployees,_that.employeeSearchedFor,_that.serviceCategory,_that.overtimeHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? currentEmployeesPage,  AsyncValue<List<Employee>> employees,  List<Employee> selectedEmployees,  String employeeSearchedFor,  String serviceCategory,  String? overtimeHours)  $default,) {final _that = this;
switch (_that) {
case _EmployeesState():
return $default(_that.currentEmployeesPage,_that.employees,_that.selectedEmployees,_that.employeeSearchedFor,_that.serviceCategory,_that.overtimeHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? currentEmployeesPage,  AsyncValue<List<Employee>> employees,  List<Employee> selectedEmployees,  String employeeSearchedFor,  String serviceCategory,  String? overtimeHours)?  $default,) {final _that = this;
switch (_that) {
case _EmployeesState() when $default != null:
return $default(_that.currentEmployeesPage,_that.employees,_that.selectedEmployees,_that.employeeSearchedFor,_that.serviceCategory,_that.overtimeHours);case _:
  return null;

}
}

}

/// @nodoc


class _EmployeesState implements EmployeesState {
  const _EmployeesState({this.currentEmployeesPage = 1, this.employees = const AsyncLoading(),  List<Employee> selectedEmployees = const [], this.employeeSearchedFor = '', this.serviceCategory = _defaultServiceCategory, this.overtimeHours}): _selectedEmployees = selectedEmployees;
  

@override@JsonKey() final  int? currentEmployeesPage;
@override@JsonKey() final  AsyncValue<List<Employee>> employees;
 final  List<Employee> _selectedEmployees;
@override@JsonKey() List<Employee> get selectedEmployees {
  if (_selectedEmployees is EqualUnmodifiableListView) return _selectedEmployees;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedEmployees);
}

@override@JsonKey() final  String employeeSearchedFor;
@override@JsonKey() final  String serviceCategory;
/// Typed hours; `null` means the default of the selected shift.
@override final  String? overtimeHours;

/// Create a copy of EmployeesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmployeesStateCopyWith<_EmployeesState> get copyWith => __$EmployeesStateCopyWithImpl<_EmployeesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmployeesState&&(identical(other.currentEmployeesPage, currentEmployeesPage) || other.currentEmployeesPage == currentEmployeesPage)&&(identical(other.employees, employees) || other.employees == employees)&&const DeepCollectionEquality().equals(other.selectedEmployees, _selectedEmployees)&&(identical(other.employeeSearchedFor, employeeSearchedFor) || other.employeeSearchedFor == employeeSearchedFor)&&(identical(other.serviceCategory, serviceCategory) || other.serviceCategory == serviceCategory)&&(identical(other.overtimeHours, overtimeHours) || other.overtimeHours == overtimeHours));
}


@override
int get hashCode {
    return Object.hash(runtimeType,currentEmployeesPage,employees,const DeepCollectionEquality().hash(_selectedEmployees),employeeSearchedFor,serviceCategory,overtimeHours);
}

@override
String toString() {
    return 'EmployeesState(currentEmployeesPage: $currentEmployeesPage, employees: $employees, selectedEmployees: $selectedEmployees, employeeSearchedFor: $employeeSearchedFor, serviceCategory: $serviceCategory, overtimeHours: $overtimeHours)';
}


}

/// @nodoc
abstract mixin class _$EmployeesStateCopyWith<$Res> implements $EmployeesStateCopyWith<$Res> {
  factory _$EmployeesStateCopyWith(_EmployeesState value, $Res Function(_EmployeesState) _then) = __$EmployeesStateCopyWithImpl;
@override @useResult
$Res call({
 int? currentEmployeesPage, AsyncValue<List<Employee>> employees, List<Employee> selectedEmployees, String employeeSearchedFor, String serviceCategory, String? overtimeHours
});




}
/// @nodoc
class __$EmployeesStateCopyWithImpl<$Res>
    implements _$EmployeesStateCopyWith<$Res> {
  __$EmployeesStateCopyWithImpl(this._self, this._then);

  final _EmployeesState _self;
  final $Res Function(_EmployeesState) _then;

/// Create a copy of EmployeesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentEmployeesPage = freezed,Object? employees = null,Object? selectedEmployees = null,Object? employeeSearchedFor = null,Object? serviceCategory = null,Object? overtimeHours = freezed,}) {
  return _then(_EmployeesState(
currentEmployeesPage: freezed == currentEmployeesPage ? _self.currentEmployeesPage : currentEmployeesPage // ignore: cast_nullable_to_non_nullable
as int?,employees: null == employees ? _self.employees : employees // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Employee>>,selectedEmployees: null == selectedEmployees ? _self._selectedEmployees : selectedEmployees // ignore: cast_nullable_to_non_nullable
as List<Employee>,employeeSearchedFor: null == employeeSearchedFor ? _self.employeeSearchedFor : employeeSearchedFor // ignore: cast_nullable_to_non_nullable
as String,serviceCategory: null == serviceCategory ? _self.serviceCategory : serviceCategory // ignore: cast_nullable_to_non_nullable
as String,overtimeHours: freezed == overtimeHours ? _self.overtimeHours : overtimeHours // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
