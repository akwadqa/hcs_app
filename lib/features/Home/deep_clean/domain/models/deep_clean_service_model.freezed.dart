// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deep_clean_service_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeepCleanServiceModel {

 String get id; String get name; String? get subtitle; double? get price; List<ServiceField> get fields;
/// Create a copy of DeepCleanServiceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeepCleanServiceModelCopyWith<DeepCleanServiceModel> get copyWith => _$DeepCleanServiceModelCopyWithImpl<DeepCleanServiceModel>(this as DeepCleanServiceModel, _$identity);

  /// Serializes this DeepCleanServiceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeepCleanServiceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepCleanServiceModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.price, _this.price) || other.price == _this.price)&&const DeepCollectionEquality().equals(other.fields, _this.fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeepCleanServiceModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.subtitle,_this.price,const DeepCollectionEquality().hash(_this.fields));
}

@override
String toString() {
  final _this = this as DeepCleanServiceModel;
  return 'DeepCleanServiceModel(id: ${_this.id}, name: ${_this.name}, subtitle: ${_this.subtitle}, price: ${_this.price}, fields: ${_this.fields})';
}


}

/// @nodoc
abstract mixin class $DeepCleanServiceModelCopyWith<$Res>  {
  factory $DeepCleanServiceModelCopyWith(DeepCleanServiceModel value, $Res Function(DeepCleanServiceModel) _then) = _$DeepCleanServiceModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? subtitle, double? price, List<ServiceField> fields
});




}
/// @nodoc
class _$DeepCleanServiceModelCopyWithImpl<$Res>
    implements $DeepCleanServiceModelCopyWith<$Res> {
  _$DeepCleanServiceModelCopyWithImpl(this._self, this._then);

  final DeepCleanServiceModel _self;
  final $Res Function(DeepCleanServiceModel) _then;

/// Create a copy of DeepCleanServiceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? subtitle = freezed,Object? price = freezed,Object? fields = null,}) {
  return _then(DeepCleanServiceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<ServiceField>,
  ));
}

}


/// Adds pattern-matching-related methods to [DeepCleanServiceModel].
extension DeepCleanServiceModelPatterns on DeepCleanServiceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeepCleanServiceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeepCleanServiceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeepCleanServiceModel value)  $default,){
final _that = this;
switch (_that) {
case _DeepCleanServiceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeepCleanServiceModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeepCleanServiceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? subtitle,  double? price,  List<ServiceField> fields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeepCleanServiceModel() when $default != null:
return $default(_that.id,_that.name,_that.subtitle,_that.price,_that.fields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? subtitle,  double? price,  List<ServiceField> fields)  $default,) {final _that = this;
switch (_that) {
case _DeepCleanServiceModel():
return $default(_that.id,_that.name,_that.subtitle,_that.price,_that.fields);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? subtitle,  double? price,  List<ServiceField> fields)?  $default,) {final _that = this;
switch (_that) {
case _DeepCleanServiceModel() when $default != null:
return $default(_that.id,_that.name,_that.subtitle,_that.price,_that.fields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeepCleanServiceModel implements DeepCleanServiceModel {
  const _DeepCleanServiceModel({required this.id, required this.name, this.subtitle, this.price,  List<ServiceField> fields = const []}): _fields = fields;
  factory _DeepCleanServiceModel.fromJson(Map<String, dynamic> json) => _$DeepCleanServiceModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? subtitle;
@override final  double? price;
 final  List<ServiceField> _fields;
@override@JsonKey() List<ServiceField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}


/// Create a copy of DeepCleanServiceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeepCleanServiceModelCopyWith<_DeepCleanServiceModel> get copyWith => __$DeepCleanServiceModelCopyWithImpl<_DeepCleanServiceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeepCleanServiceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeepCleanServiceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.price, price) || other.price == price)&&const DeepCollectionEquality().equals(other.fields, _fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,subtitle,price,const DeepCollectionEquality().hash(_fields));
}

@override
String toString() {
    return 'DeepCleanServiceModel(id: $id, name: $name, subtitle: $subtitle, price: $price, fields: $fields)';
}


}

/// @nodoc
abstract mixin class _$DeepCleanServiceModelCopyWith<$Res> implements $DeepCleanServiceModelCopyWith<$Res> {
  factory _$DeepCleanServiceModelCopyWith(_DeepCleanServiceModel value, $Res Function(_DeepCleanServiceModel) _then) = __$DeepCleanServiceModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? subtitle, double? price, List<ServiceField> fields
});




}
/// @nodoc
class __$DeepCleanServiceModelCopyWithImpl<$Res>
    implements _$DeepCleanServiceModelCopyWith<$Res> {
  __$DeepCleanServiceModelCopyWithImpl(this._self, this._then);

  final _DeepCleanServiceModel _self;
  final $Res Function(_DeepCleanServiceModel) _then;

/// Create a copy of DeepCleanServiceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? subtitle = freezed,Object? price = freezed,Object? fields = null,}) {
  return _then(_DeepCleanServiceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<ServiceField>,
  ));
}


}

// dart format on
