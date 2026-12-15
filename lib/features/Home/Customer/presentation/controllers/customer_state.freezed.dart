// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerState {

 AsyncValue<List<Customers>> get customers; AsyncValue<void> get addCustomer;/// Next page to load, `null` when there is no more data.
 int? get currentCustomersPage; Customers? get selectedCustomer; String get customerSearchedFor;
/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerStateCopyWith<CustomerState> get copyWith => _$CustomerStateCopyWithImpl<CustomerState>(this as CustomerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CustomerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerState&&(identical(other.customers, _this.customers) || other.customers == _this.customers)&&(identical(other.addCustomer, _this.addCustomer) || other.addCustomer == _this.addCustomer)&&(identical(other.currentCustomersPage, _this.currentCustomersPage) || other.currentCustomersPage == _this.currentCustomersPage)&&(identical(other.selectedCustomer, _this.selectedCustomer) || other.selectedCustomer == _this.selectedCustomer)&&(identical(other.customerSearchedFor, _this.customerSearchedFor) || other.customerSearchedFor == _this.customerSearchedFor));
}


@override
int get hashCode {
  final _this = this as CustomerState;
  return Object.hash(runtimeType,_this.customers,_this.addCustomer,_this.currentCustomersPage,_this.selectedCustomer,_this.customerSearchedFor);
}

@override
String toString() {
  final _this = this as CustomerState;
  return 'CustomerState(customers: ${_this.customers}, addCustomer: ${_this.addCustomer}, currentCustomersPage: ${_this.currentCustomersPage}, selectedCustomer: ${_this.selectedCustomer}, customerSearchedFor: ${_this.customerSearchedFor})';
}


}

/// @nodoc
abstract mixin class $CustomerStateCopyWith<$Res>  {
  factory $CustomerStateCopyWith(CustomerState value, $Res Function(CustomerState) _then) = _$CustomerStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<List<Customers>> customers, AsyncValue<void> addCustomer, int? currentCustomersPage, Customers? selectedCustomer, String customerSearchedFor
});


