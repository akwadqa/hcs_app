// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrdersReport {

@JsonKey(name: 'orders') List<ReportModel> get reports;@JsonKey(name: 'totals') Totals get total;
/// Create a copy of OrdersReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdersReportCopyWith<OrdersReport> get copyWith => _$OrdersReportCopyWithImpl<OrdersReport>(this as OrdersReport, _$identity);

  /// Serializes this OrdersReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrdersReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersReport&&const DeepCollectionEquality().equals(other.reports, _this.reports)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrdersReport;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.reports),_this.total);
}

@override
String toString() {
  final _this = this as OrdersReport;
  return 'OrdersReport(reports: ${_this.reports}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $OrdersReportCopyWith<$Res>  {
  factory $OrdersReportCopyWith(OrdersReport value, $Res Function(OrdersReport) _then) = _$OrdersReportCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'orders') List<ReportModel> reports,@JsonKey(name: 'totals') Totals total
});


$TotalsCopyWith<$Res> get total;

}
/// @nodoc
class _$OrdersReportCopyWithImpl<$Res>
    implements $OrdersReportCopyWith<$Res> {
  _$OrdersReportCopyWithImpl(this._self, this._then);

  final OrdersReport _self;
  final $Res Function(OrdersReport) _then;

/// Create a copy of OrdersReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reports = null,Object? total = null,}) {
  return _then(OrdersReport(
reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<ReportModel>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Totals,
  ));
}
/// Create a copy of OrdersReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalsCopyWith<$Res> get total {
  
  return $TotalsCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrdersReport].
extension OrdersReportPatterns on OrdersReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdersReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdersReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdersReport value)  $default,){
final _that = this;
switch (_that) {
case _OrdersReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdersReport value)?  $default,){
final _that = this;
switch (_that) {
case _OrdersReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'orders')  List<ReportModel> reports, @JsonKey(name: 'totals')  Totals total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdersReport() when $default != null:
return $default(_that.reports,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'orders')  List<ReportModel> reports, @JsonKey(name: 'totals')  Totals total)  $default,) {final _that = this;
switch (_that) {
case _OrdersReport():
return $default(_that.reports,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'orders')  List<ReportModel> reports, @JsonKey(name: 'totals')  Totals total)?  $default,) {final _that = this;
switch (_that) {
case _OrdersReport() when $default != null:
return $default(_that.reports,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrdersReport implements OrdersReport {
  const _OrdersReport({@JsonKey(name: 'orders') required  List<ReportModel> reports, @JsonKey(name: 'totals') required this.total}): _reports = reports;
  factory _OrdersReport.fromJson(Map<String, dynamic> json) => _$OrdersReportFromJson(json);

 final  List<ReportModel> _reports;
@override@JsonKey(name: 'orders') List<ReportModel> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}

@override@JsonKey(name: 'totals') final  Totals total;

/// Create a copy of OrdersReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdersReportCopyWith<_OrdersReport> get copyWith => __$OrdersReportCopyWithImpl<_OrdersReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrdersReportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdersReport&&const DeepCollectionEquality().equals(other.reports, _reports)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_reports),total);
}

@override
String toString() {
    return 'OrdersReport(reports: $reports, total: $total)';
}


}

/// @nodoc
abstract mixin class _$OrdersReportCopyWith<$Res> implements $OrdersReportCopyWith<$Res> {
  factory _$OrdersReportCopyWith(_OrdersReport value, $Res Function(_OrdersReport) _then) = __$OrdersReportCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'orders') List<ReportModel> reports,@JsonKey(name: 'totals') Totals total
});


@override $TotalsCopyWith<$Res> get total;

}
/// @nodoc
class __$OrdersReportCopyWithImpl<$Res>
    implements _$OrdersReportCopyWith<$Res> {
  __$OrdersReportCopyWithImpl(this._self, this._then);

  final _OrdersReport _self;
  final $Res Function(_OrdersReport) _then;

/// Create a copy of OrdersReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reports = null,Object? total = null,}) {
  return _then(_OrdersReport(
reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<ReportModel>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Totals,
  ));
}

