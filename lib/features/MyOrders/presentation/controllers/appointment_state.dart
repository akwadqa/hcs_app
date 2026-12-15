import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hcs/features/MyOrders/domain/models/appointment/appoitnment_model.dart';

part 'appointment_state.freezed.dart';

@freezed
abstract class AppointmentState with _$AppointmentState {
  const factory AppointmentState({
    @Default(AsyncLoading()) AsyncValue<List<Appointment>> appointments,
  }) = _AppointmentState;
}
