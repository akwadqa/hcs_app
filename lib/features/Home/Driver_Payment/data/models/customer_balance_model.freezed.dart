// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_balance_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerBalanceModel {

@JsonKey(name: 'status_code') int get statusCode;@JsonKey(name: 'error') int get error;@JsonKey(name: 'message') String get message;@JsonKey(name: 'data') CustomerBalanceData get data;
/// Create a copy of CustomerBalanceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerBalanceModelCopyWith<CustomerBalanceModel> get copyWith => _$CustomerBalanceModelCopyWithImpl<CustomerBalanceModel>(this as CustomerBalanceModel, _$identity);

  /// Serializes this CustomerBalanceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CustomerBalanceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerBalanceModel&&(identical(other.statusCode, _this.statusCode) || other.statusCode == _this.statusCode)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CustomerBalanceModel;
  return Object.hash(runtimeType,_this.statusCode,_this.error,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as CustomerBalanceModel;
  return 'CustomerBalanceModel(statusCode: ${_this.statusCode}, error: ${_this.error}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $CustomerBalanceModelCopyWith<$Res>  {
  factory $CustomerBalanceModelCopyWith(CustomerBalanceModel value, $Res Function(CustomerBalanceModel) _then) = _$CustomerBalanceModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode,@JsonKey(name: 'error') int error,@JsonKey(name: 'message') String message,@JsonKey(name: 'data') CustomerBalanceData data
});


$CustomerBalanceDataCopyWith<$Res> get data;

}
/// @nodoc
class _$CustomerBalanceModelCopyWithImpl<$Res>
    implements $CustomerBalanceModelCopyWith<$Res> {
  _$CustomerBalanceModelCopyWithImpl(this._self, this._then);

  final CustomerBalanceModel _self;
  final $Res Function(CustomerBalanceModel) _then;

/// Create a copy of CustomerBalanceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusCode = null,Object? error = null,Object? message = null,Object? data = null,}) {
  return _then(CustomerBalanceModel(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CustomerBalanceData,
  ));
}
/// Create a copy of CustomerBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerBalanceDataCopyWith<$Res> get data {
  
  return $CustomerBalanceDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomerBalanceModel].
