// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'services_order_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServicesOrder {

@JsonKey(name: "orders") List<Order>? get orders;@JsonKey(name: "totals") Totals? get totals;
/// Create a copy of ServicesOrder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServicesOrderCopyWith<ServicesOrder> get copyWith => _$ServicesOrderCopyWithImpl<ServicesOrder>(this as ServicesOrder, _$identity);

  /// Serializes this ServicesOrder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServicesOrder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServicesOrder&&const DeepCollectionEquality().equals(other.orders, _this.orders)&&(identical(other.totals, _this.totals) || other.totals == _this.totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServicesOrder;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.orders),_this.totals);
}

@override
String toString() {
  final _this = this as ServicesOrder;
  return 'ServicesOrder(orders: ${_this.orders}, totals: ${_this.totals})';
}


}

/// @nodoc
abstract mixin class $ServicesOrderCopyWith<$Res>  {
  factory $ServicesOrderCopyWith(ServicesOrder value, $Res Function(ServicesOrder) _then) = _$ServicesOrderCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "orders") List<Order>? orders,@JsonKey(name: "totals") Totals? totals
});


$TotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class _$ServicesOrderCopyWithImpl<$Res>
    implements $ServicesOrderCopyWith<$Res> {
  _$ServicesOrderCopyWithImpl(this._self, this._then);

  final ServicesOrder _self;
  final $Res Function(ServicesOrder) _then;

/// Create a copy of ServicesOrder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orders = freezed,Object? totals = freezed,}) {
  return _then(ServicesOrder(
orders: freezed == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<Order>?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Totals?,
  ));
}
/// Create a copy of ServicesOrder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $TotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServicesOrder].
extension ServicesOrderPatterns on ServicesOrder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServicesOrder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServicesOrder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServicesOrder value)  $default,){
final _that = this;
switch (_that) {
case _ServicesOrder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServicesOrder value)?  $default,){
final _that = this;
switch (_that) {
case _ServicesOrder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "orders")  List<Order>? orders, @JsonKey(name: "totals")  Totals? totals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServicesOrder() when $default != null:
return $default(_that.orders,_that.totals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "orders")  List<Order>? orders, @JsonKey(name: "totals")  Totals? totals)  $default,) {final _that = this;
switch (_that) {
case _ServicesOrder():
return $default(_that.orders,_that.totals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "orders")  List<Order>? orders, @JsonKey(name: "totals")  Totals? totals)?  $default,) {final _that = this;
switch (_that) {
case _ServicesOrder() when $default != null:
return $default(_that.orders,_that.totals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServicesOrder implements ServicesOrder {
  const _ServicesOrder({@JsonKey(name: "orders")  List<Order>? orders, @JsonKey(name: "totals") this.totals}): _orders = orders;
  factory _ServicesOrder.fromJson(Map<String, dynamic> json) => _$ServicesOrderFromJson(json);

 final  List<Order>? _orders;
@override@JsonKey(name: "orders") List<Order>? get orders {
  final value = _orders;
  if (value == null) return null;
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: "totals") final  Totals? totals;

/// Create a copy of ServicesOrder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServicesOrderCopyWith<_ServicesOrder> get copyWith => __$ServicesOrderCopyWithImpl<_ServicesOrder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServicesOrderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicesOrder&&const DeepCollectionEquality().equals(other.orders, _orders)&&(identical(other.totals, totals) || other.totals == totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders),totals);
}

@override
String toString() {
    return 'ServicesOrder(orders: $orders, totals: $totals)';
}


}

/// @nodoc
abstract mixin class _$ServicesOrderCopyWith<$Res> implements $ServicesOrderCopyWith<$Res> {
  factory _$ServicesOrderCopyWith(_ServicesOrder value, $Res Function(_ServicesOrder) _then) = __$ServicesOrderCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "orders") List<Order>? orders,@JsonKey(name: "totals") Totals? totals
});


