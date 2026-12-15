// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_config_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ServiceConfigState {

 String? get selectedServiceType; String get selectedShiftType; bool get isPartTime; PackagesData? get selectedPackage;/// `yyyy-MM-dd`.
 String get selectedDate; List<PackagesData> get packages;/// Status of the last `fetchPackages` call.
 AsyncValue<void> get packagesRequest;/// Lowercase English week day names, as sent to the API.
 List<String> get selectedDays; List<String> get submitOrderSelectedDays; String get firstVisitDate; String get lastVisitDate; List<DateTime>? get generatedDates; String? get selectedPartTimeShift;/// Dates already locked with employees.
 List<DateTime>? get assignedDates;/// Keys are `yyyy-MM-dd`.
 Map<String, List<Employee>>? get assignedEmployeesPerDate; Map<String, String>? get assignedShiftPerDate; Map<String, String>? get assignedServiceCategory; int? get remainingVisits; DateTime? get selectedVisitDate;
/// Create a copy of ServiceConfigState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceConfigStateCopyWith<ServiceConfigState> get copyWith => _$ServiceConfigStateCopyWithImpl<ServiceConfigState>(this as ServiceConfigState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ServiceConfigState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceConfigState&&(identical(other.selectedServiceType, _this.selectedServiceType) || other.selectedServiceType == _this.selectedServiceType)&&(identical(other.selectedShiftType, _this.selectedShiftType) || other.selectedShiftType == _this.selectedShiftType)&&(identical(other.isPartTime, _this.isPartTime) || other.isPartTime == _this.isPartTime)&&(identical(other.selectedPackage, _this.selectedPackage) || other.selectedPackage == _this.selectedPackage)&&(identical(other.selectedDate, _this.selectedDate) || other.selectedDate == _this.selectedDate)&&const DeepCollectionEquality().equals(other.packages, _this.packages)&&(identical(other.packagesRequest, _this.packagesRequest) || other.packagesRequest == _this.packagesRequest)&&const DeepCollectionEquality().equals(other.selectedDays, _this.selectedDays)&&const DeepCollectionEquality().equals(other.submitOrderSelectedDays, _this.submitOrderSelectedDays)&&(identical(other.firstVisitDate, _this.firstVisitDate) || other.firstVisitDate == _this.firstVisitDate)&&(identical(other.lastVisitDate, _this.lastVisitDate) || other.lastVisitDate == _this.lastVisitDate)&&const DeepCollectionEquality().equals(other.generatedDates, _this.generatedDates)&&(identical(other.selectedPartTimeShift, _this.selectedPartTimeShift) || other.selectedPartTimeShift == _this.selectedPartTimeShift)&&const DeepCollectionEquality().equals(other.assignedDates, _this.assignedDates)&&const DeepCollectionEquality().equals(other.assignedEmployeesPerDate, _this.assignedEmployeesPerDate)&&const DeepCollectionEquality().equals(other.assignedShiftPerDate, _this.assignedShiftPerDate)&&const DeepCollectionEquality().equals(other.assignedServiceCategory, _this.assignedServiceCategory)&&(identical(other.remainingVisits, _this.remainingVisits) || other.remainingVisits == _this.remainingVisits)&&(identical(other.selectedVisitDate, _this.selectedVisitDate) || other.selectedVisitDate == _this.selectedVisitDate));
}


@override
int get hashCode {
  final _this = this as ServiceConfigState;
  return Object.hashAll([runtimeType,_this.selectedServiceType,_this.selectedShiftType,_this.isPartTime,_this.selectedPackage,_this.selectedDate,const DeepCollectionEquality().hash(_this.packages),_this.packagesRequest,const DeepCollectionEquality().hash(_this.selectedDays),const DeepCollectionEquality().hash(_this.submitOrderSelectedDays),_this.firstVisitDate,_this.lastVisitDate,const DeepCollectionEquality().hash(_this.generatedDates),_this.selectedPartTimeShift,const DeepCollectionEquality().hash(_this.assignedDates),const DeepCollectionEquality().hash(_this.assignedEmployeesPerDate),const DeepCollectionEquality().hash(_this.assignedShiftPerDate),const DeepCollectionEquality().hash(_this.assignedServiceCategory),_this.remainingVisits,_this.selectedVisitDate]);
}

