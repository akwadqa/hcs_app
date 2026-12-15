import 'package:hcs/features/MyOrders/domain/models/appointment/appoitnment_model.dart';
import 'package:hcs/features/MyOrders/domain/models/order_details/order_details_model.dart';
import 'package:hcs/src/enums/service_type.dart';

/// WhatsApp message shared with customers and staff for an order, or for one
/// visit when [Appointment] is given.
///
/// This text is data sent to people outside the app: it is intentionally
/// English-only and must keep its exact wording and line layout.
abstract class OrderShareMessage {
  static const String _orderTitle = 'Order Details';
  static const String _visitTitle = 'Visit Details';
  static const String _bookingNumber = 'Booking Number: ';
  static const String _supervisorName = 'Supervisor Name: ';
  static const String _zone = 'Zone ';
  static const String _mobile = 'Mobile: ';
  static const String _driver = 'Driver: ';
  static const String _date = 'Date: ';
  static const String _serviceType = 'Service Type: ';
  static const String _shiftType = 'Shift Type: ';
  static const String _duration = 'Duration: ';
  static const String _fullDayDuration = '10 Hours';
  static const String _halfDayDuration = '5 Hours';
  static const String _days = 'Days: ';
  static const String _daysSeparator = ', ';
  static const String _cleanersNames = 'Names of Cleaners: ';
  static const String _cleanerName = 'Name of Cleaner: ';
  static const String _cleaningMaterial = 'Cleaning Material: ';
  static const String _yes = 'YES';
  static const String _no = 'NO';
  static const int _withoutCleaningSupplies = 0;
  static const String _note = 'Note: ';
  static const String _orderAmount = 'Order Amount : ';
  static const String _qrBy = ' QR By ';
  static const String _skipCash = 'Skip Cash';
  static const String _cash = 'Cash';
  static const String _lineBreak = '\n';

  static String build({
    required String serviceOrderId,
    OrderDetails? orderDetails,
    Appointment? appointment,
  }) {
    final customer = orderDetails?.customer;
    final zone = customer?.zone;
    final shiftType = orderDetails?.shiftType;
    final days = orderDetails?.days;
    final staff = orderDetails?.staffAppointment;
    final note = orderDetails?.note;
    final isSkipCash =
        orderDetails?.methodOfPayment == PaymentMethod.skipCash.apiValue;

    final String visitLine;
    final String cleanersLine;
    if (appointment != null) {
      visitLine = appointment.serviceType;
      cleanersLine = '$_cleanerName${appointment.employeeName}';
    } else {
      visitLine = days != null ? '$_days${days.join(_daysSeparator)}' : '';
      cleanersLine = staff != null
          ? '$_cleanersNames${staff.length > 1 ? _lineBreak : ''}'
                '${staff.join(_lineBreak)}'
          : '';
    }

    final lines = [
      appointment != null ? _visitTitle : _orderTitle,
      '',
      '$_bookingNumber$serviceOrderId',
      '$_supervisorName${orderDetails?.supervisor?.supervisorName}',
      '${customer?.customerName}',
      zone != null ? '$_zone$zone, ${customer?.location} $_lineBreak' : '',
      '$_mobile${customer?.phoneNumber}',
      customer?.locationUrl ?? '',
      '',
      '$_driver${orderDetails?.driver?.driverName}',
      '$_date${appointment != null ? appointment.date : orderDetails?.date}',
      '$_serviceType${orderDetails?.serviceType}',
      '',
      '$_shiftType$shiftType',
      '$_duration${shiftType == ShiftType.fullDay.apiValue ? _fullDayDuration : _halfDayDuration}',
      visitLine,
      '',
      ' $cleanersLine',
      '',
      '$_cleaningMaterial${orderDetails?.withCleaningSupplies == _withoutCleaningSupplies ? _no : _yes}',
      '',
      (note != null && note != '') ? '$_note$note$_lineBreak' : '',
      '$_orderAmount${orderDetails?.totalNetAmount}$_qrBy'
          '${isSkipCash ? '$_skipCash $_lineBreak${orderDetails?.skipcashLink}' : _cash}',
      '',
    ];
    return lines.join(_lineBreak);
  }
}
