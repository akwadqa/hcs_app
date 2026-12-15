// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_cutomer_mdoel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddCustomerParams {

 CustomerType get customerType; String get customerName; String get customerQid; String get customerPhone; CustomerArea? get customerArea; String get customerZone; String get customerLocation;
/// Create a copy of AddCustomerParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddCustomerParamsCopyWith<AddCustomerParams> get copyWith => _$AddCustomerParamsCopyWithImpl<AddCustomerParams>(this as AddCustomerParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AddCustomerParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddCustomerParams&&(identical(other.customerType, _this.customerType) || other.customerType == _this.customerType)&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName)&&(identical(other.customerQid, _this.customerQid) || other.customerQid == _this.customerQid)&&(identical(other.customerPhone, _this.customerPhone) || other.customerPhone == _this.customerPhone)&&(identical(other.customerArea, _this.customerArea) || other.customerArea == _this.customerArea)&&(identical(other.customerZone, _this.customerZone) || other.customerZone == _this.customerZone)&&(identical(other.customerLocation, _this.customerLocation) || other.customerLocation == _this.customerLocation));
}


@override
int get hashCode {
  final _this = this as AddCustomerParams;
  return Object.hash(runtimeType,_this.customerType,_this.customerName,_this.customerQid,_this.customerPhone,_this.customerArea,_this.customerZone,_this.customerLocation);
}

@override
String toString() {
  final _this = this as AddCustomerParams;
  return 'AddCustomerParams(customerType: ${_this.customerType}, customerName: ${_this.customerName}, customerQid: ${_this.customerQid}, customerPhone: ${_this.customerPhone}, customerArea: ${_this.customerArea}, customerZone: ${_this.customerZone}, customerLocation: ${_this.customerLocation})';
}


}