/// Create a copy of OrdersReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalsCopyWith<$Res> get total {
  
  return $TotalsCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// @nodoc
mixin _$Totals {

@JsonKey(name: 'outstanding_amount') int get totalOutstandingAmount;@JsonKey(name: 'total_net_amount') int get totalNetAmount;@JsonKey(name: 'received_amount') int get totalReceivedAmount;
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
@JsonKey(name: 'outstanding_amount') int totalOutstandingAmount,@JsonKey(name: 'total_net_amount') int totalNetAmount,@JsonKey(name: 'received_amount') int totalReceivedAmount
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
@pragma('vm:prefer-inline') @override $Res call({Object? totalOutstandingAmount = null,Object? totalNetAmount = null,Object? totalReceivedAmount = null,}) {
  return _then(Totals(
totalOutstandingAmount: null == totalOutstandingAmount ? _self.totalOutstandingAmount : totalOutstandingAmount // ignore: cast_nullable_to_non_nullable
as int,totalNetAmount: null == totalNetAmount ? _self.totalNetAmount : totalNetAmount // ignore: cast_nullable_to_non_nullable
as int,totalReceivedAmount: null == totalReceivedAmount ? _self.totalReceivedAmount : totalReceivedAmount // ignore: cast_nullable_to_non_nullable
as int,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'outstanding_amount')  int totalOutstandingAmount, @JsonKey(name: 'total_net_amount')  int totalNetAmount, @JsonKey(name: 'received_amount')  int totalReceivedAmount)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'outstanding_amount')  int totalOutstandingAmount, @JsonKey(name: 'total_net_amount')  int totalNetAmount, @JsonKey(name: 'received_amount')  int totalReceivedAmount)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'outstanding_amount')  int totalOutstandingAmount, @JsonKey(name: 'total_net_amount')  int totalNetAmount, @JsonKey(name: 'received_amount')  int totalReceivedAmount)?  $default,) {final _that = this;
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
  const _Totals({@JsonKey(name: 'outstanding_amount') required this.totalOutstandingAmount, @JsonKey(name: 'total_net_amount') required this.totalNetAmount, @JsonKey(name: 'received_amount') required this.totalReceivedAmount});
  factory _Totals.fromJson(Map<String, dynamic> json) => _$TotalsFromJson(json);

@override@JsonKey(name: 'outstanding_amount') final  int totalOutstandingAmount;
@override@JsonKey(name: 'total_net_amount') final  int totalNetAmount;
@override@JsonKey(name: 'received_amount') final  int totalReceivedAmount;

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
@JsonKey(name: 'outstanding_amount') int totalOutstandingAmount,@JsonKey(name: 'total_net_amount') int totalNetAmount,@JsonKey(name: 'received_amount') int totalReceivedAmount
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
@override @pragma('vm:prefer-inline') $Res call({Object? totalOutstandingAmount = null,Object? totalNetAmount = null,Object? totalReceivedAmount = null,}) {
  return _then(_Totals(
totalOutstandingAmount: null == totalOutstandingAmount ? _self.totalOutstandingAmount : totalOutstandingAmount // ignore: cast_nullable_to_non_nullable
as int,totalNetAmount: null == totalNetAmount ? _self.totalNetAmount : totalNetAmount // ignore: cast_nullable_to_non_nullable
as int,totalReceivedAmount: null == totalReceivedAmount ? _self.totalReceivedAmount : totalReceivedAmount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ReportModel {

@JsonKey(name: 'service_order_id') String get serviceOrderId;@JsonKey(name: 'status') String get status;@JsonKey(name: 'posting_date') String get postingDate;@JsonKey(name: 'service_type') String get serviceType;@JsonKey(name: 'method_of_payment') String get methodOfPayment;@JsonKey(name: 'total_net_amount') int get totalNetAmount;
/// Create a copy of ReportModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportModelCopyWith<ReportModel> get copyWith => _$ReportModelCopyWithImpl<ReportModel>(this as ReportModel, _$identity);

  /// Serializes this ReportModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReportModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportModel&&(identical(other.serviceOrderId, _this.serviceOrderId) || other.serviceOrderId == _this.serviceOrderId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.postingDate, _this.postingDate) || other.postingDate == _this.postingDate)&&(identical(other.serviceType, _this.serviceType) || other.serviceType == _this.serviceType)&&(identical(other.methodOfPayment, _this.methodOfPayment) || other.methodOfPayment == _this.methodOfPayment)&&(identical(other.totalNetAmount, _this.totalNetAmount) || other.totalNetAmount == _this.totalNetAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReportModel;
  return Object.hash(runtimeType,_this.serviceOrderId,_this.status,_this.postingDate,_this.serviceType,_this.methodOfPayment,_this.totalNetAmount);
}

@override
String toString() {
  final _this = this as ReportModel;
  return 'ReportModel(serviceOrderId: ${_this.serviceOrderId}, status: ${_this.status}, postingDate: ${_this.postingDate}, serviceType: ${_this.serviceType}, methodOfPayment: ${_this.methodOfPayment}, totalNetAmount: ${_this.totalNetAmount})';
}


}

/// @nodoc
abstract mixin class $ReportModelCopyWith<$Res>  {
  factory $ReportModelCopyWith(ReportModel value, $Res Function(ReportModel) _then) = _$ReportModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'service_order_id') String serviceOrderId,@JsonKey(name: 'status') String status,@JsonKey(name: 'posting_date') String postingDate,@JsonKey(name: 'service_type') String serviceType,@JsonKey(name: 'method_of_payment') String methodOfPayment,@JsonKey(name: 'total_net_amount') int totalNetAmount
});




}
/// @nodoc
class _$ReportModelCopyWithImpl<$Res>
    implements $ReportModelCopyWith<$Res> {
  _$ReportModelCopyWithImpl(this._self, this._then);

  final ReportModel _self;
  final $Res Function(ReportModel) _then;

/// Create a copy of ReportModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serviceOrderId = null,Object? status = null,Object? postingDate = null,Object? serviceType = null,Object? methodOfPayment = null,Object? totalNetAmount = null,}) {
  return _then(ReportModel(
serviceOrderId: null == serviceOrderId ? _self.serviceOrderId : serviceOrderId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,postingDate: null == postingDate ? _self.postingDate : postingDate // ignore: cast_nullable_to_non_nullable
as String,serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,methodOfPayment: null == methodOfPayment ? _self.methodOfPayment : methodOfPayment // ignore: cast_nullable_to_non_nullable
as String,totalNetAmount: null == totalNetAmount ? _self.totalNetAmount : totalNetAmount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportModel].
extension ReportModelPatterns on ReportModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportModel value)  $default,){
final _that = this;
switch (_that) {
case _ReportModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReportModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'service_order_id')  String serviceOrderId, @JsonKey(name: 'status')  String status, @JsonKey(name: 'posting_date')  String postingDate, @JsonKey(name: 'service_type')  String serviceType, @JsonKey(name: 'method_of_payment')  String methodOfPayment, @JsonKey(name: 'total_net_amount')  int totalNetAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportModel() when $default != null:
return $default(_that.serviceOrderId,_that.status,_that.postingDate,_that.serviceType,_that.methodOfPayment,_that.totalNetAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'service_order_id')  String serviceOrderId, @JsonKey(name: 'status')  String status, @JsonKey(name: 'posting_date')  String postingDate, @JsonKey(name: 'service_type')  String serviceType, @JsonKey(name: 'method_of_payment')  String methodOfPayment, @JsonKey(name: 'total_net_amount')  int totalNetAmount)  $default,) {final _that = this;
switch (_that) {
case _ReportModel():
return $default(_that.serviceOrderId,_that.status,_that.postingDate,_that.serviceType,_that.methodOfPayment,_that.totalNetAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'service_order_id')  String serviceOrderId, @JsonKey(name: 'status')  String status, @JsonKey(name: 'posting_date')  String postingDate, @JsonKey(name: 'service_type')  String serviceType, @JsonKey(name: 'method_of_payment')  String methodOfPayment, @JsonKey(name: 'total_net_amount')  int totalNetAmount)?  $default,) {final _that = this;
switch (_that) {
case _ReportModel() when $default != null:
return $default(_that.serviceOrderId,_that.status,_that.postingDate,_that.serviceType,_that.methodOfPayment,_that.totalNetAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportModel implements ReportModel {
  const _ReportModel({@JsonKey(name: 'service_order_id') required this.serviceOrderId, @JsonKey(name: 'status') required this.status, @JsonKey(name: 'posting_date') required this.postingDate, @JsonKey(name: 'service_type') required this.serviceType, @JsonKey(name: 'method_of_payment') required this.methodOfPayment, @JsonKey(name: 'total_net_amount') required this.totalNetAmount});
  factory _ReportModel.fromJson(Map<String, dynamic> json) => _$ReportModelFromJson(json);

@override@JsonKey(name: 'service_order_id') final  String serviceOrderId;
@override@JsonKey(name: 'status') final  String status;
@override@JsonKey(name: 'posting_date') final  String postingDate;
@override@JsonKey(name: 'service_type') final  String serviceType;
@override@JsonKey(name: 'method_of_payment') final  String methodOfPayment;
@override@JsonKey(name: 'total_net_amount') final  int totalNetAmount;

/// Create a copy of ReportModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportModelCopyWith<_ReportModel> get copyWith => __$ReportModelCopyWithImpl<_ReportModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportModel&&(identical(other.serviceOrderId, serviceOrderId) || other.serviceOrderId == serviceOrderId)&&(identical(other.status, status) || other.status == status)&&(identical(other.postingDate, postingDate) || other.postingDate == postingDate)&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.methodOfPayment, methodOfPayment) || other.methodOfPayment == methodOfPayment)&&(identical(other.totalNetAmount, totalNetAmount) || other.totalNetAmount == totalNetAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serviceOrderId,status,postingDate,serviceType,methodOfPayment,totalNetAmount);
}

@override
String toString() {
    return 'ReportModel(serviceOrderId: $serviceOrderId, status: $status, postingDate: $postingDate, serviceType: $serviceType, methodOfPayment: $methodOfPayment, totalNetAmount: $totalNetAmount)';
}


}

/// @nodoc
abstract mixin class _$ReportModelCopyWith<$Res> implements $ReportModelCopyWith<$Res> {
  factory _$ReportModelCopyWith(_ReportModel value, $Res Function(_ReportModel) _then) = __$ReportModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'service_order_id') String serviceOrderId,@JsonKey(name: 'status') String status,@JsonKey(name: 'posting_date') String postingDate,@JsonKey(name: 'service_type') String serviceType,@JsonKey(name: 'method_of_payment') String methodOfPayment,@JsonKey(name: 'total_net_amount') int totalNetAmount
});




}
/// @nodoc
class __$ReportModelCopyWithImpl<$Res>
    implements _$ReportModelCopyWith<$Res> {
  __$ReportModelCopyWithImpl(this._self, this._then);

  final _ReportModel _self;
  final $Res Function(_ReportModel) _then;

/// Create a copy of ReportModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serviceOrderId = null,Object? status = null,Object? postingDate = null,Object? serviceType = null,Object? methodOfPayment = null,Object? totalNetAmount = null,}) {
  return _then(_ReportModel(
serviceOrderId: null == serviceOrderId ? _self.serviceOrderId : serviceOrderId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,postingDate: null == postingDate ? _self.postingDate : postingDate // ignore: cast_nullable_to_non_nullable
as String,serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,methodOfPayment: null == methodOfPayment ? _self.methodOfPayment : methodOfPayment // ignore: cast_nullable_to_non_nullable
as String,totalNetAmount: null == totalNetAmount ? _self.totalNetAmount : totalNetAmount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
