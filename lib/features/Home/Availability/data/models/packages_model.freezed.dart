// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'packages_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PackagesData {

@JsonKey(name: 'id') String get id;@JsonKey(name: 'number_of_visits') int? get numberOfVisits;
/// Create a copy of PackagesData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PackagesDataCopyWith<PackagesData> get copyWith => _$PackagesDataCopyWithImpl<PackagesData>(this as PackagesData, _$identity);

  /// Serializes this PackagesData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PackagesData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PackagesData&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.numberOfVisits, _this.numberOfVisits) || other.numberOfVisits == _this.numberOfVisits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PackagesData;
  return Object.hash(runtimeType,_this.id,_this.numberOfVisits);
}

@override
String toString() {
  final _this = this as PackagesData;
  return 'PackagesData(id: ${_this.id}, numberOfVisits: ${_this.numberOfVisits})';
}


}

/// @nodoc
abstract mixin class $PackagesDataCopyWith<$Res>  {
  factory $PackagesDataCopyWith(PackagesData value, $Res Function(PackagesData) _then) = _$PackagesDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'number_of_visits') int? numberOfVisits
});




}
/// @nodoc
class _$PackagesDataCopyWithImpl<$Res>
    implements $PackagesDataCopyWith<$Res> {
  _$PackagesDataCopyWithImpl(this._self, this._then);

  final PackagesData _self;
  final $Res Function(PackagesData) _then;

/// Create a copy of PackagesData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? numberOfVisits = freezed,}) {
  return _then(PackagesData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,numberOfVisits: freezed == numberOfVisits ? _self.numberOfVisits : numberOfVisits // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PackagesData].
extension PackagesDataPatterns on PackagesData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PackagesData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PackagesData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PackagesData value)  $default,){
final _that = this;
switch (_that) {
case _PackagesData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PackagesData value)?  $default,){
final _that = this;
switch (_that) {
case _PackagesData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'number_of_visits')  int? numberOfVisits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PackagesData() when $default != null:
return $default(_that.id,_that.numberOfVisits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'number_of_visits')  int? numberOfVisits)  $default,) {final _that = this;
switch (_that) {
case _PackagesData():
return $default(_that.id,_that.numberOfVisits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'number_of_visits')  int? numberOfVisits)?  $default,) {final _that = this;
switch (_that) {
case _PackagesData() when $default != null:
return $default(_that.id,_that.numberOfVisits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PackagesData implements PackagesData {
  const _PackagesData({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'number_of_visits') this.numberOfVisits});
  factory _PackagesData.fromJson(Map<String, dynamic> json) => _$PackagesDataFromJson(json);

@override@JsonKey(name: 'id') final  String id;
@override@JsonKey(name: 'number_of_visits') final  int? numberOfVisits;

/// Create a copy of PackagesData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PackagesDataCopyWith<_PackagesData> get copyWith => __$PackagesDataCopyWithImpl<_PackagesData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PackagesDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PackagesData&&(identical(other.id, id) || other.id == id)&&(identical(other.numberOfVisits, numberOfVisits) || other.numberOfVisits == numberOfVisits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,numberOfVisits);
}

@override
String toString() {
    return 'PackagesData(id: $id, numberOfVisits: $numberOfVisits)';
}


}

/// @nodoc
abstract mixin class _$PackagesDataCopyWith<$Res> implements $PackagesDataCopyWith<$Res> {
  factory _$PackagesDataCopyWith(_PackagesData value, $Res Function(_PackagesData) _then) = __$PackagesDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'number_of_visits') int? numberOfVisits
});




}
/// @nodoc
class __$PackagesDataCopyWithImpl<$Res>
    implements _$PackagesDataCopyWith<$Res> {
  __$PackagesDataCopyWithImpl(this._self, this._then);

  final _PackagesData _self;
  final $Res Function(_PackagesData) _then;

/// Create a copy of PackagesData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? numberOfVisits = freezed,}) {
  return _then(_PackagesData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,numberOfVisits: freezed == numberOfVisits ? _self.numberOfVisits : numberOfVisits // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
