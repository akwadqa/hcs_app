// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'myorders_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrdersFilterState {

 OrderStatus? get status; ShiftTypeEnum? get shiftType;
/// Create a copy of OrdersFilterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdersFilterStateCopyWith<OrdersFilterState> get copyWith => _$OrdersFilterStateCopyWithImpl<OrdersFilterState>(this as OrdersFilterState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrdersFilterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersFilterState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.shiftType, _this.shiftType) || other.shiftType == _this.shiftType));
}


@override
int get hashCode {
  final _this = this as OrdersFilterState;
  return Object.hash(runtimeType,_this.status,_this.shiftType);
}

@override
String toString() {
  final _this = this as OrdersFilterState;
  return 'OrdersFilterState(status: ${_this.status}, shiftType: ${_this.shiftType})';
}


}

/// @nodoc
abstract mixin class $OrdersFilterStateCopyWith<$Res>  {
  factory $OrdersFilterStateCopyWith(OrdersFilterState value, $Res Function(OrdersFilterState) _then) = _$OrdersFilterStateCopyWithImpl;
@useResult
$Res call({
 OrderStatus? status, ShiftTypeEnum? shiftType
});




}
/// @nodoc
class _$OrdersFilterStateCopyWithImpl<$Res>
    implements $OrdersFilterStateCopyWith<$Res> {
  _$OrdersFilterStateCopyWithImpl(this._self, this._then);

  final OrdersFilterState _self;
  final $Res Function(OrdersFilterState) _then;

/// Create a copy of OrdersFilterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? shiftType = freezed,}) {
  return _then(OrdersFilterState(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus?,shiftType: freezed == shiftType ? _self.shiftType : shiftType // ignore: cast_nullable_to_non_nullable
as ShiftTypeEnum?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrdersFilterState].
extension OrdersFilterStatePatterns on OrdersFilterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdersFilterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdersFilterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdersFilterState value)  $default,){
final _that = this;
switch (_that) {
case _OrdersFilterState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdersFilterState value)?  $default,){
final _that = this;
switch (_that) {
case _OrdersFilterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderStatus? status,  ShiftTypeEnum? shiftType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdersFilterState() when $default != null:
return $default(_that.status,_that.shiftType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderStatus? status,  ShiftTypeEnum? shiftType)  $default,) {final _that = this;
switch (_that) {
case _OrdersFilterState():
return $default(_that.status,_that.shiftType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderStatus? status,  ShiftTypeEnum? shiftType)?  $default,) {final _that = this;
switch (_that) {
case _OrdersFilterState() when $default != null:
return $default(_that.status,_that.shiftType);case _:
  return null;

}
}

}

/// @nodoc


class _OrdersFilterState implements OrdersFilterState {
  const _OrdersFilterState({this.status, this.shiftType});
  

@override final  OrderStatus? status;
@override final  ShiftTypeEnum? shiftType;

/// Create a copy of OrdersFilterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdersFilterStateCopyWith<_OrdersFilterState> get copyWith => __$OrdersFilterStateCopyWithImpl<_OrdersFilterState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdersFilterState&&(identical(other.status, status) || other.status == status)&&(identical(other.shiftType, shiftType) || other.shiftType == shiftType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,shiftType);
}

@override
String toString() {
    return 'OrdersFilterState(status: $status, shiftType: $shiftType)';
}


}

/// @nodoc
abstract mixin class _$OrdersFilterStateCopyWith<$Res> implements $OrdersFilterStateCopyWith<$Res> {
  factory _$OrdersFilterStateCopyWith(_OrdersFilterState value, $Res Function(_OrdersFilterState) _then) = __$OrdersFilterStateCopyWithImpl;
@override @useResult
$Res call({
 OrderStatus? status, ShiftTypeEnum? shiftType
});




}
/// @nodoc
class __$OrdersFilterStateCopyWithImpl<$Res>
    implements _$OrdersFilterStateCopyWith<$Res> {
  __$OrdersFilterStateCopyWithImpl(this._self, this._then);

  final _OrdersFilterState _self;
  final $Res Function(_OrdersFilterState) _then;

/// Create a copy of OrdersFilterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? shiftType = freezed,}) {
  return _then(_OrdersFilterState(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus?,shiftType: freezed == shiftType ? _self.shiftType : shiftType // ignore: cast_nullable_to_non_nullable
as ShiftTypeEnum?,
  ));
}


}

// dart format on