@override $TotalsCopyWith<$Res>? get totals;

}
/// @nodoc
class __$ServicesOrderCopyWithImpl<$Res>
    implements _$ServicesOrderCopyWith<$Res> {
  __$ServicesOrderCopyWithImpl(this._self, this._then);

  final _ServicesOrder _self;
  final $Res Function(_ServicesOrder) _then;

/// Create a copy of ServicesOrder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orders = freezed,Object? totals = freezed,}) {
  return _then(_ServicesOrder(
orders: freezed == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<Order>?,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Totals?,
  ));
}

/// Create a copy of ServicesOrder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalsCopyWith<$Res>? get totals {
    if (_self.totals == null) {
    return null;
  }

  return $TotalsCopyWith<$Res>(_self.totals!, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// @nodoc
mixin _$Order {

@JsonKey(name: "service_order_id") String? get serviceOrderId;@JsonKey(name: "status") String? get status;@JsonKey(name: "posting_date") String? get postingDate;@JsonKey(name: "service_type") String? get serviceType;@JsonKey(name: "method_of_payment") String? get methodOfPayment;@JsonKey(name: "total_net_amount") int? get totalNetAmount;@JsonKey(name: "outstanding_amount") int? get outstandingAmount;@JsonKey(name: "received_amount") int? get receivedAmount;@JsonKey(name: "supervisor_name") String? get supervisorName;@JsonKey(name: "customer_name") String? get customerName;@JsonKey(name: "customer_phone") String? get customerPhone;@JsonKey(name: "number_of_cleaners") int? get numberOfCleaners;@JsonKey(name: "cleaners") List<String> get cleaners;@JsonKey(name: "total_number_of_visits") String? get totalNumberOfVisits;@JsonKey(name: "visit_number") String? get visitNumber;@JsonKey(name: "service_shift") String? get serviceShift;@JsonKey(name: "location") String? get location;@JsonKey(name: "location_url") String? get locationUrl;
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCopyWith<Order> get copyWith => _$OrderCopyWithImpl<Order>(this as Order, _$identity);

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Order;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order&&(identical(other.serviceOrderId, _this.serviceOrderId) || other.serviceOrderId == _this.serviceOrderId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.postingDate, _this.postingDate) || other.postingDate == _this.postingDate)&&(identical(other.serviceType, _this.serviceType) || other.serviceType == _this.serviceType)&&(identical(other.methodOfPayment, _this.methodOfPayment) || other.methodOfPayment == _this.methodOfPayment)&&(identical(other.totalNetAmount, _this.totalNetAmount) || other.totalNetAmount == _this.totalNetAmount)&&(identical(other.outstandingAmount, _this.outstandingAmount) || other.outstandingAmount == _this.outstandingAmount)&&(identical(other.receivedAmount, _this.receivedAmount) || other.receivedAmount == _this.receivedAmount)&&(identical(other.supervisorName, _this.supervisorName) || other.supervisorName == _this.supervisorName)&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName)&&(identical(other.customerPhone, _this.customerPhone) || other.customerPhone == _this.customerPhone)&&(identical(other.numberOfCleaners, _this.numberOfCleaners) || other.numberOfCleaners == _this.numberOfCleaners)&&const DeepCollectionEquality().equals(other.cleaners, _this.cleaners)&&(identical(other.totalNumberOfVisits, _this.totalNumberOfVisits) || other.totalNumberOfVisits == _this.totalNumberOfVisits)&&(identical(other.visitNumber, _this.visitNumber) || other.visitNumber == _this.visitNumber)&&(identical(other.serviceShift, _this.serviceShift) || other.serviceShift == _this.serviceShift)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.locationUrl, _this.locationUrl) || other.locationUrl == _this.locationUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Order;
  return Object.hash(runtimeType,_this.serviceOrderId,_this.status,_this.postingDate,_this.serviceType,_this.methodOfPayment,_this.totalNetAmount,_this.outstandingAmount,_this.receivedAmount,_this.supervisorName,_this.customerName,_this.customerPhone,_this.numberOfCleaners,const DeepCollectionEquality().hash(_this.cleaners),_this.totalNumberOfVisits,_this.visitNumber,_this.serviceShift,_this.location,_this.locationUrl);
}

