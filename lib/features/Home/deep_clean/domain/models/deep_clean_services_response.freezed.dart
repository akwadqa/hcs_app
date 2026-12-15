// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deep_clean_services_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeepCleanServicesResponse {

 List<DeepCleanServiceModel> get data;
/// Create a copy of DeepCleanServicesResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeepCleanServicesResponseCopyWith<DeepCleanServicesResponse> get copyWith => _$DeepCleanServicesResponseCopyWithImpl<DeepCleanServicesResponse>(this as DeepCleanServicesResponse, _$identity);

  /// Serializes this DeepCleanServicesResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeepCleanServicesResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepCleanServicesResponse&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeepCleanServicesResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as DeepCleanServicesResponse;
  return 'DeepCleanServicesResponse(data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $DeepCleanServicesResponseCopyWith<$Res>  {
  factory $DeepCleanServicesResponseCopyWith(DeepCleanServicesResponse value, $Res Function(DeepCleanServicesResponse) _then) = _$DeepCleanServicesResponseCopyWithImpl;
@useResult
$Res call({
 List<DeepCleanServiceModel> data
});




}
/// @nodoc
class _$DeepCleanServicesResponseCopyWithImpl<$Res>
    implements $DeepCleanServicesResponseCopyWith<$Res> {
  _$DeepCleanServicesResponseCopyWithImpl(this._self, this._then);

  final DeepCleanServicesResponse _self;
  final $Res Function(DeepCleanServicesResponse) _then;

/// Create a copy of DeepCleanServicesResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(DeepCleanServicesResponse(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<DeepCleanServiceModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [DeepCleanServicesResponse].
extension DeepCleanServicesResponsePatterns on DeepCleanServicesResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeepCleanServicesResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeepCleanServicesResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeepCleanServicesResponse value)  $default,){
final _that = this;
switch (_that) {
case _DeepCleanServicesResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeepCleanServicesResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DeepCleanServicesResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DeepCleanServiceModel> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeepCleanServicesResponse() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DeepCleanServiceModel> data)  $default,) {final _that = this;
switch (_that) {
case _DeepCleanServicesResponse():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DeepCleanServiceModel> data)?  $default,) {final _that = this;
switch (_that) {
case _DeepCleanServicesResponse() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeepCleanServicesResponse implements DeepCleanServicesResponse {
  const _DeepCleanServicesResponse({ List<DeepCleanServiceModel> data = const []}): _data = data;
  factory _DeepCleanServicesResponse.fromJson(Map<String, dynamic> json) => _$DeepCleanServicesResponseFromJson(json);

 final  List<DeepCleanServiceModel> _data;
@override@JsonKey() List<DeepCleanServiceModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of DeepCleanServicesResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeepCleanServicesResponseCopyWith<_DeepCleanServicesResponse> get copyWith => __$DeepCleanServicesResponseCopyWithImpl<_DeepCleanServicesResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeepCleanServicesResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeepCleanServicesResponse&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'DeepCleanServicesResponse(data: $data)';
}


}

/// @nodoc
abstract mixin class _$DeepCleanServicesResponseCopyWith<$Res> implements $DeepCleanServicesResponseCopyWith<$Res> {
  factory _$DeepCleanServicesResponseCopyWith(_DeepCleanServicesResponse value, $Res Function(_DeepCleanServicesResponse) _then) = __$DeepCleanServicesResponseCopyWithImpl;
@override @useResult
$Res call({
 List<DeepCleanServiceModel> data
});




}
/// @nodoc
class __$DeepCleanServicesResponseCopyWithImpl<$Res>
    implements _$DeepCleanServicesResponseCopyWith<$Res> {
  __$DeepCleanServicesResponseCopyWithImpl(this._self, this._then);

  final _DeepCleanServicesResponse _self;
  final $Res Function(_DeepCleanServicesResponse) _then;

/// Create a copy of DeepCleanServicesResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_DeepCleanServicesResponse(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<DeepCleanServiceModel>,
  ));
}


}

// dart format on
