// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitSummary {

 int get visitNumber; DateTime get date; String get shiftType; String get serviceCategory; List<Employee> get employees;
/// Create a copy of VisitSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitSummaryCopyWith<VisitSummary> get copyWith => _$VisitSummaryCopyWithImpl<VisitSummary>(this as VisitSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VisitSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitSummary&&(identical(other.visitNumber, _this.visitNumber) || other.visitNumber == _this.visitNumber)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.shiftType, _this.shiftType) || other.shiftType == _this.shiftType)&&(identical(other.serviceCategory, _this.serviceCategory) || other.serviceCategory == _this.serviceCategory)&&const DeepCollectionEquality().equals(other.employees, _this.employees));
}


@override
int get hashCode {
  final _this = this as VisitSummary;
  return Object.hash(runtimeType,_this.visitNumber,_this.date,_this.shiftType,_this.serviceCategory,const DeepCollectionEquality().hash(_this.employees));
}

@override
String toString() {
  final _this = this as VisitSummary;
  return 'VisitSummary(visitNumber: ${_this.visitNumber}, date: ${_this.date}, shiftType: ${_this.shiftType}, serviceCategory: ${_this.serviceCategory}, employees: ${_this.employees})';
}


}

/// @nodoc
abstract mixin class $VisitSummaryCopyWith<$Res>  {
  factory $VisitSummaryCopyWith(VisitSummary value, $Res Function(VisitSummary) _then) = _$VisitSummaryCopyWithImpl;
@useResult
$Res call({
 int visitNumber, DateTime date, String shiftType, String serviceCategory, List<Employee> employees
});




}
/// @nodoc
class _$VisitSummaryCopyWithImpl<$Res>
    implements $VisitSummaryCopyWith<$Res> {
  _$VisitSummaryCopyWithImpl(this._self, this._then);

  final VisitSummary _self;
  final $Res Function(VisitSummary) _then;

/// Create a copy of VisitSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? visitNumber = null,Object? date = null,Object? shiftType = null,Object? serviceCategory = null,Object? employees = null,}) {
  return _then(VisitSummary(
visitNumber: null == visitNumber ? _self.visitNumber : visitNumber // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,shiftType: null == shiftType ? _self.shiftType : shiftType // ignore: cast_nullable_to_non_nullable
as String,serviceCategory: null == serviceCategory ? _self.serviceCategory : serviceCategory // ignore: cast_nullable_to_non_nullable
as String,employees: null == employees ? _self.employees : employees // ignore: cast_nullable_to_non_nullable
as List<Employee>,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitSummary].
extension VisitSummaryPatterns on VisitSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitSummary value)  $default,){
final _that = this;
switch (_that) {
case _VisitSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitSummary value)?  $default,){
final _that = this;
switch (_that) {
case _VisitSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int visitNumber,  DateTime date,  String shiftType,  String serviceCategory,  List<Employee> employees)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitSummary() when $default != null:
return $default(_that.visitNumber,_that.date,_that.shiftType,_that.serviceCategory,_that.employees);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int visitNumber,  DateTime date,  String shiftType,  String serviceCategory,  List<Employee> employees)  $default,) {final _that = this;
switch (_that) {
case _VisitSummary():
return $default(_that.visitNumber,_that.date,_that.shiftType,_that.serviceCategory,_that.employees);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int visitNumber,  DateTime date,  String shiftType,  String serviceCategory,  List<Employee> employees)?  $default,) {final _that = this;
switch (_that) {
case _VisitSummary() when $default != null:
return $default(_that.visitNumber,_that.date,_that.shiftType,_that.serviceCategory,_that.employees);case _:
  return null;

}
}

}

/// @nodoc


class _VisitSummary implements VisitSummary {
  const _VisitSummary({required this.visitNumber, required this.date, required this.shiftType, required this.serviceCategory, required  List<Employee> employees}): _employees = employees;
  

@override final  int visitNumber;
@override final  DateTime date;
@override final  String shiftType;
@override final  String serviceCategory;
 final  List<Employee> _employees;
@override List<Employee> get employees {
  if (_employees is EqualUnmodifiableListView) return _employees;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_employees);
}


