// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deep_clean_order_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeepCleanOrderParams {

@JsonKey(name: 'customer_id') String get customerId;@JsonKey(name: 'service_ids') List<String> get serviceIds;@JsonKey(name: 'service_type') String get serviceType; String get shift; DateTime get date;
/// Create a copy of DeepCleanOrderParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeepCleanOrderParamsCopyWith<DeepCleanOrderParams> get copyWith => _$DeepCleanOrderParamsCopyWithImpl<DeepCleanOrderParams>(this as DeepCleanOrderParams, _$identity);

  /// Serializes this DeepCleanOrderParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeepCleanOrderParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepCleanOrderParams&&(identical(other.customerId, _this.customerId) || other.customerId == _this.customerId)&&const DeepCollectionEquality().equals(other.serviceIds, _this.serviceIds)&&(identical(other.serviceType, _this.serviceType) || other.serviceType == _this.serviceType)&&(identical(other.shift, _this.shift) || other.shift == _this.shift)&&(identical(other.date, _this.date) || other.date == _this.date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeepCleanOrderParams;
  return Object.hash(runtimeType,_this.customerId,const DeepCollectionEquality().hash(_this.serviceIds),_this.serviceType,_this.shift,_this.date);
}

@override
String toString() {
  final _this = this as DeepCleanOrderParams;
  return 'DeepCleanOrderParams(customerId: ${_this.customerId}, serviceIds: ${_this.serviceIds}, serviceType: ${_this.serviceType}, shift: ${_this.shift}, date: ${_this.date})';
}


}

/// @nodoc
abstract mixin class $DeepCleanOrderParamsCopyWith<$Res>  {
  factory $DeepCleanOrderParamsCopyWith(DeepCleanOrderParams value, $Res Function(DeepCleanOrderParams) _then) = _$DeepCleanOrderParamsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'service_ids') List<String> serviceIds,@JsonKey(name: 'service_type') String serviceType, String shift, DateTime date
});




}
/// @nodoc
class _$DeepCleanOrderParamsCopyWithImpl<$Res>
    implements $DeepCleanOrderParamsCopyWith<$Res> {
  _$DeepCleanOrderParamsCopyWithImpl(this._self, this._then);

  final DeepCleanOrderParams _self;
  final $Res Function(DeepCleanOrderParams) _then;

/// Create a copy of DeepCleanOrderParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = null,Object? serviceIds = null,Object? serviceType = null,Object? shift = null,Object? date = null,}) {
  return _then(DeepCleanOrderParams(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,serviceIds: null == serviceIds ? _self.serviceIds : serviceIds // ignore: cast_nullable_to_non_nullable
as List<String>,serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,shift: null == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DeepCleanOrderParams].
extension DeepCleanOrderParamsPatterns on DeepCleanOrderParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeepCleanOrderParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeepCleanOrderParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeepCleanOrderParams value)  $default,){
final _that = this;
switch (_that) {
case _DeepCleanOrderParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeepCleanOrderParams value)?  $default,){
final _that = this;
switch (_that) {
case _DeepCleanOrderParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'service_ids')  List<String> serviceIds, @JsonKey(name: 'service_type')  String serviceType,  String shift,  DateTime date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeepCleanOrderParams() when $default != null:
return $default(_that.customerId,_that.serviceIds,_that.serviceType,_that.shift,_that.date);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'service_ids')  List<String> serviceIds, @JsonKey(name: 'service_type')  String serviceType,  String shift,  DateTime date)  $default,) {final _that = this;
switch (_that) {
case _DeepCleanOrderParams():
return $default(_that.customerId,_that.serviceIds,_that.serviceType,_that.shift,_that.date);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'service_ids')  List<String> serviceIds, @JsonKey(name: 'service_type')  String serviceType,  String shift,  DateTime date)?  $default,) {final _that = this;
switch (_that) {
case _DeepCleanOrderParams() when $default != null:
return $default(_that.customerId,_that.serviceIds,_that.serviceType,_that.shift,_that.date);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeepCleanOrderParams implements DeepCleanOrderParams {
  const _DeepCleanOrderParams({@JsonKey(name: 'customer_id') required this.customerId, @JsonKey(name: 'service_ids') required  List<String> serviceIds, @JsonKey(name: 'service_type') required this.serviceType, required this.shift, required this.date}): _serviceIds = serviceIds;
  factory _DeepCleanOrderParams.fromJson(Map<String, dynamic> json) => _$DeepCleanOrderParamsFromJson(json);

@override@JsonKey(name: 'customer_id') final  String customerId;
 final  List<String> _serviceIds;
@override@JsonKey(name: 'service_ids') List<String> get serviceIds {
  if (_serviceIds is EqualUnmodifiableListView) return _serviceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_serviceIds);
}

@override@JsonKey(name: 'service_type') final  String serviceType;
@override final  String shift;
@override final  DateTime date;

/// Create a copy of DeepCleanOrderParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeepCleanOrderParamsCopyWith<_DeepCleanOrderParams> get copyWith => __$DeepCleanOrderParamsCopyWithImpl<_DeepCleanOrderParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeepCleanOrderParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeepCleanOrderParams&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other.serviceIds, _serviceIds)&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,customerId,const DeepCollectionEquality().hash(_serviceIds),serviceType,shift,date);
}

@override
String toString() {
    return 'DeepCleanOrderParams(customerId: $customerId, serviceIds: $serviceIds, serviceType: $serviceType, shift: $shift, date: $date)';
}


}

/// @nodoc
abstract mixin class _$DeepCleanOrderParamsCopyWith<$Res> implements $DeepCleanOrderParamsCopyWith<$Res> {
  factory _$DeepCleanOrderParamsCopyWith(_DeepCleanOrderParams value, $Res Function(_DeepCleanOrderParams) _then) = __$DeepCleanOrderParamsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'service_ids') List<String> serviceIds,@JsonKey(name: 'service_type') String serviceType, String shift, DateTime date
});




}
/// @nodoc
class __$DeepCleanOrderParamsCopyWithImpl<$Res>
    implements _$DeepCleanOrderParamsCopyWith<$Res> {
  __$DeepCleanOrderParamsCopyWithImpl(this._self, this._then);

  final _DeepCleanOrderParams _self;
  final $Res Function(_DeepCleanOrderParams) _then;

/// Create a copy of DeepCleanOrderParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = null,Object? serviceIds = null,Object? serviceType = null,Object? shift = null,Object? date = null,}) {
  return _then(_DeepCleanOrderParams(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,serviceIds: null == serviceIds ? _self._serviceIds : serviceIds // ignore: cast_nullable_to_non_nullable
as List<String>,serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,shift: null == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