@override
String toString() {
  final _this = this as Order;
  return 'Order(serviceOrderId: ${_this.serviceOrderId}, status: ${_this.status}, postingDate: ${_this.postingDate}, serviceType: ${_this.serviceType}, methodOfPayment: ${_this.methodOfPayment}, totalNetAmount: ${_this.totalNetAmount}, outstandingAmount: ${_this.outstandingAmount}, receivedAmount: ${_this.receivedAmount}, supervisorName: ${_this.supervisorName}, customerName: ${_this.customerName}, customerPhone: ${_this.customerPhone}, numberOfCleaners: ${_this.numberOfCleaners}, cleaners: ${_this.cleaners}, totalNumberOfVisits: ${_this.totalNumberOfVisits}, visitNumber: ${_this.visitNumber}, serviceShift: ${_this.serviceShift}, location: ${_this.location}, locationUrl: ${_this.locationUrl})';
}


}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res>  {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) = _$OrderCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "service_order_id") String? serviceOrderId,@JsonKey(name: "status") String? status,@JsonKey(name: "posting_date") String? postingDate,@JsonKey(name: "service_type") String? serviceType,@JsonKey(name: "method_of_payment") String? methodOfPayment,@JsonKey(name: "total_net_amount") int? totalNetAmount,@JsonKey(name: "outstanding_amount") int? outstandingAmount,@JsonKey(name: "received_amount") int? receivedAmount,@JsonKey(name: "supervisor_name") String? supervisorName,@JsonKey(name: "customer_name") String? customerName,@JsonKey(name: "customer_phone") String? customerPhone,@JsonKey(name: "number_of_cleaners") int? numberOfCleaners,@JsonKey(name: "cleaners") List<String> cleaners,@JsonKey(name: "total_number_of_visits") String? totalNumberOfVisits,@JsonKey(name: "visit_number") String? visitNumber,@JsonKey(name: "service_shift") String? serviceShift,@JsonKey(name: "location") String? location,@JsonKey(name: "location_url") String? locationUrl
});




}
/// @nodoc
class _$OrderCopyWithImpl<$Res>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serviceOrderId = freezed,Object? status = freezed,Object? postingDate = freezed,Object? serviceType = freezed,Object? methodOfPayment = freezed,Object? totalNetAmount = freezed,Object? outstandingAmount = freezed,Object? receivedAmount = freezed,Object? supervisorName = freezed,Object? customerName = freezed,Object? customerPhone = freezed,Object? numberOfCleaners = freezed,Object? cleaners = null,Object? totalNumberOfVisits = freezed,Object? visitNumber = freezed,Object? serviceShift = freezed,Object? location = freezed,Object? locationUrl = freezed,}) {
  return _then(Order(
serviceOrderId: freezed == serviceOrderId ? _self.serviceOrderId : serviceOrderId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,postingDate: freezed == postingDate ? _self.postingDate : postingDate // ignore: cast_nullable_to_non_nullable
as String?,serviceType: freezed == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String?,methodOfPayment: freezed == methodOfPayment ? _self.methodOfPayment : methodOfPayment // ignore: cast_nullable_to_non_nullable
as String?,totalNetAmount: freezed == totalNetAmount ? _self.totalNetAmount : totalNetAmount // ignore: cast_nullable_to_non_nullable
as int?,outstandingAmount: freezed == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,receivedAmount: freezed == receivedAmount ? _self.receivedAmount : receivedAmount // ignore: cast_nullable_to_non_nullable
as int?,supervisorName: freezed == supervisorName ? _self.supervisorName : supervisorName // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,customerPhone: freezed == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String?,numberOfCleaners: freezed == numberOfCleaners ? _self.numberOfCleaners : numberOfCleaners // ignore: cast_nullable_to_non_nullable
as int?,cleaners: null == cleaners ? _self.cleaners : cleaners // ignore: cast_nullable_to_non_nullable
as List<String>,totalNumberOfVisits: freezed == totalNumberOfVisits ? _self.totalNumberOfVisits : totalNumberOfVisits // ignore: cast_nullable_to_non_nullable
as String?,visitNumber: freezed == visitNumber ? _self.visitNumber : visitNumber // ignore: cast_nullable_to_non_nullable
as String?,serviceShift: freezed == serviceShift ? _self.serviceShift : serviceShift // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,locationUrl: freezed == locationUrl ? _self.locationUrl : locationUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order value)  $default,){
final _that = this;
switch (_that) {
case _Order():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order value)?  $default,){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "service_order_id")  String? serviceOrderId, @JsonKey(name: "status")  String? status, @JsonKey(name: "posting_date")  String? postingDate, @JsonKey(name: "service_type")  String? serviceType, @JsonKey(name: "method_of_payment")  String? methodOfPayment, @JsonKey(name: "total_net_amount")  int? totalNetAmount, @JsonKey(name: "outstanding_amount")  int? outstandingAmount, @JsonKey(name: "received_amount")  int? receivedAmount, @JsonKey(name: "supervisor_name")  String? supervisorName, @JsonKey(name: "customer_name")  String? customerName, @JsonKey(name: "customer_phone")  String? customerPhone, @JsonKey(name: "number_of_cleaners")  int? numberOfCleaners, @JsonKey(name: "cleaners")  List<String> cleaners, @JsonKey(name: "total_number_of_visits")  String? totalNumberOfVisits, @JsonKey(name: "visit_number")  String? visitNumber, @JsonKey(name: "service_shift")  String? serviceShift, @JsonKey(name: "location")  String? location, @JsonKey(name: "location_url")  String? locationUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.serviceOrderId,_that.status,_that.postingDate,_that.serviceType,_that.methodOfPayment,_that.totalNetAmount,_that.outstandingAmount,_that.receivedAmount,_that.supervisorName,_that.customerName,_that.customerPhone,_that.numberOfCleaners,_that.cleaners,_that.totalNumberOfVisits,_that.visitNumber,_that.serviceShift,_that.location,_that.locationUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "service_order_id")  String? serviceOrderId, @JsonKey(name: "status")  String? status, @JsonKey(name: "posting_date")  String? postingDate, @JsonKey(name: "service_type")  String? serviceType, @JsonKey(name: "method_of_payment")  String? methodOfPayment, @JsonKey(name: "total_net_amount")  int? totalNetAmount, @JsonKey(name: "outstanding_amount")  int? outstandingAmount, @JsonKey(name: "received_amount")  int? receivedAmount, @JsonKey(name: "supervisor_name")  String? supervisorName, @JsonKey(name: "customer_name")  String? customerName, @JsonKey(name: "customer_phone")  String? customerPhone, @JsonKey(name: "number_of_cleaners")  int? numberOfCleaners, @JsonKey(name: "cleaners")  List<String> cleaners, @JsonKey(name: "total_number_of_visits")  String? totalNumberOfVisits, @JsonKey(name: "visit_number")  String? visitNumber, @JsonKey(name: "service_shift")  String? serviceShift, @JsonKey(name: "location")  String? location, @JsonKey(name: "location_url")  String? locationUrl)  $default,) {final _that = this;
switch (_that) {
case _Order():
return $default(_that.serviceOrderId,_that.status,_that.postingDate,_that.serviceType,_that.methodOfPayment,_that.totalNetAmount,_that.outstandingAmount,_that.receivedAmount,_that.supervisorName,_that.customerName,_that.customerPhone,_that.numberOfCleaners,_that.cleaners,_that.totalNumberOfVisits,_that.visitNumber,_that.serviceShift,_that.location,_that.locationUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "service_order_id")  String? serviceOrderId, @JsonKey(name: "status")  String? status, @JsonKey(name: "posting_date")  String? postingDate, @JsonKey(name: "service_type")  String? serviceType, @JsonKey(name: "method_of_payment")  String? methodOfPayment, @JsonKey(name: "total_net_amount")  int? totalNetAmount, @JsonKey(name: "outstanding_amount")  int? outstandingAmount, @JsonKey(name: "received_amount")  int? receivedAmount, @JsonKey(name: "supervisor_name")  String? supervisorName, @JsonKey(name: "customer_name")  String? customerName, @JsonKey(name: "customer_phone")  String? customerPhone, @JsonKey(name: "number_of_cleaners")  int? numberOfCleaners, @JsonKey(name: "cleaners")  List<String> cleaners, @JsonKey(name: "total_number_of_visits")  String? totalNumberOfVisits, @JsonKey(name: "visit_number")  String? visitNumber, @JsonKey(name: "service_shift")  String? serviceShift, @JsonKey(name: "location")  String? location, @JsonKey(name: "location_url")  String? locationUrl)?  $default,) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.serviceOrderId,_that.status,_that.postingDate,_that.serviceType,_that.methodOfPayment,_that.totalNetAmount,_that.outstandingAmount,_that.receivedAmount,_that.supervisorName,_that.customerName,_that.customerPhone,_that.numberOfCleaners,_that.cleaners,_that.totalNumberOfVisits,_that.visitNumber,_that.serviceShift,_that.location,_that.locationUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Order implements Order {
  const _Order({@JsonKey(name: "service_order_id") this.serviceOrderId, @JsonKey(name: "status") this.status, @JsonKey(name: "posting_date") this.postingDate, @JsonKey(name: "service_type") this.serviceType, @JsonKey(name: "method_of_payment") this.methodOfPayment, @JsonKey(name: "total_net_amount") this.totalNetAmount, @JsonKey(name: "outstanding_amount") this.outstandingAmount, @JsonKey(name: "received_amount") this.receivedAmount, @JsonKey(name: "supervisor_name") this.supervisorName, @JsonKey(name: "customer_name") this.customerName, @JsonKey(name: "customer_phone") this.customerPhone, @JsonKey(name: "number_of_cleaners") this.numberOfCleaners, @JsonKey(name: "cleaners")  List<String> cleaners = const [], @JsonKey(name: "total_number_of_visits") this.totalNumberOfVisits, @JsonKey(name: "visit_number") this.visitNumber, @JsonKey(name: "service_shift") this.serviceShift, @JsonKey(name: "location") this.location, @JsonKey(name: "location_url") this.locationUrl}): _cleaners = cleaners;
  factory _Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

@override@JsonKey(name: "service_order_id") final  String? serviceOrderId;
@override@JsonKey(name: "status") final  String? status;
@override@JsonKey(name: "posting_date") final  String? postingDate;
@override@JsonKey(name: "service_type") final  String? serviceType;
@override@JsonKey(name: "method_of_payment") final  String? methodOfPayment;
@override@JsonKey(name: "total_net_amount") final  int? totalNetAmount;
@override@JsonKey(name: "outstanding_amount") final  int? outstandingAmount;
@override@JsonKey(name: "received_amount") final  int? receivedAmount;
@override@JsonKey(name: "supervisor_name") final  String? supervisorName;
@override@JsonKey(name: "customer_name") final  String? customerName;
@override@JsonKey(name: "customer_phone") final  String? customerPhone;
@override@JsonKey(name: "number_of_cleaners") final  int? numberOfCleaners;
 final  List<String> _cleaners;
@override@JsonKey(name: "cleaners") List<String> get cleaners {
  if (_cleaners is EqualUnmodifiableListView) return _cleaners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cleaners);
}