/// @nodoc
abstract mixin class $AddCustomerParamsCopyWith<$Res>  {
  factory $AddCustomerParamsCopyWith(AddCustomerParams value, $Res Function(AddCustomerParams) _then) = _$AddCustomerParamsCopyWithImpl;
@useResult
$Res call({
 CustomerType customerType, String customerName, String customerQid, String customerPhone, CustomerArea? customerArea, String customerZone, String customerLocation
});




}
/// @nodoc
class _$AddCustomerParamsCopyWithImpl<$Res>
    implements $AddCustomerParamsCopyWith<$Res> {
  _$AddCustomerParamsCopyWithImpl(this._self, this._then);

  final AddCustomerParams _self;
  final $Res Function(AddCustomerParams) _then;

/// Create a copy of AddCustomerParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerType = null,Object? customerName = null,Object? customerQid = null,Object? customerPhone = null,Object? customerArea = freezed,Object? customerZone = null,Object? customerLocation = null,}) {
  return _then(AddCustomerParams(
customerType: null == customerType ? _self.customerType : customerType // ignore: cast_nullable_to_non_nullable
as CustomerType,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,customerQid: null == customerQid ? _self.customerQid : customerQid // ignore: cast_nullable_to_non_nullable
as String,customerPhone: null == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String,customerArea: freezed == customerArea ? _self.customerArea : customerArea // ignore: cast_nullable_to_non_nullable
as CustomerArea?,customerZone: null == customerZone ? _self.customerZone : customerZone // ignore: cast_nullable_to_non_nullable
as String,customerLocation: null == customerLocation ? _self.customerLocation : customerLocation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AddCustomerParams].
extension AddCustomerParamsPatterns on AddCustomerParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddCustomerParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddCustomerParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddCustomerParams value)  $default,){
final _that = this;
switch (_that) {
case _AddCustomerParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddCustomerParams value)?  $default,){
final _that = this;
switch (_that) {
case _AddCustomerParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CustomerType customerType,  String customerName,  String customerQid,  String customerPhone,  CustomerArea? customerArea,  String customerZone,  String customerLocation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddCustomerParams() when $default != null:
return $default(_that.customerType,_that.customerName,_that.customerQid,_that.customerPhone,_that.customerArea,_that.customerZone,_that.customerLocation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CustomerType customerType,  String customerName,  String customerQid,  String customerPhone,  CustomerArea? customerArea,  String customerZone,  String customerLocation)  $default,) {final _that = this;
switch (_that) {
case _AddCustomerParams():
return $default(_that.customerType,_that.customerName,_that.customerQid,_that.customerPhone,_that.customerArea,_that.customerZone,_that.customerLocation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CustomerType customerType,  String customerName,  String customerQid,  String customerPhone,  CustomerArea? customerArea,  String customerZone,  String customerLocation)?  $default,) {final _that = this;
switch (_that) {
case _AddCustomerParams() when $default != null:
return $default(_that.customerType,_that.customerName,_that.customerQid,_that.customerPhone,_that.customerArea,_that.customerZone,_that.customerLocation);case _:
  return null;

}
}

}

/// @nodoc


class _AddCustomerParams extends AddCustomerParams {
  const _AddCustomerParams({required this.customerType, required this.customerName, required this.customerQid, required this.customerPhone, required this.customerArea, required this.customerZone, required this.customerLocation}): super._();
  

@override final  CustomerType customerType;
@override final  String customerName;
@override final  String customerQid;
@override final  String customerPhone;
@override final  CustomerArea? customerArea;
@override final  String customerZone;
@override final  String customerLocation;

/// Create a copy of AddCustomerParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddCustomerParamsCopyWith<_AddCustomerParams> get copyWith => __$AddCustomerParamsCopyWithImpl<_AddCustomerParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddCustomerParams&&(identical(other.customerType, customerType) || other.customerType == customerType)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerQid, customerQid) || other.customerQid == customerQid)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.customerArea, customerArea) || other.customerArea == customerArea)&&(identical(other.customerZone, customerZone) || other.customerZone == customerZone)&&(identical(other.customerLocation, customerLocation) || other.customerLocation == customerLocation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,customerType,customerName,customerQid,customerPhone,customerArea,customerZone,customerLocation);
}

@override
String toString() {
    return 'AddCustomerParams(customerType: $customerType, customerName: $customerName, customerQid: $customerQid, customerPhone: $customerPhone, customerArea: $customerArea, customerZone: $customerZone, customerLocation: $customerLocation)';
}


}

/// @nodoc
abstract mixin class _$AddCustomerParamsCopyWith<$Res> implements $AddCustomerParamsCopyWith<$Res> {
  factory _$AddCustomerParamsCopyWith(_AddCustomerParams value, $Res Function(_AddCustomerParams) _then) = __$AddCustomerParamsCopyWithImpl;
@override @useResult
$Res call({
 CustomerType customerType, String customerName, String customerQid, String customerPhone, CustomerArea? customerArea, String customerZone, String customerLocation
});




}
/// @nodoc
class __$AddCustomerParamsCopyWithImpl<$Res>
    implements _$AddCustomerParamsCopyWith<$Res> {
  __$AddCustomerParamsCopyWithImpl(this._self, this._then);

  final _AddCustomerParams _self;
  final $Res Function(_AddCustomerParams) _then;

/// Create a copy of AddCustomerParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerType = null,Object? customerName = null,Object? customerQid = null,Object? customerPhone = null,Object? customerArea = freezed,Object? customerZone = null,Object? customerLocation = null,}) {
  return _then(_AddCustomerParams(
customerType: null == customerType ? _self.customerType : customerType // ignore: cast_nullable_to_non_nullable
as CustomerType,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,customerQid: null == customerQid ? _self.customerQid : customerQid // ignore: cast_nullable_to_non_nullable
as String,customerPhone: null == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String,customerArea: freezed == customerArea ? _self.customerArea : customerArea // ignore: cast_nullable_to_non_nullable
as CustomerArea?,customerZone: null == customerZone ? _self.customerZone : customerZone // ignore: cast_nullable_to_non_nullable
as String,customerLocation: null == customerLocation ? _self.customerLocation : customerLocation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
