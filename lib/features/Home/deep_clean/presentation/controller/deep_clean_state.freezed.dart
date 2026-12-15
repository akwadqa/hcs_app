// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deep_clean_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeepCleanState {

 HomeServiceMode get mode; AsyncValue<List<ServiceItemModel>> get services; DeepCleanServiceType? get selectedServiceType; DeepCleanShift? get selectedShift; DateTime? get selectedDate; List<ServiceItemModel?> get selectedServices; Map<String, int> get quantities;
/// Create a copy of DeepCleanState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeepCleanStateCopyWith<DeepCleanState> get copyWith => _$DeepCleanStateCopyWithImpl<DeepCleanState>(this as DeepCleanState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeepCleanState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepCleanState&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.services, _this.services) || other.services == _this.services)&&(identical(other.selectedServiceType, _this.selectedServiceType) || other.selectedServiceType == _this.selectedServiceType)&&(identical(other.selectedShift, _this.selectedShift) || other.selectedShift == _this.selectedShift)&&(identical(other.selectedDate, _this.selectedDate) || other.selectedDate == _this.selectedDate)&&const DeepCollectionEquality().equals(other.selectedServices, _this.selectedServices)&&const DeepCollectionEquality().equals(other.quantities, _this.quantities));
}


@override
int get hashCode {
  final _this = this as DeepCleanState;
  return Object.hash(runtimeType,_this.mode,_this.services,_this.selectedServiceType,_this.selectedShift,_this.selectedDate,const DeepCollectionEquality().hash(_this.selectedServices),const DeepCollectionEquality().hash(_this.quantities));
}

@override
String toString() {
  final _this = this as DeepCleanState;
  return 'DeepCleanState(mode: ${_this.mode}, services: ${_this.services}, selectedServiceType: ${_this.selectedServiceType}, selectedShift: ${_this.selectedShift}, selectedDate: ${_this.selectedDate}, selectedServices: ${_this.selectedServices}, quantities: ${_this.quantities})';
}


}

/// @nodoc
abstract mixin class $DeepCleanStateCopyWith<$Res>  {
  factory $DeepCleanStateCopyWith(DeepCleanState value, $Res Function(DeepCleanState) _then) = _$DeepCleanStateCopyWithImpl;
@useResult
$Res call({
 HomeServiceMode mode, AsyncValue<List<ServiceItemModel>> services, DeepCleanServiceType? selectedServiceType, DeepCleanShift? selectedShift, DateTime? selectedDate, List<ServiceItemModel?> selectedServices, Map<String, int> quantities
});




}
/// @nodoc
class _$DeepCleanStateCopyWithImpl<$Res>
    implements $DeepCleanStateCopyWith<$Res> {
  _$DeepCleanStateCopyWithImpl(this._self, this._then);

  final DeepCleanState _self;
  final $Res Function(DeepCleanState) _then;

/// Create a copy of DeepCleanState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? services = null,Object? selectedServiceType = freezed,Object? selectedShift = freezed,Object? selectedDate = freezed,Object? selectedServices = null,Object? quantities = null,}) {
  return _then(DeepCleanState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as HomeServiceMode,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<ServiceItemModel>>,selectedServiceType: freezed == selectedServiceType ? _self.selectedServiceType : selectedServiceType // ignore: cast_nullable_to_non_nullable
as DeepCleanServiceType?,selectedShift: freezed == selectedShift ? _self.selectedShift : selectedShift // ignore: cast_nullable_to_non_nullable
as DeepCleanShift?,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedServices: null == selectedServices ? _self.selectedServices : selectedServices // ignore: cast_nullable_to_non_nullable
as List<ServiceItemModel?>,quantities: null == quantities ? _self.quantities : quantities // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [DeepCleanState].
extension DeepCleanStatePatterns on DeepCleanState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeepCleanState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeepCleanState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeepCleanState value)  $default,){
final _that = this;
switch (_that) {
case _DeepCleanState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeepCleanState value)?  $default,){
final _that = this;
switch (_that) {
case _DeepCleanState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HomeServiceMode mode,  AsyncValue<List<ServiceItemModel>> services,  DeepCleanServiceType? selectedServiceType,  DeepCleanShift? selectedShift,  DateTime? selectedDate,  List<ServiceItemModel?> selectedServices,  Map<String, int> quantities)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeepCleanState() when $default != null:
return $default(_that.mode,_that.services,_that.selectedServiceType,_that.selectedShift,_that.selectedDate,_that.selectedServices,_that.quantities);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HomeServiceMode mode,  AsyncValue<List<ServiceItemModel>> services,  DeepCleanServiceType? selectedServiceType,  DeepCleanShift? selectedShift,  DateTime? selectedDate,  List<ServiceItemModel?> selectedServices,  Map<String, int> quantities)  $default,) {final _that = this;
switch (_that) {
case _DeepCleanState():
return $default(_that.mode,_that.services,_that.selectedServiceType,_that.selectedShift,_that.selectedDate,_that.selectedServices,_that.quantities);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HomeServiceMode mode,  AsyncValue<List<ServiceItemModel>> services,  DeepCleanServiceType? selectedServiceType,  DeepCleanShift? selectedShift,  DateTime? selectedDate,  List<ServiceItemModel?> selectedServices,  Map<String, int> quantities)?  $default,) {final _that = this;
switch (_that) {
case _DeepCleanState() when $default != null:
return $default(_that.mode,_that.services,_that.selectedServiceType,_that.selectedShift,_that.selectedDate,_that.selectedServices,_that.quantities);case _:
  return null;

}
}

}