@override@JsonKey(name: "total_number_of_visits") final  String? totalNumberOfVisits;
@override@JsonKey(name: "visit_number") final  String? visitNumber;
@override@JsonKey(name: "service_shift") final  String? serviceShift;
@override@JsonKey(name: "location") final  String? location;
@override@JsonKey(name: "location_url") final  String? locationUrl;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCopyWith<_Order> get copyWith => __$OrderCopyWithImpl<_Order>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order&&(identical(other.serviceOrderId, serviceOrderId) || other.serviceOrderId == serviceOrderId)&&(identical(other.status, status) || other.status == status)&&(identical(other.postingDate, postingDate) || other.postingDate == postingDate)&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.methodOfPayment, methodOfPayment) || other.methodOfPayment == methodOfPayment)&&(identical(other.totalNetAmount, totalNetAmount) || other.totalNetAmount == totalNetAmount)&&(identical(other.outstandingAmount, outstandingAmount) || other.outstandingAmount == outstandingAmount)&&(identical(other.receivedAmount, receivedAmount) || other.receivedAmount == receivedAmount)&&(identical(other.supervisorName, supervisorName) || other.supervisorName == supervisorName)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.numberOfCleaners, numberOfCleaners) || other.numberOfCleaners == numberOfCleaners)&&const DeepCollectionEquality().equals(other.cleaners, _cleaners)&&(identical(other.totalNumberOfVisits, totalNumberOfVisits) || other.totalNumberOfVisits == totalNumberOfVisits)&&(identical(other.visitNumber, visitNumber) || other.visitNumber == visitNumber)&&(identical(other.serviceShift, serviceShift) || other.serviceShift == serviceShift)&&(identical(other.location, location) || other.location == location)&&(identical(other.locationUrl, locationUrl) || other.locationUrl == locationUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serviceOrderId,status,postingDate,serviceType,methodOfPayment,totalNetAmount,outstandingAmount,receivedAmount,supervisorName,customerName,customerPhone,numberOfCleaners,const DeepCollectionEquality().hash(_cleaners),totalNumberOfVisits,visitNumber,serviceShift,location,locationUrl);
}