/// Create a copy of VisitSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitSummaryCopyWith<_VisitSummary> get copyWith => __$VisitSummaryCopyWithImpl<_VisitSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitSummary&&(identical(other.visitNumber, visitNumber) || other.visitNumber == visitNumber)&&(identical(other.date, date) || other.date == date)&&(identical(other.shiftType, shiftType) || other.shiftType == shiftType)&&(identical(other.serviceCategory, serviceCategory) || other.serviceCategory == serviceCategory)&&const DeepCollectionEquality().equals(other.employees, _employees));
}


@override
int get hashCode {
    return Object.hash(runtimeType,visitNumber,date,shiftType,serviceCategory,const DeepCollectionEquality().hash(_employees));
}

@override
String toString() {
    return 'VisitSummary(visitNumber: $visitNumber, date: $date, shiftType: $shiftType, serviceCategory: $serviceCategory, employees: $employees)';
}


}

/// @nodoc
abstract mixin class _$VisitSummaryCopyWith<$Res> implements $VisitSummaryCopyWith<$Res> {
  factory _$VisitSummaryCopyWith(_VisitSummary value, $Res Function(_VisitSummary) _then) = __$VisitSummaryCopyWithImpl;
@override @useResult
$Res call({
 int visitNumber, DateTime date, String shiftType, String serviceCategory, List<Employee> employees
});




}
/// @nodoc
class __$VisitSummaryCopyWithImpl<$Res>
    implements _$VisitSummaryCopyWith<$Res> {
  __$VisitSummaryCopyWithImpl(this._self, this._then);

  final _VisitSummary _self;
  final $Res Function(_VisitSummary) _then;

/// Create a copy of VisitSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? visitNumber = null,Object? date = null,Object? shiftType = null,Object? serviceCategory = null,Object? employees = null,}) {
  return _then(_VisitSummary(
visitNumber: null == visitNumber ? _self.visitNumber : visitNumber // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,shiftType: null == shiftType ? _self.shiftType : shiftType // ignore: cast_nullable_to_non_nullable
as String,serviceCategory: null == serviceCategory ? _self.serviceCategory : serviceCategory // ignore: cast_nullable_to_non_nullable
as String,employees: null == employees ? _self._employees : employees // ignore: cast_nullable_to_non_nullable
as List<Employee>,
  ));
}


}

/// @nodoc
mixin _$OrderSummary {

 String get serviceCategory; String get serviceType; String get shiftType; List<VisitSummary> get visits;
/// Create a copy of OrderSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderSummaryCopyWith<OrderSummary> get copyWith => _$OrderSummaryCopyWithImpl<OrderSummary>(this as OrderSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderSummary&&(identical(other.serviceCategory, _this.serviceCategory) || other.serviceCategory == _this.serviceCategory)&&(identical(other.serviceType, _this.serviceType) || other.serviceType == _this.serviceType)&&(identical(other.shiftType, _this.shiftType) || other.shiftType == _this.shiftType)&&const DeepCollectionEquality().equals(other.visits, _this.visits));
}


@override
int get hashCode {
  final _this = this as OrderSummary;
  return Object.hash(runtimeType,_this.serviceCategory,_this.serviceType,_this.shiftType,const DeepCollectionEquality().hash(_this.visits));
}

@override
String toString() {
  final _this = this as OrderSummary;
  return 'OrderSummary(serviceCategory: ${_this.serviceCategory}, serviceType: ${_this.serviceType}, shiftType: ${_this.shiftType}, visits: ${_this.visits})';
}


}