/// @nodoc


class _DeepCleanState extends DeepCleanState {
  const _DeepCleanState({this.mode = HomeServiceMode.deepClean, this.services = const AsyncLoading(), this.selectedServiceType, this.selectedShift = DeepCleanShift.morning, this.selectedDate,  List<ServiceItemModel?> selectedServices = const [null],  Map<String, int> quantities = const {}}): _selectedServices = selectedServices,_quantities = quantities,super._();
  

@override@JsonKey() final  HomeServiceMode mode;
@override@JsonKey() final  AsyncValue<List<ServiceItemModel>> services;
@override final  DeepCleanServiceType? selectedServiceType;
@override@JsonKey() final  DeepCleanShift? selectedShift;
@override final  DateTime? selectedDate;
 final  List<ServiceItemModel?> _selectedServices;
@override@JsonKey() List<ServiceItemModel?> get selectedServices {
  if (_selectedServices is EqualUnmodifiableListView) return _selectedServices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedServices);
}

 final  Map<String, int> _quantities;
@override@JsonKey() Map<String, int> get quantities {
  if (_quantities is EqualUnmodifiableMapView) return _quantities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_quantities);
}


/// Create a copy of DeepCleanState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeepCleanStateCopyWith<_DeepCleanState> get copyWith => __$DeepCleanStateCopyWithImpl<_DeepCleanState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeepCleanState&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.services, services) || other.services == services)&&(identical(other.selectedServiceType, selectedServiceType) || other.selectedServiceType == selectedServiceType)&&(identical(other.selectedShift, selectedShift) || other.selectedShift == selectedShift)&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&const DeepCollectionEquality().equals(other.selectedServices, _selectedServices)&&const DeepCollectionEquality().equals(other.quantities, _quantities));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode,services,selectedServiceType,selectedShift,selectedDate,const DeepCollectionEquality().hash(_selectedServices),const DeepCollectionEquality().hash(_quantities));
}

@override
String toString() {
    return 'DeepCleanState(mode: $mode, services: $services, selectedServiceType: $selectedServiceType, selectedShift: $selectedShift, selectedDate: $selectedDate, selectedServices: $selectedServices, quantities: $quantities)';
}


}

/// @nodoc
abstract mixin class _$DeepCleanStateCopyWith<$Res> implements $DeepCleanStateCopyWith<$Res> {
  factory _$DeepCleanStateCopyWith(_DeepCleanState value, $Res Function(_DeepCleanState) _then) = __$DeepCleanStateCopyWithImpl;
@override @useResult
$Res call({
 HomeServiceMode mode, AsyncValue<List<ServiceItemModel>> services, DeepCleanServiceType? selectedServiceType, DeepCleanShift? selectedShift, DateTime? selectedDate, List<ServiceItemModel?> selectedServices, Map<String, int> quantities
});




}
/// @nodoc
class __$DeepCleanStateCopyWithImpl<$Res>
    implements _$DeepCleanStateCopyWith<$Res> {
  __$DeepCleanStateCopyWithImpl(this._self, this._then);

  final _DeepCleanState _self;
  final $Res Function(_DeepCleanState) _then;

/// Create a copy of DeepCleanState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? services = null,Object? selectedServiceType = freezed,Object? selectedShift = freezed,Object? selectedDate = freezed,Object? selectedServices = null,Object? quantities = null,}) {
  return _then(_DeepCleanState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as HomeServiceMode,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<ServiceItemModel>>,selectedServiceType: freezed == selectedServiceType ? _self.selectedServiceType : selectedServiceType // ignore: cast_nullable_to_non_nullable
as DeepCleanServiceType?,selectedShift: freezed == selectedShift ? _self.selectedShift : selectedShift // ignore: cast_nullable_to_non_nullable
as DeepCleanShift?,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedServices: null == selectedServices ? _self._selectedServices : selectedServices // ignore: cast_nullable_to_non_nullable
as List<ServiceItemModel?>,quantities: null == quantities ? _self._quantities : quantities // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
