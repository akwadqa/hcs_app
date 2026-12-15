// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_employees_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetEmployeesParams {

 String get serviceType; String get date; List<String> get days; String get shift; String? get serviceCategory; String? get employeeName; int get page; String? get overtimeHours;
/// Create a copy of GetEmployeesParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetEmployeesParamsCopyWith<GetEmployeesParams> get copyWith => _$GetEmployeesParamsCopyWithImpl<GetEmployeesParams>(this as GetEmployeesParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GetEmployeesParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetEmployeesParams&&(identical(other.serviceType, _this.serviceType) || other.serviceType == _this.serviceType)&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.days, _this.days)&&(identical(other.shift, _this.shift) || other.shift == _this.shift)&&(identical(other.serviceCategory, _this.serviceCategory) || other.serviceCategory == _this.serviceCategory)&&(identical(other.employeeName, _this.employeeName) || other.employeeName == _this.employeeName)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.overtimeHours, _this.overtimeHours) || other.overtimeHours == _this.overtimeHours));
}


@override
int get hashCode {
  final _this = this as GetEmployeesParams;
  return Object.hash(runtimeType,_this.serviceType,_this.date,const DeepCollectionEquality().hash(_this.days),_this.shift,_this.serviceCategory,_this.employeeName,_this.page,_this.overtimeHours);
}

@override
String toString() {
  final _this = this as GetEmployeesParams;
  return 'GetEmployeesParams(serviceType: ${_this.serviceType}, date: ${_this.date}, days: ${_this.days}, shift: ${_this.shift}, serviceCategory: ${_this.serviceCategory}, employeeName: ${_this.employeeName}, page: ${_this.page}, overtimeHours: ${_this.overtimeHours})';
}


}

/// @nodoc
abstract mixin class $GetEmployeesParamsCopyWith<$Res>  {
  factory $GetEmployeesParamsCopyWith(GetEmployeesParams value, $Res Function(GetEmployeesParams) _then) = _$GetEmployeesParamsCopyWithImpl;
@useResult
$Res call({
 String serviceType, String date, List<String> days, String shift, String? serviceCategory, String? employeeName, int page, String? overtimeHours
});




}
/// @nodoc
class _$GetEmployeesParamsCopyWithImpl<$Res>
    implements $GetEmployeesParamsCopyWith<$Res> {
  _$GetEmployeesParamsCopyWithImpl(this._self, this._then);

  final GetEmployeesParams _self;
  final $Res Function(GetEmployeesParams) _then;

/// Create a copy of GetEmployeesParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serviceType = null,Object? date = null,Object? days = null,Object? shift = null,Object? serviceCategory = freezed,Object? employeeName = freezed,Object? page = null,Object? overtimeHours = freezed,}) {
  return _then(GetEmployeesParams(
serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<String>,shift: null == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String,serviceCategory: freezed == serviceCategory ? _self.serviceCategory : serviceCategory // ignore: cast_nullable_to_non_nullable
as String?,employeeName: freezed == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,overtimeHours: freezed == overtimeHours ? _self.overtimeHours : overtimeHours // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetEmployeesParams].
extension GetEmployeesParamsPatterns on GetEmployeesParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetEmployeesParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetEmployeesParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetEmployeesParams value)  $default,){
final _that = this;
switch (_that) {
case _GetEmployeesParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetEmployeesParams value)?  $default,){
final _that = this;
switch (_that) {
case _GetEmployeesParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String serviceType,  String date,  List<String> days,  String shift,  String? serviceCategory,  String? employeeName,  int page,  String? overtimeHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetEmployeesParams() when $default != null:
return $default(_that.serviceType,_that.date,_that.days,_that.shift,_that.serviceCategory,_that.employeeName,_that.page,_that.overtimeHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String serviceType,  String date,  List<String> days,  String shift,  String? serviceCategory,  String? employeeName,  int page,  String? overtimeHours)  $default,) {final _that = this;
switch (_that) {
case _GetEmployeesParams():
return $default(_that.serviceType,_that.date,_that.days,_that.shift,_that.serviceCategory,_that.employeeName,_that.page,_that.overtimeHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String serviceType,  String date,  List<String> days,  String shift,  String? serviceCategory,  String? employeeName,  int page,  String? overtimeHours)?  $default,) {final _that = this;
switch (_that) {
case _GetEmployeesParams() when $default != null:
return $default(_that.serviceType,_that.date,_that.days,_that.shift,_that.serviceCategory,_that.employeeName,_that.page,_that.overtimeHours);case _:
  return null;

}
}

}

/// @nodoc


class _GetEmployeesParams implements GetEmployeesParams {
  const _GetEmployeesParams({required this.serviceType, required this.date, required  List<String> days, required this.shift, required this.serviceCategory, required this.employeeName, required this.page, required this.overtimeHours}): _days = days;
  

@override final  String serviceType;
@override final  String date;
 final  List<String> _days;
@override List<String> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override final  String shift;
@override final  String? serviceCategory;
@override final  String? employeeName;
@override final  int page;
@override final  String? overtimeHours;

/// Create a copy of GetEmployeesParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetEmployeesParamsCopyWith<_GetEmployeesParams> get copyWith => __$GetEmployeesParamsCopyWithImpl<_GetEmployeesParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetEmployeesParams&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.serviceCategory, serviceCategory) || other.serviceCategory == serviceCategory)&&(identical(other.employeeName, employeeName) || other.employeeName == employeeName)&&(identical(other.page, page) || other.page == page)&&(identical(other.overtimeHours, overtimeHours) || other.overtimeHours == overtimeHours));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serviceType,date,const DeepCollectionEquality().hash(_days),shift,serviceCategory,employeeName,page,overtimeHours);
}

@override
String toString() {
    return 'GetEmployeesParams(serviceType: $serviceType, date: $date, days: $days, shift: $shift, serviceCategory: $serviceCategory, employeeName: $employeeName, page: $page, overtimeHours: $overtimeHours)';
}


}

/// @nodoc
abstract mixin class _$GetEmployeesParamsCopyWith<$Res> implements $GetEmployeesParamsCopyWith<$Res> {
  factory _$GetEmployeesParamsCopyWith(_GetEmployeesParams value, $Res Function(_GetEmployeesParams) _then) = __$GetEmployeesParamsCopyWithImpl;
@override @useResult
$Res call({
 String serviceType, String date, List<String> days, String shift, String? serviceCategory, String? employeeName, int page, String? overtimeHours
});




}
/// @nodoc
class __$GetEmployeesParamsCopyWithImpl<$Res>
    implements _$GetEmployeesParamsCopyWith<$Res> {
  __$GetEmployeesParamsCopyWithImpl(this._self, this._then);

  final _GetEmployeesParams _self;
  final $Res Function(_GetEmployeesParams) _then;

/// Create a copy of GetEmployeesParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serviceType = null,Object? date = null,Object? days = null,Object? shift = null,Object? serviceCategory = freezed,Object? employeeName = freezed,Object? page = null,Object? overtimeHours = freezed,}) {
  return _then(_GetEmployeesParams(
serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<String>,shift: null == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String,serviceCategory: freezed == serviceCategory ? _self.serviceCategory : serviceCategory // ignore: cast_nullable_to_non_nullable
as String?,employeeName: freezed == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,overtimeHours: freezed == overtimeHours ? _self.overtimeHours : overtimeHours // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