extension CustomerBalanceModelPatterns on CustomerBalanceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerBalanceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerBalanceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerBalanceModel value)  $default,){
final _that = this;
switch (_that) {
case _CustomerBalanceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerBalanceModel value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerBalanceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode, @JsonKey(name: 'error')  int error, @JsonKey(name: 'message')  String message, @JsonKey(name: 'data')  CustomerBalanceData data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerBalanceModel() when $default != null:
return $default(_that.statusCode,_that.error,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode, @JsonKey(name: 'error')  int error, @JsonKey(name: 'message')  String message, @JsonKey(name: 'data')  CustomerBalanceData data)  $default,) {final _that = this;
switch (_that) {
case _CustomerBalanceModel():
return $default(_that.statusCode,_that.error,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'status_code')  int statusCode, @JsonKey(name: 'error')  int error, @JsonKey(name: 'message')  String message, @JsonKey(name: 'data')  CustomerBalanceData data)?  $default,) {final _that = this;
switch (_that) {
case _CustomerBalanceModel() when $default != null:
return $default(_that.statusCode,_that.error,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerBalanceModel implements CustomerBalanceModel {
  const _CustomerBalanceModel({@JsonKey(name: 'status_code') required this.statusCode, @JsonKey(name: 'error') required this.error, @JsonKey(name: 'message') required this.message, @JsonKey(name: 'data') required this.data});
  factory _CustomerBalanceModel.fromJson(Map<String, dynamic> json) => _$CustomerBalanceModelFromJson(json);

@override@JsonKey(name: 'status_code') final  int statusCode;
@override@JsonKey(name: 'error') final  int error;
@override@JsonKey(name: 'message') final  String message;
@override@JsonKey(name: 'data') final  CustomerBalanceData data;

/// Create a copy of CustomerBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerBalanceModelCopyWith<_CustomerBalanceModel> get copyWith => __$CustomerBalanceModelCopyWithImpl<_CustomerBalanceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerBalanceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerBalanceModel&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.error, error) || other.error == error)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,statusCode,error,message,data);
}

@override
String toString() {
    return 'CustomerBalanceModel(statusCode: $statusCode, error: $error, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$CustomerBalanceModelCopyWith<$Res> implements $CustomerBalanceModelCopyWith<$Res> {
  factory _$CustomerBalanceModelCopyWith(_CustomerBalanceModel value, $Res Function(_CustomerBalanceModel) _then) = __$CustomerBalanceModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode,@JsonKey(name: 'error') int error,@JsonKey(name: 'message') String message,@JsonKey(name: 'data') CustomerBalanceData data
});


@override $CustomerBalanceDataCopyWith<$Res> get data;

}
/// @nodoc
class __$CustomerBalanceModelCopyWithImpl<$Res>
    implements _$CustomerBalanceModelCopyWith<$Res> {
  __$CustomerBalanceModelCopyWithImpl(this._self, this._then);

  final _CustomerBalanceModel _self;
  final $Res Function(_CustomerBalanceModel) _then;

/// Create a copy of CustomerBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? error = null,Object? message = null,Object? data = null,}) {
  return _then(_CustomerBalanceModel(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CustomerBalanceData,
  ));
}

/// Create a copy of CustomerBalanceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerBalanceDataCopyWith<$Res> get data {
  
  return $CustomerBalanceDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$CustomerBalanceData {

@JsonKey(name: 'outstanding_balance') double get outstandingBalance;@JsonKey(name: 'advance_balance') double get advanceBalance;
/// Create a copy of CustomerBalanceData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerBalanceDataCopyWith<CustomerBalanceData> get copyWith => _$CustomerBalanceDataCopyWithImpl<CustomerBalanceData>(this as CustomerBalanceData, _$identity);

  /// Serializes this CustomerBalanceData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CustomerBalanceData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerBalanceData&&(identical(other.outstandingBalance, _this.outstandingBalance) || other.outstandingBalance == _this.outstandingBalance)&&(identical(other.advanceBalance, _this.advanceBalance) || other.advanceBalance == _this.advanceBalance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CustomerBalanceData;
  return Object.hash(runtimeType,_this.outstandingBalance,_this.advanceBalance);
}

@override
String toString() {
  final _this = this as CustomerBalanceData;
  return 'CustomerBalanceData(outstandingBalance: ${_this.outstandingBalance}, advanceBalance: ${_this.advanceBalance})';
}


}

/// @nodoc
abstract mixin class $CustomerBalanceDataCopyWith<$Res>  {
  factory $CustomerBalanceDataCopyWith(CustomerBalanceData value, $Res Function(CustomerBalanceData) _then) = _$CustomerBalanceDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'outstanding_balance') double outstandingBalance,@JsonKey(name: 'advance_balance') double advanceBalance
});




}
/// @nodoc
class _$CustomerBalanceDataCopyWithImpl<$Res>
    implements $CustomerBalanceDataCopyWith<$Res> {
  _$CustomerBalanceDataCopyWithImpl(this._self, this._then);

  final CustomerBalanceData _self;
  final $Res Function(CustomerBalanceData) _then;

/// Create a copy of CustomerBalanceData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? outstandingBalance = null,Object? advanceBalance = null,}) {
  return _then(CustomerBalanceData(
outstandingBalance: null == outstandingBalance ? _self.outstandingBalance : outstandingBalance // ignore: cast_nullable_to_non_nullable
as double,advanceBalance: null == advanceBalance ? _self.advanceBalance : advanceBalance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerBalanceData].
extension CustomerBalanceDataPatterns on CustomerBalanceData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerBalanceData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerBalanceData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerBalanceData value)  $default,){
final _that = this;
switch (_that) {
case _CustomerBalanceData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerBalanceData value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerBalanceData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'outstanding_balance')  double outstandingBalance, @JsonKey(name: 'advance_balance')  double advanceBalance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerBalanceData() when $default != null:
return $default(_that.outstandingBalance,_that.advanceBalance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'outstanding_balance')  double outstandingBalance, @JsonKey(name: 'advance_balance')  double advanceBalance)  $default,) {final _that = this;
switch (_that) {
case _CustomerBalanceData():
return $default(_that.outstandingBalance,_that.advanceBalance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'outstanding_balance')  double outstandingBalance, @JsonKey(name: 'advance_balance')  double advanceBalance)?  $default,) {final _that = this;
switch (_that) {
case _CustomerBalanceData() when $default != null:
return $default(_that.outstandingBalance,_that.advanceBalance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerBalanceData implements CustomerBalanceData {
  const _CustomerBalanceData({@JsonKey(name: 'outstanding_balance') required this.outstandingBalance, @JsonKey(name: 'advance_balance') required this.advanceBalance});
  factory _CustomerBalanceData.fromJson(Map<String, dynamic> json) => _$CustomerBalanceDataFromJson(json);

@override@JsonKey(name: 'outstanding_balance') final  double outstandingBalance;
@override@JsonKey(name: 'advance_balance') final  double advanceBalance;

/// Create a copy of CustomerBalanceData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerBalanceDataCopyWith<_CustomerBalanceData> get copyWith => __$CustomerBalanceDataCopyWithImpl<_CustomerBalanceData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerBalanceDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerBalanceData&&(identical(other.outstandingBalance, outstandingBalance) || other.outstandingBalance == outstandingBalance)&&(identical(other.advanceBalance, advanceBalance) || other.advanceBalance == advanceBalance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,outstandingBalance,advanceBalance);
}

@override
String toString() {
    return 'CustomerBalanceData(outstandingBalance: $outstandingBalance, advanceBalance: $advanceBalance)';
}


}

/// @nodoc
abstract mixin class _$CustomerBalanceDataCopyWith<$Res> implements $CustomerBalanceDataCopyWith<$Res> {
  factory _$CustomerBalanceDataCopyWith(_CustomerBalanceData value, $Res Function(_CustomerBalanceData) _then) = __$CustomerBalanceDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'outstanding_balance') double outstandingBalance,@JsonKey(name: 'advance_balance') double advanceBalance
});




}
/// @nodoc
class __$CustomerBalanceDataCopyWithImpl<$Res>
    implements _$CustomerBalanceDataCopyWith<$Res> {
  __$CustomerBalanceDataCopyWithImpl(this._self, this._then);

  final _CustomerBalanceData _self;
  final $Res Function(_CustomerBalanceData) _then;

/// Create a copy of CustomerBalanceData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? outstandingBalance = null,Object? advanceBalance = null,}) {
  return _then(_CustomerBalanceData(
outstandingBalance: null == outstandingBalance ? _self.outstandingBalance : outstandingBalance // ignore: cast_nullable_to_non_nullable
as double,advanceBalance: null == advanceBalance ? _self.advanceBalance : advanceBalance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