/// @nodoc
abstract mixin class $OrderSummaryCopyWith<$Res>  {
  factory $OrderSummaryCopyWith(OrderSummary value, $Res Function(OrderSummary) _then) = _$OrderSummaryCopyWithImpl;
@useResult
$Res call({
 String serviceCategory, String serviceType, String shiftType, List<VisitSummary> visits
});




}
/// @nodoc
class _$OrderSummaryCopyWithImpl<$Res>
    implements $OrderSummaryCopyWith<$Res> {
  _$OrderSummaryCopyWithImpl(this._self, this._then);

  final OrderSummary _self;
  final $Res Function(OrderSummary) _then;

/// Create a copy of OrderSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serviceCategory = null,Object? serviceType = null,Object? shiftType = null,Object? visits = null,}) {
  return _then(OrderSummary(
serviceCategory: null == serviceCategory ? _self.serviceCategory : serviceCategory // ignore: cast_nullable_to_non_nullable
as String,serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,shiftType: null == shiftType ? _self.shiftType : shiftType // ignore: cast_nullable_to_non_nullable
as String,visits: null == visits ? _self.visits : visits // ignore: cast_nullable_to_non_nullable
as List<VisitSummary>,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderSummary].
extension OrderSummaryPatterns on OrderSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderSummary value)  $default,){
final _that = this;
switch (_that) {
case _OrderSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderSummary value)?  $default,){
final _that = this;
switch (_that) {
case _OrderSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String serviceCategory,  String serviceType,  String shiftType,  List<VisitSummary> visits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderSummary() when $default != null:
return $default(_that.serviceCategory,_that.serviceType,_that.shiftType,_that.visits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String serviceCategory,  String serviceType,  String shiftType,  List<VisitSummary> visits)  $default,) {final _that = this;
switch (_that) {
case _OrderSummary():
return $default(_that.serviceCategory,_that.serviceType,_that.shiftType,_that.visits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String serviceCategory,  String serviceType,  String shiftType,  List<VisitSummary> visits)?  $default,) {final _that = this;
switch (_that) {
case _OrderSummary() when $default != null:
return $default(_that.serviceCategory,_that.serviceType,_that.shiftType,_that.visits);case _:
  return null;

}
}

}

/// @nodoc


class _OrderSummary implements OrderSummary {
  const _OrderSummary({required this.serviceCategory, required this.serviceType, required this.shiftType, required  List<VisitSummary> visits}): _visits = visits;
  

@override final  String serviceCategory;
@override final  String serviceType;
@override final  String shiftType;
 final  List<VisitSummary> _visits;
@override List<VisitSummary> get visits {
  if (_visits is EqualUnmodifiableListView) return _visits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visits);
}


/// Create a copy of OrderSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderSummaryCopyWith<_OrderSummary> get copyWith => __$OrderSummaryCopyWithImpl<_OrderSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderSummary&&(identical(other.serviceCategory, serviceCategory) || other.serviceCategory == serviceCategory)&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType)&&(identical(other.shiftType, shiftType) || other.shiftType == shiftType)&&const DeepCollectionEquality().equals(other.visits, _visits));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serviceCategory,serviceType,shiftType,const DeepCollectionEquality().hash(_visits));
}

@override
String toString() {
    return 'OrderSummary(serviceCategory: $serviceCategory, serviceType: $serviceType, shiftType: $shiftType, visits: $visits)';
}


}

/// @nodoc
abstract mixin class _$OrderSummaryCopyWith<$Res> implements $OrderSummaryCopyWith<$Res> {
  factory _$OrderSummaryCopyWith(_OrderSummary value, $Res Function(_OrderSummary) _then) = __$OrderSummaryCopyWithImpl;
@override @useResult
$Res call({
 String serviceCategory, String serviceType, String shiftType, List<VisitSummary> visits
});




}
/// @nodoc
class __$OrderSummaryCopyWithImpl<$Res>
    implements _$OrderSummaryCopyWith<$Res> {
  __$OrderSummaryCopyWithImpl(this._self, this._then);

  final _OrderSummary _self;
  final $Res Function(_OrderSummary) _then;

/// Create a copy of OrderSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serviceCategory = null,Object? serviceType = null,Object? shiftType = null,Object? visits = null,}) {
  return _then(_OrderSummary(
serviceCategory: null == serviceCategory ? _self.serviceCategory : serviceCategory // ignore: cast_nullable_to_non_nullable
as String,serviceType: null == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String,shiftType: null == shiftType ? _self.shiftType : shiftType // ignore: cast_nullable_to_non_nullable
as String,visits: null == visits ? _self._visits : visits // ignore: cast_nullable_to_non_nullable
as List<VisitSummary>,
  ));
}


}

// dart format on
