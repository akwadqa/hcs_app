import 'shift_type_enum.dart';

class OrderFilter {
  final OrderStatus? status;
  final ShiftTypeEnum? shiftType;

  OrderFilter({this.status, this.shiftType});
}

/// Order statuses. [label] equals the backend status text (it is compared with
/// `OrderDetails.status`); [labelKey] is the translation key for display.
enum OrderStatus {
  all(label: 'All Orders', apiValue: 'all', labelKey: 'statusAll'),
  completed(
    label: 'Completed',
    apiValue: 'Completed',
    labelKey: 'statusCompleted',
  ),
  pendingOutstanding(
    label: 'Pending for Outstanding Balance',
    apiValue: 'Pending for Outstanding Balance',
    labelKey: 'statusPendingOutstanding',
  ),
  cancelled(
    label: 'Cancelled',
    apiValue: 'Cancelled',
    labelKey: 'statusCancelled',
  ),
  closed(label: 'Closed', apiValue: 'Closed', labelKey: 'statusClosed');

  const OrderStatus({
    required this.label,
    required this.apiValue,
    required this.labelKey,
  });

  final String label;
  final String apiValue;
  final String labelKey;

  static const String _pendingOutstandingShort = 'POB';

  /// Short label for UI.
  String get shortLabel =>
      this == OrderStatus.pendingOutstanding ? _pendingOutstandingShort : label;
}

extension StatusHandler on String {
  /// Shortens the long backend status "Pending for Outstanding Balance".
  String get status => this == OrderStatus.pendingOutstanding.label
      ? OrderStatus.pendingOutstanding.shortLabel
      : this;
}