@override
String toString() {
    return 'Order(serviceOrderId: $serviceOrderId, status: $status, postingDate: $postingDate, serviceType: $serviceType, methodOfPayment: $methodOfPayment, totalNetAmount: $totalNetAmount, outstandingAmount: $outstandingAmount, receivedAmount: $receivedAmount, supervisorName: $supervisorName, customerName: $customerName, customerPhone: $customerPhone, numberOfCleaners: $numberOfCleaners, cleaners: $cleaners, totalNumberOfVisits: $totalNumberOfVisits, visitNumber: $visitNumber, serviceShift: $serviceShift, location: $location, locationUrl: $locationUrl)';
}


}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) = __$OrderCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "service_order_id") String? serviceOrderId,@JsonKey(name: "status") String? status,@JsonKey(name: "posting_date") String? postingDate,@JsonKey(name: "service_type") String? serviceType,@JsonKey(name: "method_of_payment") String? methodOfPayment,@JsonKey(name: "total_net_amount") int? totalNetAmount,@JsonKey(name: "outstanding_amount") int? outstandingAmount,@JsonKey(name: "received_amount") int? receivedAmount,@JsonKey(name: "supervisor_name") String? supervisorName,@JsonKey(name: "customer_name") String? customerName,@JsonKey(name: "customer_phone") String? customerPhone,@JsonKey(name: "number_of_cleaners") int? numberOfCleaners,@JsonKey(name: "cleaners") List<String> cleaners,@JsonKey(name: "total_number_of_visits") String? totalNumberOfVisits,@JsonKey(name: "visit_number") String? visitNumber,@JsonKey(name: "service_shift") String? serviceShift,@JsonKey(name: "location") String? location,@JsonKey(name: "location_url") String? locationUrl
});




}
/// @nodoc
class __$OrderCopyWithImpl<$Res>
    implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serviceOrderId = freezed,Object? status = freezed,Object? postingDate = freezed,Object? serviceType = freezed,Object? methodOfPayment = freezed,Object? totalNetAmount = freezed,Object? outstandingAmount = freezed,Object? receivedAmount = freezed,Object? supervisorName = freezed,Object? customerName = freezed,Object? customerPhone = freezed,Object? numberOfCleaners = freezed,Object? cleaners = null,Object? totalNumberOfVisits = freezed,Object? visitNumber = freezed,Object? serviceShift = freezed,Object? location = freezed,Object? locationUrl = freezed,}) {
  return _then(_Order(
serviceOrderId: freezed == serviceOrderId ? _self.serviceOrderId : serviceOrderId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,postingDate: freezed == postingDate ? _self.postingDate : postingDate // ignore: cast_nullable_to_non_nullable
as String?,serviceType: freezed == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String?,methodOfPayment: freezed == methodOfPayment ? _self.methodOfPayment : methodOfPayment // ignore: cast_nullable_to_non_nullable
as String?,totalNetAmount: freezed == totalNetAmount ? _self.totalNetAmount : totalNetAmount // ignore: cast_nullable_to_non_nullable
as int?,outstandingAmount: freezed == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,receivedAmount: freezed == receivedAmount ? _self.receivedAmount : receivedAmount // ignore: cast_nullable_to_non_nullable
as int?,supervisorName: freezed == supervisorName ? _self.supervisorName : supervisorName // ignore: cast_nullable_to_non_nullable
as String?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,customerPhone: freezed == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String?,numberOfCleaners: freezed == numberOfCleaners ? _self.numberOfCleaners : numberOfCleaners // ignore: cast_nullable_to_non_nullable
as int?,cleaners: null == cleaners ? _self._cleaners : cleaners // ignore: cast_nullable_to_non_nullable
as List<String>,totalNumberOfVisits: freezed == totalNumberOfVisits ? _self.totalNumberOfVisits : totalNumberOfVisits // ignore: cast_nullable_to_non_nullable
as String?,visitNumber: freezed == visitNumber ? _self.visitNumber : visitNumber // ignore: cast_nullable_to_non_nullable
as String?,serviceShift: freezed == serviceShift ? _self.serviceShift : serviceShift // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,locationUrl: freezed == locationUrl ? _self.locationUrl : locationUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Totals {

@JsonKey(name: "total_outstanding_amount") int? get totalOutstandingAmount;@JsonKey(name: "total_net_amount") int? get totalNetAmount;@JsonKey(name: "total_received_amount") int? get totalReceivedAmount;
/// Create a copy of Totals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotalsCopyWith<Totals> get copyWith => _$TotalsCopyWithImpl<Totals>(this as Totals, _$identity);

  /// Serializes this Totals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Totals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Totals&&(identical(other.totalOutstandingAmount, _this.totalOutstandingAmount) || other.totalOutstandingAmount == _this.totalOutstandingAmount)&&(identical(other.totalNetAmount, _this.totalNetAmount) || other.totalNetAmount == _this.totalNetAmount)&&(identical(other.totalReceivedAmount, _this.totalReceivedAmount) || other.totalReceivedAmount == _this.totalReceivedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Totals;
  return Object.hash(runtimeType,_this.totalOutstandingAmount,_this.totalNetAmount,_this.totalReceivedAmount);
}

@override
String toString() {
  final _this = this as Totals;
  return 'Totals(totalOutstandingAmount: ${_this.totalOutstandingAmount}, totalNetAmount: ${_this.totalNetAmount}, totalReceivedAmount: ${_this.totalReceivedAmount})';
}


}

/// @nodoc
abstract mixin class $TotalsCopyWith<$Res>  {
  factory $TotalsCopyWith(Totals value, $Res Function(Totals) _then) = _$TotalsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "total_outstanding_amount") int? totalOutstandingAmount,@JsonKey(name: "total_net_amount") int? totalNetAmount,@JsonKey(name: "total_received_amount") int? totalReceivedAmount
});




}
/// @nodoc
class _$TotalsCopyWithImpl<$Res>
    implements $TotalsCopyWith<$Res> {
  _$TotalsCopyWithImpl(this._self, this._then);

  final Totals _self;
  final $Res Function(Totals) _then;

/// Create a copy of Totals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalOutstandingAmount = freezed,Object? totalNetAmount = freezed,Object? totalReceivedAmount = freezed,}) {
  return _then(Totals(
totalOutstandingAmount: freezed == totalOutstandingAmount ? _self.totalOutstandingAmount : totalOutstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,totalNetAmount: freezed == totalNetAmount ? _self.totalNetAmount : totalNetAmount // ignore: cast_nullable_to_non_nullable
as int?,totalReceivedAmount: freezed == totalReceivedAmount ? _self.totalReceivedAmount : totalReceivedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Totals].
extension TotalsPatterns on Totals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Totals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Totals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Totals value)  $default,){
final _that = this;
switch (_that) {
case _Totals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Totals value)?  $default,){
final _that = this;
switch (_that) {
case _Totals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "total_outstanding_amount")  int? totalOutstandingAmount, @JsonKey(name: "total_net_amount")  int? totalNetAmount, @JsonKey(name: "total_received_amount")  int? totalReceivedAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Totals() when $default != null:
return $default(_that.totalOutstandingAmount,_that.totalNetAmount,_that.totalReceivedAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "total_outstanding_amount")  int? totalOutstandingAmount, @JsonKey(name: "total_net_amount")  int? totalNetAmount, @JsonKey(name: "total_received_amount")  int? totalReceivedAmount)  $default,) {final _that = this;
switch (_that) {
case _Totals():
return $default(_that.totalOutstandingAmount,_that.totalNetAmount,_that.totalReceivedAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "total_outstanding_amount")  int? totalOutstandingAmount, @JsonKey(name: "total_net_amount")  int? totalNetAmount, @JsonKey(name: "total_received_amount")  int? totalReceivedAmount)?  $default,) {final _that = this;
switch (_that) {
case _Totals() when $default != null:
return $default(_that.totalOutstandingAmount,_that.totalNetAmount,_that.totalReceivedAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Totals implements Totals {
  const _Totals({@JsonKey(name: "total_outstanding_amount") this.totalOutstandingAmount, @JsonKey(name: "total_net_amount") this.totalNetAmount, @JsonKey(name: "total_received_amount") this.totalReceivedAmount});
  factory _Totals.fromJson(Map<String, dynamic> json) => _$TotalsFromJson(json);

@override@JsonKey(name: "total_outstanding_amount") final  int? totalOutstandingAmount;
@override@JsonKey(name: "total_net_amount") final  int? totalNetAmount;
@override@JsonKey(name: "total_received_amount") final  int? totalReceivedAmount;

/// Create a copy of Totals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotalsCopyWith<_Totals> get copyWith => __$TotalsCopyWithImpl<_Totals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TotalsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Totals&&(identical(other.totalOutstandingAmount, totalOutstandingAmount) || other.totalOutstandingAmount == totalOutstandingAmount)&&(identical(other.totalNetAmount, totalNetAmount) || other.totalNetAmount == totalNetAmount)&&(identical(other.totalReceivedAmount, totalReceivedAmount) || other.totalReceivedAmount == totalReceivedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalOutstandingAmount,totalNetAmount,totalReceivedAmount);
}

@override
String toString() {
    return 'Totals(totalOutstandingAmount: $totalOutstandingAmount, totalNetAmount: $totalNetAmount, totalReceivedAmount: $totalReceivedAmount)';
}


}

/// @nodoc
abstract mixin class _$TotalsCopyWith<$Res> implements $TotalsCopyWith<$Res> {
  factory _$TotalsCopyWith(_Totals value, $Res Function(_Totals) _then) = __$TotalsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "total_outstanding_amount") int? totalOutstandingAmount,@JsonKey(name: "total_net_amount") int? totalNetAmount,@JsonKey(name: "total_received_amount") int? totalReceivedAmount
});




}
/// @nodoc
class __$TotalsCopyWithImpl<$Res>
    implements _$TotalsCopyWith<$Res> {
  __$TotalsCopyWithImpl(this._self, this._then);

  final _Totals _self;
  final $Res Function(_Totals) _then;

/// Create a copy of Totals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalOutstandingAmount = freezed,Object? totalNetAmount = freezed,Object? totalReceivedAmount = freezed,}) {
  return _then(_Totals(
totalOutstandingAmount: freezed == totalOutstandingAmount ? _self.totalOutstandingAmount : totalOutstandingAmount // ignore: cast_nullable_to_non_nullable
as int?,totalNetAmount: freezed == totalNetAmount ? _self.totalNetAmount : totalNetAmount // ignore: cast_nullable_to_non_nullable
as int?,totalReceivedAmount: freezed == totalReceivedAmount ? _self.totalReceivedAmount : totalReceivedAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
