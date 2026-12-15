// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'driver_payment_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DriverPaymentState {

 AsyncValue<List<Driver>> get drivers; int? get currentDriversPage; Driver? get selectedDriver; AsyncValue<List<Discount>> get discountType; Discount? get selectedDiscount; double? get discountPercentage; double get originalCost; double? get discountedCost; double? get newCost; double? get costAfterCleaningSuplies; bool get withCleaningSupplies; double? get fees; PaymentMethod get selectedPaymentMethod; String get note; AsyncValue<CustomerBalanceData> get customerBalance; bool get isAdvancedBalance;
/// Create a copy of DriverPaymentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DriverPaymentStateCopyWith<DriverPaymentState> get copyWith => _$DriverPaymentStateCopyWithImpl<DriverPaymentState>(this as DriverPaymentState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DriverPaymentState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DriverPaymentState&&(identical(other.drivers, _this.drivers) || other.drivers == _this.drivers)&&(identical(other.currentDriversPage, _this.currentDriversPage) || other.currentDriversPage == _this.currentDriversPage)&&(identical(other.selectedDriver, _this.selectedDriver) || other.selectedDriver == _this.selectedDriver)&&(identical(other.discountType, _this.discountType) || other.discountType == _this.discountType)&&(identical(other.selectedDiscount, _this.selectedDiscount) || other.selectedDiscount == _this.selectedDiscount)&&(identical(other.discountPercentage, _this.discountPercentage) || other.discountPercentage == _this.discountPercentage)&&(identical(other.originalCost, _this.originalCost) || other.originalCost == _this.originalCost)&&(identical(other.discountedCost, _this.discountedCost) || other.discountedCost == _this.discountedCost)&&(identical(other.newCost, _this.newCost) || other.newCost == _this.newCost)&&(identical(other.costAfterCleaningSuplies, _this.costAfterCleaningSuplies) || other.costAfterCleaningSuplies == _this.costAfterCleaningSuplies)&&(identical(other.withCleaningSupplies, _this.withCleaningSupplies) || other.withCleaningSupplies == _this.withCleaningSupplies)&&(identical(other.fees, _this.fees) || other.fees == _this.fees)&&(identical(other.selectedPaymentMethod, _this.selectedPaymentMethod) || other.selectedPaymentMethod == _this.selectedPaymentMethod)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.customerBalance, _this.customerBalance) || other.customerBalance == _this.customerBalance)&&(identical(other.isAdvancedBalance, _this.isAdvancedBalance) || other.isAdvancedBalance == _this.isAdvancedBalance));
}


@override
int get hashCode {
  final _this = this as DriverPaymentState;
  return Object.hash(runtimeType,_this.drivers,_this.currentDriversPage,_this.selectedDriver,_this.discountType,_this.selectedDiscount,_this.discountPercentage,_this.originalCost,_this.discountedCost,_this.newCost,_this.costAfterCleaningSuplies,_this.withCleaningSupplies,_this.fees,_this.selectedPaymentMethod,_this.note,_this.customerBalance,_this.isAdvancedBalance);
}

@override
String toString() {
  final _this = this as DriverPaymentState;
  return 'DriverPaymentState(drivers: ${_this.drivers}, currentDriversPage: ${_this.currentDriversPage}, selectedDriver: ${_this.selectedDriver}, discountType: ${_this.discountType}, selectedDiscount: ${_this.selectedDiscount}, discountPercentage: ${_this.discountPercentage}, originalCost: ${_this.originalCost}, discountedCost: ${_this.discountedCost}, newCost: ${_this.newCost}, costAfterCleaningSuplies: ${_this.costAfterCleaningSuplies}, withCleaningSupplies: ${_this.withCleaningSupplies}, fees: ${_this.fees}, selectedPaymentMethod: ${_this.selectedPaymentMethod}, note: ${_this.note}, customerBalance: ${_this.customerBalance}, isAdvancedBalance: ${_this.isAdvancedBalance})';
}


}

