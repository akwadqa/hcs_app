// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customers_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Customers {

@JsonKey(name: 'customer_id') String get customerId;@JsonKey(name: 'customer_name') String get customerName;
/// Create a copy of Customers
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomersCopyWith<Customers> get copyWith => _$CustomersCopyWithImpl<Customers>(this as Customers, _$identity);

  /// Serializes this Customers to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Customers;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Customers&&(identical(other.customerId, _this.customerId) || other.customerId == _this.customerId)&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Customers;
  return Object.hash(runtimeType,_this.customerId,_this.customerName);
}

@override
String toString() {
  final _this = this as Customers;
  return 'Customers(customerId: ${_this.customerId}, customerName: ${_this.customerName})';
}


}

/// @nodoc
abstract mixin class $CustomersCopyWith<$Res>  {
  factory $CustomersCopyWith(Customers value, $Res Function(Customers) _then) = _$CustomersCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'customer_name') String customerName
});




}
/// @nodoc
class _$CustomersCopyWithImpl<$Res>
    implements $CustomersCopyWith<$Res> {
  _$CustomersCopyWithImpl(this._self, this._then);

  final Customers _self;
  final $Res Function(Customers) _then;

/// Create a copy of Customers
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = null,Object? customerName = null,}) {
  return _then(Customers(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Customers].
extension CustomersPatterns on Customers {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Customers value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Customers() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Customers value)  $default,){
final _that = this;
switch (_that) {
case _Customers():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Customers value)?  $default,){
final _that = this;
switch (_that) {
case _Customers() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'customer_name')  String customerName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Customers() when $default != null:
return $default(_that.customerId,_that.customerName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'customer_name')  String customerName)  $default,) {final _that = this;
switch (_that) {
case _Customers():
return $default(_that.customerId,_that.customerName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'customer_name')  String customerName)?  $default,) {final _that = this;
switch (_that) {
case _Customers() when $default != null:
return $default(_that.customerId,_that.customerName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Customers implements Customers {
  const _Customers({@JsonKey(name: 'customer_id') required this.customerId, @JsonKey(name: 'customer_name') required this.customerName});
  factory _Customers.fromJson(Map<String, dynamic> json) => _$CustomersFromJson(json);

@override@JsonKey(name: 'customer_id') final  String customerId;
@override@JsonKey(name: 'customer_name') final  String customerName;

/// Create a copy of Customers
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomersCopyWith<_Customers> get copyWith => __$CustomersCopyWithImpl<_Customers>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomersToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Customers&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,customerId,customerName);
}

@override
String toString() {
    return 'Customers(customerId: $customerId, customerName: $customerName)';
}


}

/// @nodoc
abstract mixin class _$CustomersCopyWith<$Res> implements $CustomersCopyWith<$Res> {
  factory _$CustomersCopyWith(_Customers value, $Res Function(_Customers) _then) = __$CustomersCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'customer_name') String customerName
});




}
/// @nodoc
class __$CustomersCopyWithImpl<$Res>
    implements _$CustomersCopyWith<$Res> {
  __$CustomersCopyWithImpl(this._self, this._then);

  final _Customers _self;
  final $Res Function(_Customers) _then;

/// Create a copy of Customers
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = null,Object? customerName = null,}) {
  return _then(_Customers(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
