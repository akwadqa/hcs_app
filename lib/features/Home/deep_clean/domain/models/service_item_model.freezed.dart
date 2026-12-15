// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServiceItemModel {

@JsonKey(name: 'item_code') String get itemCode;@JsonKey(name: 'item_name') String get itemName; double? get rate;
/// Create a copy of ServiceItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceItemModelCopyWith<ServiceItemModel> get copyWith => _$ServiceItemModelCopyWithImpl<ServiceItemModel>(this as ServiceItemModel, _$identity);

  /// Serializes this ServiceItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServiceItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceItemModel&&(identical(other.itemCode, _this.itemCode) || other.itemCode == _this.itemCode)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.rate, _this.rate) || other.rate == _this.rate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServiceItemModel;
  return Object.hash(runtimeType,_this.itemCode,_this.itemName,_this.rate);
}

@override
String toString() {
  final _this = this as ServiceItemModel;
  return 'ServiceItemModel(itemCode: ${_this.itemCode}, itemName: ${_this.itemName}, rate: ${_this.rate})';
}


}

/// @nodoc
abstract mixin class $ServiceItemModelCopyWith<$Res>  {
  factory $ServiceItemModelCopyWith(ServiceItemModel value, $Res Function(ServiceItemModel) _then) = _$ServiceItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'item_code') String itemCode,@JsonKey(name: 'item_name') String itemName, double? rate
});




}
/// @nodoc
class _$ServiceItemModelCopyWithImpl<$Res>
    implements $ServiceItemModelCopyWith<$Res> {
  _$ServiceItemModelCopyWithImpl(this._self, this._then);

  final ServiceItemModel _self;
  final $Res Function(ServiceItemModel) _then;

/// Create a copy of ServiceItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemCode = null,Object? itemName = null,Object? rate = freezed,}) {
  return _then(ServiceItemModel(
itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceItemModel].
extension ServiceItemModelPatterns on ServiceItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceItemModel value)  $default,){
final _that = this;
switch (_that) {
case _ServiceItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_code')  String itemCode, @JsonKey(name: 'item_name')  String itemName,  double? rate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceItemModel() when $default != null:
return $default(_that.itemCode,_that.itemName,_that.rate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_code')  String itemCode, @JsonKey(name: 'item_name')  String itemName,  double? rate)  $default,) {final _that = this;
switch (_that) {
case _ServiceItemModel():
return $default(_that.itemCode,_that.itemName,_that.rate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'item_code')  String itemCode, @JsonKey(name: 'item_name')  String itemName,  double? rate)?  $default,) {final _that = this;
switch (_that) {
case _ServiceItemModel() when $default != null:
return $default(_that.itemCode,_that.itemName,_that.rate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceItemModel implements ServiceItemModel {
  const _ServiceItemModel({@JsonKey(name: 'item_code') required this.itemCode, @JsonKey(name: 'item_name') required this.itemName, this.rate});
  factory _ServiceItemModel.fromJson(Map<String, dynamic> json) => _$ServiceItemModelFromJson(json);

@override@JsonKey(name: 'item_code') final  String itemCode;
@override@JsonKey(name: 'item_name') final  String itemName;
@override final  double? rate;

/// Create a copy of ServiceItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceItemModelCopyWith<_ServiceItemModel> get copyWith => __$ServiceItemModelCopyWithImpl<_ServiceItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceItemModel&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.rate, rate) || other.rate == rate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemCode,itemName,rate);
}

@override
String toString() {
    return 'ServiceItemModel(itemCode: $itemCode, itemName: $itemName, rate: $rate)';
}


}

/// @nodoc
abstract mixin class _$ServiceItemModelCopyWith<$Res> implements $ServiceItemModelCopyWith<$Res> {
  factory _$ServiceItemModelCopyWith(_ServiceItemModel value, $Res Function(_ServiceItemModel) _then) = __$ServiceItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'item_code') String itemCode,@JsonKey(name: 'item_name') String itemName, double? rate
});




}
/// @nodoc
class __$ServiceItemModelCopyWithImpl<$Res>
    implements _$ServiceItemModelCopyWith<$Res> {
  __$ServiceItemModelCopyWithImpl(this._self, this._then);

  final _ServiceItemModel _self;
  final $Res Function(_ServiceItemModel) _then;

/// Create a copy of ServiceItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemCode = null,Object? itemName = null,Object? rate = freezed,}) {
  return _then(_ServiceItemModel(
itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