$CustomersCopyWith<$Res>? get selectedCustomer;

}
/// @nodoc
class _$CustomerStateCopyWithImpl<$Res>
    implements $CustomerStateCopyWith<$Res> {
  _$CustomerStateCopyWithImpl(this._self, this._then);

  final CustomerState _self;
  final $Res Function(CustomerState) _then;

/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customers = null,Object? addCustomer = null,Object? currentCustomersPage = freezed,Object? selectedCustomer = freezed,Object? customerSearchedFor = null,}) {
  return _then(CustomerState(
customers: null == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Customers>>,addCustomer: null == addCustomer ? _self.addCustomer : addCustomer // ignore: cast_nullable_to_non_nullable
as AsyncValue<void>,currentCustomersPage: freezed == currentCustomersPage ? _self.currentCustomersPage : currentCustomersPage // ignore: cast_nullable_to_non_nullable
as int?,selectedCustomer: freezed == selectedCustomer ? _self.selectedCustomer : selectedCustomer // ignore: cast_nullable_to_non_nullable
as Customers?,customerSearchedFor: null == customerSearchedFor ? _self.customerSearchedFor : customerSearchedFor // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomersCopyWith<$Res>? get selectedCustomer {
    if (_self.selectedCustomer == null) {
    return null;
  }

  return $CustomersCopyWith<$Res>(_self.selectedCustomer!, (value) {
    return _then(_self.copyWith(selectedCustomer: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomerState].
extension CustomerStatePatterns on CustomerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerState value)  $default,){
final _that = this;
switch (_that) {
case _CustomerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerState value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<List<Customers>> customers,  AsyncValue<void> addCustomer,  int? currentCustomersPage,  Customers? selectedCustomer,  String customerSearchedFor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerState() when $default != null:
return $default(_that.customers,_that.addCustomer,_that.currentCustomersPage,_that.selectedCustomer,_that.customerSearchedFor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<List<Customers>> customers,  AsyncValue<void> addCustomer,  int? currentCustomersPage,  Customers? selectedCustomer,  String customerSearchedFor)  $default,) {final _that = this;
switch (_that) {
case _CustomerState():
return $default(_that.customers,_that.addCustomer,_that.currentCustomersPage,_that.selectedCustomer,_that.customerSearchedFor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<List<Customers>> customers,  AsyncValue<void> addCustomer,  int? currentCustomersPage,  Customers? selectedCustomer,  String customerSearchedFor)?  $default,) {final _that = this;
switch (_that) {
case _CustomerState() when $default != null:
return $default(_that.customers,_that.addCustomer,_that.currentCustomersPage,_that.selectedCustomer,_that.customerSearchedFor);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerState implements CustomerState {
  const _CustomerState({this.customers = const AsyncLoading(), this.addCustomer = const AsyncData(null), this.currentCustomersPage, this.selectedCustomer, this.customerSearchedFor = ''});
  

@override@JsonKey() final  AsyncValue<List<Customers>> customers;
@override@JsonKey() final  AsyncValue<void> addCustomer;
/// Next page to load, `null` when there is no more data.
@override final  int? currentCustomersPage;
@override final  Customers? selectedCustomer;
@override@JsonKey() final  String customerSearchedFor;

/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerStateCopyWith<_CustomerState> get copyWith => __$CustomerStateCopyWithImpl<_CustomerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerState&&(identical(other.customers, customers) || other.customers == customers)&&(identical(other.addCustomer, addCustomer) || other.addCustomer == addCustomer)&&(identical(other.currentCustomersPage, currentCustomersPage) || other.currentCustomersPage == currentCustomersPage)&&(identical(other.selectedCustomer, selectedCustomer) || other.selectedCustomer == selectedCustomer)&&(identical(other.customerSearchedFor, customerSearchedFor) || other.customerSearchedFor == customerSearchedFor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,customers,addCustomer,currentCustomersPage,selectedCustomer,customerSearchedFor);
}

@override
String toString() {
    return 'CustomerState(customers: $customers, addCustomer: $addCustomer, currentCustomersPage: $currentCustomersPage, selectedCustomer: $selectedCustomer, customerSearchedFor: $customerSearchedFor)';
}


}

/// @nodoc
abstract mixin class _$CustomerStateCopyWith<$Res> implements $CustomerStateCopyWith<$Res> {
  factory _$CustomerStateCopyWith(_CustomerState value, $Res Function(_CustomerState) _then) = __$CustomerStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<List<Customers>> customers, AsyncValue<void> addCustomer, int? currentCustomersPage, Customers? selectedCustomer, String customerSearchedFor
});


@override $CustomersCopyWith<$Res>? get selectedCustomer;

}
/// @nodoc
class __$CustomerStateCopyWithImpl<$Res>
    implements _$CustomerStateCopyWith<$Res> {
  __$CustomerStateCopyWithImpl(this._self, this._then);

  final _CustomerState _self;
  final $Res Function(_CustomerState) _then;

/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customers = null,Object? addCustomer = null,Object? currentCustomersPage = freezed,Object? selectedCustomer = freezed,Object? customerSearchedFor = null,}) {
  return _then(_CustomerState(
customers: null == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Customers>>,addCustomer: null == addCustomer ? _self.addCustomer : addCustomer // ignore: cast_nullable_to_non_nullable
as AsyncValue<void>,currentCustomersPage: freezed == currentCustomersPage ? _self.currentCustomersPage : currentCustomersPage // ignore: cast_nullable_to_non_nullable
as int?,selectedCustomer: freezed == selectedCustomer ? _self.selectedCustomer : selectedCustomer // ignore: cast_nullable_to_non_nullable
as Customers?,customerSearchedFor: null == customerSearchedFor ? _self.customerSearchedFor : customerSearchedFor // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomersCopyWith<$Res>? get selectedCustomer {
    if (_self.selectedCustomer == null) {
    return null;
  }

  return $CustomersCopyWith<$Res>(_self.selectedCustomer!, (value) {
    return _then(_self.copyWith(selectedCustomer: value));
  });
}
}

// dart format on
