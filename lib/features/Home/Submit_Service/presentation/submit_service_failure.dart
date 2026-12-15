import 'package:hcs/features/Home/Submit_Service/presentation/utils/submit_service_strings.dart';

/// Submit errors detected by the app; [messageKey] is a translation key.
enum SubmitServiceFailure implements Exception {
  /// The server answered with a `status_code` other than 200.
  serverError(SubmitServiceStrings.serverError),

  /// No customer is selected.
  missingCustomer(SubmitServiceStrings.missingCustomer),

  /// No driver is selected.
  missingDriver(SubmitServiceStrings.missingDriver),

  /// The overtime hours are empty or out of range.
  invalidOvertimeHours(SubmitServiceStrings.invalidOvertimeHours);

  const SubmitServiceFailure(this.messageKey);

  final String messageKey;
}