@override
String toString() {
  final _this = this as ServiceConfigState;
  return 'ServiceConfigState(selectedServiceType: ${_this.selectedServiceType}, selectedShiftType: ${_this.selectedShiftType}, isPartTime: ${_this.isPartTime}, selectedPackage: ${_this.selectedPackage}, selectedDate: ${_this.selectedDate}, packages: ${_this.packages}, packagesRequest: ${_this.packagesRequest}, selectedDays: ${_this.selectedDays}, submitOrderSelectedDays: ${_this.submitOrderSelectedDays}, firstVisitDate: ${_this.firstVisitDate}, lastVisitDate: ${_this.lastVisitDate}, generatedDates: ${_this.generatedDates}, selectedPartTimeShift: ${_this.selectedPartTimeShift}, assignedDates: ${_this.assignedDates}, assignedEmployeesPerDate: ${_this.assignedEmployeesPerDate}, assignedShiftPerDate: ${_this.assignedShiftPerDate}, assignedServiceCategory: ${_this.assignedServiceCategory}, remainingVisits: ${_this.remainingVisits}, selectedVisitDate: ${_this.selectedVisitDate})';
}


}

/// @nodoc
abstract mixin class $ServiceConfigStateCopyWith<$Res>  {
  factory $ServiceConfigStateCopyWith(ServiceConfigState value, $Res Function(ServiceConfigState) _then) = _$ServiceConfigStateCopyWithImpl;
@useResult
$Res call({
 String? selectedServiceType, String selectedShiftType, bool isPartTime, PackagesData? selectedPackage, String selectedDate, List<PackagesData> packages, AsyncValue<void> packagesRequest, List<String> selectedDays, List<String> submitOrderSelectedDays, String firstVisitDate, String lastVisitDate, List<DateTime>? generatedDates, String? selectedPartTimeShift, List<DateTime>? assignedDates, Map<String, List<Employee>>? assignedEmployeesPerDate, Map<String, String>? assignedShiftPerDate, Map<String, String>? assignedServiceCategory, int? remainingVisits, DateTime? selectedVisitDate
});


$PackagesDataCopyWith<$Res>? get selectedPackage;

}
/// @nodoc
class _$ServiceConfigStateCopyWithImpl<$Res>
    implements $ServiceConfigStateCopyWith<$Res> {
  _$ServiceConfigStateCopyWithImpl(this._self, this._then);

  final ServiceConfigState _self;
  final $Res Function(ServiceConfigState) _then;

/// Create a copy of ServiceConfigState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedServiceType = freezed,Object? selectedShiftType = null,Object? isPartTime = null,Object? selectedPackage = freezed,Object? selectedDate = null,Object? packages = null,Object? packagesRequest = null,Object? selectedDays = null,Object? submitOrderSelectedDays = null,Object? firstVisitDate = null,Object? lastVisitDate = null,Object? generatedDates = freezed,Object? selectedPartTimeShift = freezed,Object? assignedDates = freezed,Object? assignedEmployeesPerDate = freezed,Object? assignedShiftPerDate = freezed,Object? assignedServiceCategory = freezed,Object? remainingVisits = freezed,Object? selectedVisitDate = freezed,}) {
  return _then(ServiceConfigState(
selectedServiceType: freezed == selectedServiceType ? _self.selectedServiceType : selectedServiceType // ignore: cast_nullable_to_non_nullable
as String?,selectedShiftType: null == selectedShiftType ? _self.selectedShiftType : selectedShiftType // ignore: cast_nullable_to_non_nullable
as String,isPartTime: null == isPartTime ? _self.isPartTime : isPartTime // ignore: cast_nullable_to_non_nullable
as bool,selectedPackage: freezed == selectedPackage ? _self.selectedPackage : selectedPackage // ignore: cast_nullable_to_non_nullable
as PackagesData?,selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as String,packages: null == packages ? _self.packages : packages // ignore: cast_nullable_to_non_nullable
as List<PackagesData>,packagesRequest: null == packagesRequest ? _self.packagesRequest : packagesRequest // ignore: cast_nullable_to_non_nullable
as AsyncValue<void>,selectedDays: null == selectedDays ? _self.selectedDays : selectedDays // ignore: cast_nullable_to_non_nullable
as List<String>,submitOrderSelectedDays: null == submitOrderSelectedDays ? _self.submitOrderSelectedDays : submitOrderSelectedDays // ignore: cast_nullable_to_non_nullable
as List<String>,firstVisitDate: null == firstVisitDate ? _self.firstVisitDate : firstVisitDate // ignore: cast_nullable_to_non_nullable
as String,lastVisitDate: null == lastVisitDate ? _self.lastVisitDate : lastVisitDate // ignore: cast_nullable_to_non_nullable
as String,generatedDates: freezed == generatedDates ? _self.generatedDates : generatedDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>?,selectedPartTimeShift: freezed == selectedPartTimeShift ? _self.selectedPartTimeShift : selectedPartTimeShift // ignore: cast_nullable_to_non_nullable
as String?,assignedDates: freezed == assignedDates ? _self.assignedDates : assignedDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>?,assignedEmployeesPerDate: freezed == assignedEmployeesPerDate ? _self.assignedEmployeesPerDate : assignedEmployeesPerDate // ignore: cast_nullable_to_non_nullable
as Map<String, List<Employee>>?,assignedShiftPerDate: freezed == assignedShiftPerDate ? _self.assignedShiftPerDate : assignedShiftPerDate // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,assignedServiceCategory: freezed == assignedServiceCategory ? _self.assignedServiceCategory : assignedServiceCategory // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,remainingVisits: freezed == remainingVisits ? _self.remainingVisits : remainingVisits // ignore: cast_nullable_to_non_nullable
as int?,selectedVisitDate: freezed == selectedVisitDate ? _self.selectedVisitDate : selectedVisitDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of ServiceConfigState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PackagesDataCopyWith<$Res>? get selectedPackage {
    if (_self.selectedPackage == null) {
    return null;
  }

  return $PackagesDataCopyWith<$Res>(_self.selectedPackage!, (value) {
    return _then(_self.copyWith(selectedPackage: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServiceConfigState].
extension ServiceConfigStatePatterns on ServiceConfigState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceConfigState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceConfigState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceConfigState value)  $default,){
final _that = this;
switch (_that) {
case _ServiceConfigState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceConfigState value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceConfigState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? selectedServiceType,  String selectedShiftType,  bool isPartTime,  PackagesData? selectedPackage,  String selectedDate,  List<PackagesData> packages,  AsyncValue<void> packagesRequest,  List<String> selectedDays,  List<String> submitOrderSelectedDays,  String firstVisitDate,  String lastVisitDate,  List<DateTime>? generatedDates,  String? selectedPartTimeShift,  List<DateTime>? assignedDates,  Map<String, List<Employee>>? assignedEmployeesPerDate,  Map<String, String>? assignedShiftPerDate,  Map<String, String>? assignedServiceCategory,  int? remainingVisits,  DateTime? selectedVisitDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceConfigState() when $default != null:
return $default(_that.selectedServiceType,_that.selectedShiftType,_that.isPartTime,_that.selectedPackage,_that.selectedDate,_that.packages,_that.packagesRequest,_that.selectedDays,_that.submitOrderSelectedDays,_that.firstVisitDate,_that.lastVisitDate,_that.generatedDates,_that.selectedPartTimeShift,_that.assignedDates,_that.assignedEmployeesPerDate,_that.assignedShiftPerDate,_that.assignedServiceCategory,_that.remainingVisits,_that.selectedVisitDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? selectedServiceType,  String selectedShiftType,  bool isPartTime,  PackagesData? selectedPackage,  String selectedDate,  List<PackagesData> packages,  AsyncValue<void> packagesRequest,  List<String> selectedDays,  List<String> submitOrderSelectedDays,  String firstVisitDate,  String lastVisitDate,  List<DateTime>? generatedDates,  String? selectedPartTimeShift,  List<DateTime>? assignedDates,  Map<String, List<Employee>>? assignedEmployeesPerDate,  Map<String, String>? assignedShiftPerDate,  Map<String, String>? assignedServiceCategory,  int? remainingVisits,  DateTime? selectedVisitDate)  $default,) {final _that = this;
switch (_that) {
case _ServiceConfigState():
return $default(_that.selectedServiceType,_that.selectedShiftType,_that.isPartTime,_that.selectedPackage,_that.selectedDate,_that.packages,_that.packagesRequest,_that.selectedDays,_that.submitOrderSelectedDays,_that.firstVisitDate,_that.lastVisitDate,_that.generatedDates,_that.selectedPartTimeShift,_that.assignedDates,_that.assignedEmployeesPerDate,_that.assignedShiftPerDate,_that.assignedServiceCategory,_that.remainingVisits,_that.selectedVisitDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? selectedServiceType,  String selectedShiftType,  bool isPartTime,  PackagesData? selectedPackage,  String selectedDate,  List<PackagesData> packages,  AsyncValue<void> packagesRequest,  List<String> selectedDays,  List<String> submitOrderSelectedDays,  String firstVisitDate,  String lastVisitDate,  List<DateTime>? generatedDates,  String? selectedPartTimeShift,  List<DateTime>? assignedDates,  Map<String, List<Employee>>? assignedEmployeesPerDate,  Map<String, String>? assignedShiftPerDate,  Map<String, String>? assignedServiceCategory,  int? remainingVisits,  DateTime? selectedVisitDate)?  $default,) {final _that = this;
switch (_that) {
case _ServiceConfigState() when $default != null:
return $default(_that.selectedServiceType,_that.selectedShiftType,_that.isPartTime,_that.selectedPackage,_that.selectedDate,_that.packages,_that.packagesRequest,_that.selectedDays,_that.submitOrderSelectedDays,_that.firstVisitDate,_that.lastVisitDate,_that.generatedDates,_that.selectedPartTimeShift,_that.assignedDates,_that.assignedEmployeesPerDate,_that.assignedShiftPerDate,_that.assignedServiceCategory,_that.remainingVisits,_that.selectedVisitDate);case _:
  return null;

}
}

}

/// @nodoc


class _ServiceConfigState extends ServiceConfigState {
  const _ServiceConfigState({this.selectedServiceType, this.selectedShiftType = _defaultShift, this.isPartTime = false, this.selectedPackage, this.selectedDate = '',  List<PackagesData> packages = const [], this.packagesRequest = const AsyncLoading(),  List<String> selectedDays = const [],  List<String> submitOrderSelectedDays = const [], this.firstVisitDate = '', this.lastVisitDate = '',  List<DateTime>? generatedDates, this.selectedPartTimeShift = '',  List<DateTime>? assignedDates,  Map<String, List<Employee>>? assignedEmployeesPerDate,  Map<String, String>? assignedShiftPerDate,  Map<String, String>? assignedServiceCategory, this.remainingVisits, this.selectedVisitDate}): _packages = packages,_selectedDays = selectedDays,_submitOrderSelectedDays = submitOrderSelectedDays,_generatedDates = generatedDates,_assignedDates = assignedDates,_assignedEmployeesPerDate = assignedEmployeesPerDate,_assignedShiftPerDate = assignedShiftPerDate,_assignedServiceCategory = assignedServiceCategory,super._();
  

@override final  String? selectedServiceType;
@override@JsonKey() final  String selectedShiftType;
@override@JsonKey() final  bool isPartTime;
@override final  PackagesData? selectedPackage;
/// `yyyy-MM-dd`.
@override@JsonKey() final  String selectedDate;
 final  List<PackagesData> _packages;
@override@JsonKey() List<PackagesData> get packages {
  if (_packages is EqualUnmodifiableListView) return _packages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_packages);
}

/// Status of the last `fetchPackages` call.
@override@JsonKey() final  AsyncValue<void> packagesRequest;
/// Lowercase English week day names, as sent to the API.
 final  List<String> _selectedDays;
/// Lowercase English week day names, as sent to the API.
@override@JsonKey() List<String> get selectedDays {
  if (_selectedDays is EqualUnmodifiableListView) return _selectedDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedDays);
}

 final  List<String> _submitOrderSelectedDays;
@override@JsonKey() List<String> get submitOrderSelectedDays {
  if (_submitOrderSelectedDays is EqualUnmodifiableListView) return _submitOrderSelectedDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_submitOrderSelectedDays);
}

@override@JsonKey() final  String firstVisitDate;
@override@JsonKey() final  String lastVisitDate;
 final  List<DateTime>? _generatedDates;
@override List<DateTime>? get generatedDates {
  final value = _generatedDates;
  if (value == null) return null;
  if (_generatedDates is EqualUnmodifiableListView) return _generatedDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  String? selectedPartTimeShift;
/// Dates already locked with employees.
 final  List<DateTime>? _assignedDates;
/// Dates already locked with employees.
@override List<DateTime>? get assignedDates {
  final value = _assignedDates;
  if (value == null) return null;
  if (_assignedDates is EqualUnmodifiableListView) return _assignedDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Keys are `yyyy-MM-dd`.
 final  Map<String, List<Employee>>? _assignedEmployeesPerDate;
/// Keys are `yyyy-MM-dd`.
@override Map<String, List<Employee>>? get assignedEmployeesPerDate {
  final value = _assignedEmployeesPerDate;
  if (value == null) return null;
  if (_assignedEmployeesPerDate is EqualUnmodifiableMapView) return _assignedEmployeesPerDate;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, String>? _assignedShiftPerDate;
@override Map<String, String>? get assignedShiftPerDate {
  final value = _assignedShiftPerDate;
  if (value == null) return null;
  if (_assignedShiftPerDate is EqualUnmodifiableMapView) return _assignedShiftPerDate;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, String>? _assignedServiceCategory;
@override Map<String, String>? get assignedServiceCategory {
  final value = _assignedServiceCategory;
  if (value == null) return null;
  if (_assignedServiceCategory is EqualUnmodifiableMapView) return _assignedServiceCategory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  int? remainingVisits;
@override final  DateTime? selectedVisitDate;

/// Create a copy of ServiceConfigState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceConfigStateCopyWith<_ServiceConfigState> get copyWith => __$ServiceConfigStateCopyWithImpl<_ServiceConfigState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceConfigState&&(identical(other.selectedServiceType, selectedServiceType) || other.selectedServiceType == selectedServiceType)&&(identical(other.selectedShiftType, selectedShiftType) || other.selectedShiftType == selectedShiftType)&&(identical(other.isPartTime, isPartTime) || other.isPartTime == isPartTime)&&(identical(other.selectedPackage, selectedPackage) || other.selectedPackage == selectedPackage)&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&const DeepCollectionEquality().equals(other.packages, _packages)&&(identical(other.packagesRequest, packagesRequest) || other.packagesRequest == packagesRequest)&&const DeepCollectionEquality().equals(other.selectedDays, _selectedDays)&&const DeepCollectionEquality().equals(other.submitOrderSelectedDays, _submitOrderSelectedDays)&&(identical(other.firstVisitDate, firstVisitDate) || other.firstVisitDate == firstVisitDate)&&(identical(other.lastVisitDate, lastVisitDate) || other.lastVisitDate == lastVisitDate)&&const DeepCollectionEquality().equals(other.generatedDates, _generatedDates)&&(identical(other.selectedPartTimeShift, selectedPartTimeShift) || other.selectedPartTimeShift == selectedPartTimeShift)&&const DeepCollectionEquality().equals(other.assignedDates, _assignedDates)&&const DeepCollectionEquality().equals(other.assignedEmployeesPerDate, _assignedEmployeesPerDate)&&const DeepCollectionEquality().equals(other.assignedShiftPerDate, _assignedShiftPerDate)&&const DeepCollectionEquality().equals(other.assignedServiceCategory, _assignedServiceCategory)&&(identical(other.remainingVisits, remainingVisits) || other.remainingVisits == remainingVisits)&&(identical(other.selectedVisitDate, selectedVisitDate) || other.selectedVisitDate == selectedVisitDate));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,selectedServiceType,selectedShiftType,isPartTime,selectedPackage,selectedDate,const DeepCollectionEquality().hash(_packages),packagesRequest,const DeepCollectionEquality().hash(_selectedDays),const DeepCollectionEquality().hash(_submitOrderSelectedDays),firstVisitDate,lastVisitDate,const DeepCollectionEquality().hash(_generatedDates),selectedPartTimeShift,const DeepCollectionEquality().hash(_assignedDates),const DeepCollectionEquality().hash(_assignedEmployeesPerDate),const DeepCollectionEquality().hash(_assignedShiftPerDate),const DeepCollectionEquality().hash(_assignedServiceCategory),remainingVisits,selectedVisitDate]);
}

@override
String toString() {
    return 'ServiceConfigState(selectedServiceType: $selectedServiceType, selectedShiftType: $selectedShiftType, isPartTime: $isPartTime, selectedPackage: $selectedPackage, selectedDate: $selectedDate, packages: $packages, packagesRequest: $packagesRequest, selectedDays: $selectedDays, submitOrderSelectedDays: $submitOrderSelectedDays, firstVisitDate: $firstVisitDate, lastVisitDate: $lastVisitDate, generatedDates: $generatedDates, selectedPartTimeShift: $selectedPartTimeShift, assignedDates: $assignedDates, assignedEmployeesPerDate: $assignedEmployeesPerDate, assignedShiftPerDate: $assignedShiftPerDate, assignedServiceCategory: $assignedServiceCategory, remainingVisits: $remainingVisits, selectedVisitDate: $selectedVisitDate)';
}


}

/// @nodoc
abstract mixin class _$ServiceConfigStateCopyWith<$Res> implements $ServiceConfigStateCopyWith<$Res> {
  factory _$ServiceConfigStateCopyWith(_ServiceConfigState value, $Res Function(_ServiceConfigState) _then) = __$ServiceConfigStateCopyWithImpl;
@override @useResult
$Res call({
 String? selectedServiceType, String selectedShiftType, bool isPartTime, PackagesData? selectedPackage, String selectedDate, List<PackagesData> packages, AsyncValue<void> packagesRequest, List<String> selectedDays, List<String> submitOrderSelectedDays, String firstVisitDate, String lastVisitDate, List<DateTime>? generatedDates, String? selectedPartTimeShift, List<DateTime>? assignedDates, Map<String, List<Employee>>? assignedEmployeesPerDate, Map<String, String>? assignedShiftPerDate, Map<String, String>? assignedServiceCategory, int? remainingVisits, DateTime? selectedVisitDate
});


@override $PackagesDataCopyWith<$Res>? get selectedPackage;

}
/// @nodoc
class __$ServiceConfigStateCopyWithImpl<$Res>
    implements _$ServiceConfigStateCopyWith<$Res> {
  __$ServiceConfigStateCopyWithImpl(this._self, this._then);

  final _ServiceConfigState _self;
  final $Res Function(_ServiceConfigState) _then;

/// Create a copy of ServiceConfigState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedServiceType = freezed,Object? selectedShiftType = null,Object? isPartTime = null,Object? selectedPackage = freezed,Object? selectedDate = null,Object? packages = null,Object? packagesRequest = null,Object? selectedDays = null,Object? submitOrderSelectedDays = null,Object? firstVisitDate = null,Object? lastVisitDate = null,Object? generatedDates = freezed,Object? selectedPartTimeShift = freezed,Object? assignedDates = freezed,Object? assignedEmployeesPerDate = freezed,Object? assignedShiftPerDate = freezed,Object? assignedServiceCategory = freezed,Object? remainingVisits = freezed,Object? selectedVisitDate = freezed,}) {
  return _then(_ServiceConfigState(
selectedServiceType: freezed == selectedServiceType ? _self.selectedServiceType : selectedServiceType // ignore: cast_nullable_to_non_nullable
as String?,selectedShiftType: null == selectedShiftType ? _self.selectedShiftType : selectedShiftType // ignore: cast_nullable_to_non_nullable
as String,isPartTime: null == isPartTime ? _self.isPartTime : isPartTime // ignore: cast_nullable_to_non_nullable
as bool,selectedPackage: freezed == selectedPackage ? _self.selectedPackage : selectedPackage // ignore: cast_nullable_to_non_nullable
as PackagesData?,selectedDate: null == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as String,packages: null == packages ? _self._packages : packages // ignore: cast_nullable_to_non_nullable
as List<PackagesData>,packagesRequest: null == packagesRequest ? _self.packagesRequest : packagesRequest // ignore: cast_nullable_to_non_nullable
as AsyncValue<void>,selectedDays: null == selectedDays ? _self._selectedDays : selectedDays // ignore: cast_nullable_to_non_nullable
as List<String>,submitOrderSelectedDays: null == submitOrderSelectedDays ? _self._submitOrderSelectedDays : submitOrderSelectedDays // ignore: cast_nullable_to_non_nullable
as List<String>,firstVisitDate: null == firstVisitDate ? _self.firstVisitDate : firstVisitDate // ignore: cast_nullable_to_non_nullable
as String,lastVisitDate: null == lastVisitDate ? _self.lastVisitDate : lastVisitDate // ignore: cast_nullable_to_non_nullable
as String,generatedDates: freezed == generatedDates ? _self._generatedDates : generatedDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>?,selectedPartTimeShift: freezed == selectedPartTimeShift ? _self.selectedPartTimeShift : selectedPartTimeShift // ignore: cast_nullable_to_non_nullable
as String?,assignedDates: freezed == assignedDates ? _self._assignedDates : assignedDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>?,assignedEmployeesPerDate: freezed == assignedEmployeesPerDate ? _self._assignedEmployeesPerDate : assignedEmployeesPerDate // ignore: cast_nullable_to_non_nullable
as Map<String, List<Employee>>?,assignedShiftPerDate: freezed == assignedShiftPerDate ? _self._assignedShiftPerDate : assignedShiftPerDate // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,assignedServiceCategory: freezed == assignedServiceCategory ? _self._assignedServiceCategory : assignedServiceCategory // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,remainingVisits: freezed == remainingVisits ? _self.remainingVisits : remainingVisits // ignore: cast_nullable_to_non_nullable
as int?,selectedVisitDate: freezed == selectedVisitDate ? _self.selectedVisitDate : selectedVisitDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of ServiceConfigState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PackagesDataCopyWith<$Res>? get selectedPackage {
    if (_self.selectedPackage == null) {
    return null;
  }

  return $PackagesDataCopyWith<$Res>(_self.selectedPackage!, (value) {
    return _then(_self.copyWith(selectedPackage: value));
  });
}
}

// dart format on