/// @nodoc
abstract mixin class $DriverPaymentStateCopyWith<$Res>  {
  factory $DriverPaymentStateCopyWith(DriverPaymentState value, $Res Function(DriverPaymentState) _then) = _$DriverPaymentStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<List<Driver>> drivers, int? currentDriversPage, Driver? selectedDriver, AsyncValue<List<Discount>> discountType, Discount? selectedDiscount, double? discountPercentage, double originalCost, double? discountedCost, double? newCost, double? costAfterCleaningSuplies, bool withCleaningSupplies, double? fees, PaymentMethod selectedPaymentMethod, String note, AsyncValue<CustomerBalanceData> customerBalance, bool isAdvancedBalance
});


$DriverCopyWith<$Res>? get selectedDriver;$DiscountCopyWith<$Res>? get selectedDiscount;

}
/// @nodoc
class _$DriverPaymentStateCopyWithImpl<$Res>
    implements $DriverPaymentStateCopyWith<$Res> {
  _$DriverPaymentStateCopyWithImpl(this._self, this._then);

  final DriverPaymentState _self;
  final $Res Function(DriverPaymentState) _then;

/// Create a copy of DriverPaymentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? drivers = null,Object? currentDriversPage = freezed,Object? selectedDriver = freezed,Object? discountType = null,Object? selectedDiscount = freezed,Object? discountPercentage = freezed,Object? originalCost = null,Object? discountedCost = freezed,Object? newCost = freezed,Object? costAfterCleaningSuplies = freezed,Object? withCleaningSupplies = null,Object? fees = freezed,Object? selectedPaymentMethod = null,Object? note = null,Object? customerBalance = null,Object? isAdvancedBalance = null,}) {
  return _then(DriverPaymentState(
drivers: null == drivers ? _self.drivers : drivers // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Driver>>,currentDriversPage: freezed == currentDriversPage ? _self.currentDriversPage : currentDriversPage // ignore: cast_nullable_to_non_nullable
as int?,selectedDriver: freezed == selectedDriver ? _self.selectedDriver : selectedDriver // ignore: cast_nullable_to_non_nullable
as Driver?,discountType: null == discountType ? _self.discountType : discountType // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Discount>>,selectedDiscount: freezed == selectedDiscount ? _self.selectedDiscount : selectedDiscount // ignore: cast_nullable_to_non_nullable
as Discount?,discountPercentage: freezed == discountPercentage ? _self.discountPercentage : discountPercentage // ignore: cast_nullable_to_non_nullable
as double?,originalCost: null == originalCost ? _self.originalCost : originalCost // ignore: cast_nullable_to_non_nullable
as double,discountedCost: freezed == discountedCost ? _self.discountedCost : discountedCost // ignore: cast_nullable_to_non_nullable
as double?,newCost: freezed == newCost ? _self.newCost : newCost // ignore: cast_nullable_to_non_nullable
as double?,costAfterCleaningSuplies: freezed == costAfterCleaningSuplies ? _self.costAfterCleaningSuplies : costAfterCleaningSuplies // ignore: cast_nullable_to_non_nullable
as double?,withCleaningSupplies: null == withCleaningSupplies ? _self.withCleaningSupplies : withCleaningSupplies // ignore: cast_nullable_to_non_nullable
as bool,fees: freezed == fees ? _self.fees : fees // ignore: cast_nullable_to_non_nullable
as double?,selectedPaymentMethod: null == selectedPaymentMethod ? _self.selectedPaymentMethod : selectedPaymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,customerBalance: null == customerBalance ? _self.customerBalance : customerBalance // ignore: cast_nullable_to_non_nullable
as AsyncValue<CustomerBalanceData>,isAdvancedBalance: null == isAdvancedBalance ? _self.isAdvancedBalance : isAdvancedBalance // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of DriverPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DriverCopyWith<$Res>? get selectedDriver {
    if (_self.selectedDriver == null) {
    return null;
  }

  return $DriverCopyWith<$Res>(_self.selectedDriver!, (value) {
    return _then(_self.copyWith(selectedDriver: value));
  });
}/// Create a copy of DriverPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiscountCopyWith<$Res>? get selectedDiscount {
    if (_self.selectedDiscount == null) {
    return null;
  }

  return $DiscountCopyWith<$Res>(_self.selectedDiscount!, (value) {
    return _then(_self.copyWith(selectedDiscount: value));
  });
}
}


