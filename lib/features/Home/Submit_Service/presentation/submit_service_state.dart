import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_service_state.freezed.dart';

@freezed
abstract class SubmitServiceState with _$SubmitServiceState {
  const factory SubmitServiceState({
    /// `AsyncData(null)` = idle or submitted successfully.
    @Default(AsyncData(null)) AsyncValue<void> submit,
  }) = _SubmitServiceState;
}
