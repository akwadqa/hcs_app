// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppointmentState {

 AsyncValue<List<Appointment>> get appointments;
/// Create a copy of AppointmentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentStateCopyWith<AppointmentState> get copyWith => _$AppointmentStateCopyWithImpl<AppointmentState>(this as AppointmentState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppointmentState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppointmentState&&(identical(other.appointments, _this.appointments) || other.appointments == _this.appointments));
}


@override
int get hashCode {
  final _this = this as AppointmentState;
  return Object.hash(runtimeType,_this.appointments);
}

@override
String toString() {
  final _this = this as AppointmentState;
  return 'AppointmentState(appointments: ${_this.appointments})';
}


}

/// @nodoc
abstract mixin class $AppointmentStateCopyWith<$Res>  {
  factory $AppointmentStateCopyWith(AppointmentState value, $Res Function(AppointmentState) _then) = _$AppointmentStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<List<Appointment>> appointments
});




}
/// @nodoc
class _$AppointmentStateCopyWithImpl<$Res>
    implements $AppointmentStateCopyWith<$Res> {
  _$AppointmentStateCopyWithImpl(this._self, this._then);

  final AppointmentState _self;
  final $Res Function(AppointmentState) _then;

/// Create a copy of AppointmentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appointments = null,}) {
  return _then(AppointmentState(
appointments: null == appointments ? _self.appointments : appointments // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Appointment>>,
  ));
}

}


/// Adds pattern-matching-related methods to [AppointmentState].
extension AppointmentStatePatterns on AppointmentState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppointmentState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppointmentState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppointmentState value)  $default,){
final _that = this;
switch (_that) {
case _AppointmentState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppointmentState value)?  $default,){
final _that = this;
switch (_that) {
case _AppointmentState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<List<Appointment>> appointments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppointmentState() when $default != null:
return $default(_that.appointments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<List<Appointment>> appointments)  $default,) {final _that = this;
switch (_that) {
case _AppointmentState():
return $default(_that.appointments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<List<Appointment>> appointments)?  $default,) {final _that = this;
switch (_that) {
case _AppointmentState() when $default != null:
return $default(_that.appointments);case _:
  return null;

}
}

}

/// @nodoc


class _AppointmentState implements AppointmentState {
  const _AppointmentState({this.appointments = const AsyncLoading()});
  

@override@JsonKey() final  AsyncValue<List<Appointment>> appointments;

/// Create a copy of AppointmentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentStateCopyWith<_AppointmentState> get copyWith => __$AppointmentStateCopyWithImpl<_AppointmentState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppointmentState&&(identical(other.appointments, appointments) || other.appointments == appointments));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appointments);
}

@override
String toString() {
    return 'AppointmentState(appointments: $appointments)';
}


}

/// @nodoc
abstract mixin class _$AppointmentStateCopyWith<$Res> implements $AppointmentStateCopyWith<$Res> {
  factory _$AppointmentStateCopyWith(_AppointmentState value, $Res Function(_AppointmentState) _then) = __$AppointmentStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<List<Appointment>> appointments
});




}
/// @nodoc
class __$AppointmentStateCopyWithImpl<$Res>
    implements _$AppointmentStateCopyWith<$Res> {
  __$AppointmentStateCopyWithImpl(this._self, this._then);

  final _AppointmentState _self;
  final $Res Function(_AppointmentState) _then;

/// Create a copy of AppointmentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appointments = null,}) {
  return _then(_AppointmentState(
appointments: null == appointments ? _self.appointments : appointments // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Appointment>>,
  ));
}


}

// dart format on