/// Adds pattern-matching-related methods to [DriverPaymentState].
extension DriverPaymentStatePatterns on DriverPaymentState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DriverPaymentState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DriverPaymentState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DriverPaymentState value)  $default,){
final _that = this;
switch (_that) {
case _DriverPaymentState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DriverPaymentState value)?  $default,){
final _that = this;
switch (_that) {
case _DriverPaymentState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<List<Driver>> drivers,  int? currentDriversPage,  Driver? selectedDriver,  AsyncValue<List<Discount>> discountType,  Discount? selectedDiscount,  double? discountPercentage,  double originalCost,  double? discountedCost,  double? newCost,  double? costAfterCleaningSuplies,  bool withCleaningSupplies,  double? fees,  PaymentMethod selectedPaymentMethod,  String note,  AsyncValue<CustomerBalanceData> customerBalance,  bool isAdvancedBalance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DriverPaymentState() when $default != null:
return $default(_that.drivers,_that.currentDriversPage,_that.selectedDriver,_that.discountType,_that.selectedDiscount,_that.discountPercentage,_that.originalCost,_that.discountedCost,_that.newCost,_that.costAfterCleaningSuplies,_that.withCleaningSupplies,_that.fees,_that.selectedPaymentMethod,_that.note,_that.customerBalance,_that.isAdvancedBalance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<List<Driver>> drivers,  int? currentDriversPage,  Driver? selectedDriver,  AsyncValue<List<Discount>> discountType,  Discount? selectedDiscount,  double? discountPercentage,  double originalCost,  double? discountedCost,  double? newCost,  double? costAfterCleaningSuplies,  bool withCleaningSupplies,  double? fees,  PaymentMethod selectedPaymentMethod,  String note,  AsyncValue<CustomerBalanceData> customerBalance,  bool isAdvancedBalance)  $default,) {final _that = this;
switch (_that) {
case _DriverPaymentState():
return $default(_that.drivers,_that.currentDriversPage,_that.selectedDriver,_that.discountType,_that.selectedDiscount,_that.discountPercentage,_that.originalCost,_that.discountedCost,_that.newCost,_that.costAfterCleaningSuplies,_that.withCleaningSupplies,_that.fees,_that.selectedPaymentMethod,_that.note,_that.customerBalance,_that.isAdvancedBalance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<List<Driver>> drivers,  int? currentDriversPage,  Driver? selectedDriver,  AsyncValue<List<Discount>> discountType,  Discount? selectedDiscount,  double? discountPercentage,  double originalCost,  double? discountedCost,  double? newCost,  double? costAfterCleaningSuplies,  bool withCleaningSupplies,  double? fees,  PaymentMethod selectedPaymentMethod,  String note,  AsyncValue<CustomerBalanceData> customerBalance,  bool isAdvancedBalance)?  $default,) {final _that = this;
switch (_that) {
case _DriverPaymentState() when $default != null:
return $default(_that.drivers,_that.currentDriversPage,_that.selectedDriver,_that.discountType,_that.selectedDiscount,_that.discountPercentage,_that.originalCost,_that.discountedCost,_that.newCost,_that.costAfterCleaningSuplies,_that.withCleaningSupplies,_that.fees,_that.selectedPaymentMethod,_that.note,_that.customerBalance,_that.isAdvancedBalance);case _:
  return null;

}
}

}

/// @nodoc


class _DriverPaymentState extends DriverPaymentState {
  const _DriverPaymentState({this.drivers = const AsyncLoading(), this.currentDriversPage, this.selectedDriver, this.discountType = const AsyncLoading(), this.selectedDiscount, this.discountPercentage, this.originalCost = 0.0, this.discountedCost, this.newCost, this.costAfterCleaningSuplies = 0.0, this.withCleaningSupplies = false, this.fees, this.selectedPaymentMethod = PaymentMethod.skipCash, this.note = '', this.customerBalance = const AsyncLoading(), this.isAdvancedBalance = false}): super._();
  

@override@JsonKey() final  AsyncValue<List<Driver>> drivers;
@override final  int? currentDriversPage;
@override final  Driver? selectedDriver;
@override@JsonKey() final  AsyncValue<List<Discount>> discountType;
@override final  Discount? selectedDiscount;
@override final  double? discountPercentage;
@override@JsonKey() final  double originalCost;
@override final  double? discountedCost;
@override final  double? newCost;
@override@JsonKey() final  double? costAfterCleaningSuplies;
@override@JsonKey() final  bool withCleaningSupplies;
@override final  double? fees;
@override@JsonKey() final  PaymentMethod selectedPaymentMethod;
@override@JsonKey() final  String note;
@override@JsonKey() final  AsyncValue<CustomerBalanceData> customerBalance;
@override@JsonKey() final  bool isAdvancedBalance;

/// Create a copy of DriverPaymentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DriverPaymentStateCopyWith<_DriverPaymentState> get copyWith => __$DriverPaymentStateCopyWithImpl<_DriverPaymentState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DriverPaymentState&&(identical(other.drivers, drivers) || other.drivers == drivers)&&(identical(other.currentDriversPage, currentDriversPage) || other.currentDriversPage == currentDriversPage)&&(identical(other.selectedDriver, selectedDriver) || other.selectedDriver == selectedDriver)&&(identical(other.discountType, discountType) || other.discountType == discountType)&&(identical(other.selectedDiscount, selectedDiscount) || other.selectedDiscount == selectedDiscount)&&(identical(other.discountPercentage, discountPercentage) || other.discountPercentage == discountPercentage)&&(identical(other.originalCost, originalCost) || other.originalCost == originalCost)&&(identical(other.discountedCost, discountedCost) || other.discountedCost == discountedCost)&&(identical(other.newCost, newCost) || other.newCost == newCost)&&(identical(other.costAfterCleaningSuplies, costAfterCleaningSuplies) || other.costAfterCleaningSuplies == costAfterCleaningSuplies)&&(identical(other.withCleaningSupplies, withCleaningSupplies) || other.withCleaningSupplies == withCleaningSupplies)&&(identical(other.fees, fees) || other.fees == fees)&&(identical(other.selectedPaymentMethod, selectedPaymentMethod) || other.selectedPaymentMethod == selectedPaymentMethod)&&(identical(other.note, note) || other.note == note)&&(identical(other.customerBalance, customerBalance) || other.customerBalance == customerBalance)&&(identical(other.isAdvancedBalance, isAdvancedBalance) || other.isAdvancedBalance == isAdvancedBalance));
}


@override
int get hashCode {
    return Object.hash(runtimeType,drivers,currentDriversPage,selectedDriver,discountType,selectedDiscount,discountPercentage,originalCost,discountedCost,newCost,costAfterCleaningSuplies,withCleaningSupplies,fees,selectedPaymentMethod,note,customerBalance,isAdvancedBalance);
}

@override
String toString() {
    return 'DriverPaymentState(drivers: $drivers, currentDriversPage: $currentDriversPage, selectedDriver: $selectedDriver, discountType: $discountType, selectedDiscount: $selectedDiscount, discountPercentage: $discountPercentage, originalCost: $originalCost, discountedCost: $discountedCost, newCost: $newCost, costAfterCleaningSuplies: $costAfterCleaningSuplies, withCleaningSupplies: $withCleaningSupplies, fees: $fees, selectedPaymentMethod: $selectedPaymentMethod, note: $note, customerBalance: $customerBalance, isAdvancedBalance: $isAdvancedBalance)';
}


}

