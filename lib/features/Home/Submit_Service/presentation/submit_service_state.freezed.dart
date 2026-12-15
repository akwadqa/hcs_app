// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_service_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubmitServiceState {

/// `AsyncData(null)` = idle or submitted successfully.
 AsyncValue<void> get submit;
/// Create a copy of SubmitServiceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitServiceStateCopyWith<SubmitServiceState> get copyWith => _$SubmitServiceStateCopyWithImpl<SubmitServiceState>(this as SubmitServiceState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SubmitServiceState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitServiceState&&(identical(other.submit, _this.submit) || other.submit == _this.submit));
}


@override
int get hashCode {
  final _this = this as SubmitServiceState;
  return Object.hash(runtimeType,_this.submit);
}

@override
String toString() {
  final _this = this as SubmitServiceState;
  return 'SubmitServiceState(submit: ${_this.submit})';
}


}

/// @nodoc
abstract mixin class $SubmitServiceStateCopyWith<$Res>  {
  factory $SubmitServiceStateCopyWith(SubmitServiceState value, $Res Function(SubmitServiceState) _then) = _$SubmitServiceStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<void> submit
});




}
/// @nodoc
class _$SubmitServiceStateCopyWithImpl<$Res>
    implements $SubmitServiceStateCopyWith<$Res> {
  _$SubmitServiceStateCopyWithImpl(this._self, this._then);

  final SubmitServiceState _self;
  final $Res Function(SubmitServiceState) _then;

/// Create a copy of SubmitServiceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? submit = null,}) {
  return _then(SubmitServiceState(
submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as AsyncValue<void>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubmitServiceState].
extension SubmitServiceStatePatterns on SubmitServiceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmitServiceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmitServiceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmitServiceState value)  $default,){
final _that = this;
switch (_that) {
case _SubmitServiceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmitServiceState value)?  $default,){
final _that = this;
switch (_that) {
case _SubmitServiceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<void> submit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmitServiceState() when $default != null:
return $default(_that.submit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<void> submit)  $default,) {final _that = this;
switch (_that) {
case _SubmitServiceState():
return $default(_that.submit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<void> submit)?  $default,) {final _that = this;
switch (_that) {
case _SubmitServiceState() when $default != null:
return $default(_that.submit);case _:
  return null;

}
}

}

/// @nodoc


class _SubmitServiceState implements SubmitServiceState {
  const _SubmitServiceState({this.submit = const AsyncData(null)});
  

/// `AsyncData(null)` = idle or submitted successfully.
@override@JsonKey() final  AsyncValue<void> submit;

/// Create a copy of SubmitServiceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitServiceStateCopyWith<_SubmitServiceState> get copyWith => __$SubmitServiceStateCopyWithImpl<_SubmitServiceState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitServiceState&&(identical(other.submit, submit) || other.submit == submit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,submit);
}

@override
String toString() {
    return 'SubmitServiceState(submit: $submit)';
}


}

/// @nodoc
abstract mixin class _$SubmitServiceStateCopyWith<$Res> implements $SubmitServiceStateCopyWith<$Res> {
  factory _$SubmitServiceStateCopyWith(_SubmitServiceState value, $Res Function(_SubmitServiceState) _then) = __$SubmitServiceStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<void> submit
});




}
/// @nodoc
class __$SubmitServiceStateCopyWithImpl<$Res>
    implements _$SubmitServiceStateCopyWith<$Res> {
  __$SubmitServiceStateCopyWithImpl(this._self, this._then);

  final _SubmitServiceState _self;
  final $Res Function(_SubmitServiceState) _then;

/// Create a copy of SubmitServiceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? submit = null,}) {
  return _then(_SubmitServiceState(
submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as AsyncValue<void>,
  ));
}


}

// dart format on