/// @nodoc
abstract mixin class _$DriverPaymentStateCopyWith<$Res> implements $DriverPaymentStateCopyWith<$Res> {
  factory _$DriverPaymentStateCopyWith(_DriverPaymentState value, $Res Function(_DriverPaymentState) _then) = __$DriverPaymentStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<List<Driver>> drivers, int? currentDriversPage, Driver? selectedDriver, AsyncValue<List<Discount>> discountType, Discount? selectedDiscount, double? discountPercentage, double originalCost, double? discountedCost, double? newCost, double? costAfterCleaningSuplies, bool withCleaningSupplies, double? fees, PaymentMethod selectedPaymentMethod, String note, AsyncValue<CustomerBalanceData> customerBalance, bool isAdvancedBalance
});


@override $DriverCopyWith<$Res>? get selectedDriver;@override $DiscountCopyWith<$Res>? get selectedDiscount;

}
/// @nodoc
class __$DriverPaymentStateCopyWithImpl<$Res>
    implements _$DriverPaymentStateCopyWith<$Res> {
  __$DriverPaymentStateCopyWithImpl(this._self, this._then);

  final _DriverPaymentState _self;
  final $Res Function(_DriverPaymentState) _then;

/// Create a copy of DriverPaymentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? drivers = null,Object? currentDriversPage = freezed,Object? selectedDriver = freezed,Object? discountType = null,Object? selectedDiscount = freezed,Object? discountPercentage = freezed,Object? originalCost = null,Object? discountedCost = freezed,Object? newCost = freezed,Object? costAfterCleaningSuplies = freezed,Object? withCleaningSupplies = null,Object? fees = freezed,Object? selectedPaymentMethod = null,Object? note = null,Object? customerBalance = null,Object? isAdvancedBalance = null,}) {
  return _then(_DriverPaymentState(
drivers: null == drivers ? _self.drivers : drivers // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Driver>>,currentDriversPage: freezed == currentDriversPage ? _self.currentDriversPage : currentDriversPage // ignore: cast_nullable_to_non_nullable
as int?,selectedDriver: freezed == selectedDriver ? _self.selectedDriver : selectedDriver // ignore: cast_nullable_to_non_nullable
as Driver?,discountType: null == discountType ? _self.discountType : discountType // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<Discount>>,selectedDiscount: freezed == selectedDiscount ? _self.selectedDiscount : selectedDiscount // ignore: cast_nullable_to_non_nullable
as Discount?,discountPercentage: freezed == discountPercentage ? _self.discountPercentage : discountPercentage // ignore: cast_nullable_to_non_nullable
as double?,originalCost: null == originalCost ? _self.originalCost : originalCost // ignore: cast_nullable_to_non_nullable
as double,discountedCost: freezed == discountedCost ? _self.discountedCost : discountedCost // ignore: cast_nullable_to_non_nullable
as double?,newCost: freezed == newCost ? _self.newCost : newCost // ignore: cast_nullable_to_non_nullable
as double?,costAfterCleaningSuplies: freezed == costAfterCleaningSuplies ? _self.costAfterCleaningSuplies : costAfterCleaningSuplies // ignore: cast_nullable_to_non_nullable
as double?,withCleaningSupplies: null == withCleaningSupplies ? _self.withCleaningSupplies : withCleaningSupplies // ignore: cast_nullable_to_non_nullable
as bool,fees: freezed == fees ? _self.fees : fees // ignore: cast_nullable_to_non_nullable
as double?,selectedPaymentMethod: null == selectedPaymentMethod ? _self.selectedPaymentMethod : selectedPaymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,customerBalance: null == customerBalance ? _self.customerBalance : customerBalance // ignore: cast_nullable_to_non_nullable
as AsyncValue<CustomerBalanceData>,isAdvancedBalance: null == isAdvancedBalance ? _self.isAdvancedBalance : isAdvancedBalance // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DriverPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DriverCopyWith<$Res>? get selectedDriver {
    if (_self.selectedDriver == null) {
    return null;
  }

  return $DriverCopyWith<$Res>(_self.selectedDriver!, (value) {
    return _then(_self.copyWith(selectedDriver: value));
  });
}/// Create a copy of DriverPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiscountCopyWith<$Res>? get selectedDiscount {
    if (_self.selectedDiscount == null) {
    return null;
  }

  return $DiscountCopyWith<$Res>(_self.selectedDiscount!, (value) {
    return _then(_self.copyWith(selectedDiscount: value));
  });
}
}

// dart format on
