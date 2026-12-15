/// Translation keys shared across features (see `assets/translations`).
/// Keys used by a single feature live in that feature's
/// `presentation/utils/*_strings.dart`.
abstract class AppStrings {
  // App
  static const String appName = 'appName';
  static const String pressToRefreash = 'PressToRefreash';
  static const String emptyData = 'emptyData';
  static const String next = 'next';
  static const String submit = 'submit';
  static const String checkAvailability = 'checkAvailability';
  static const String save = 'save';
  static const String ok = 'ok';
  static const String cancel = 'cancel';
  static const String yes = 'yes';
  static const String no = 'no';
  static const String confirm = 'confirm';
  static const String notice = 'notice';
  static const String saved = 'saved';
  static const String error = 'error';
  static const String success = 'success';
  static const String later = 'later';
  static const String update = 'update';
  static const String couldNotOpenLink = 'could_not_open_link';
  static const String unknownError = 'Unkown error occured';
  static const String filter = 'filter';
  static const String search = 'search';
  static const String qr = 'qr';
  static const String supervisor = 'supervisor';
  static const String today = 'today';
  static const String tomorrow = 'tomorrow';

  /// "{} Service" — use with `tr(args: [serviceName])`.
  static const String serviceTitle = 'serviceTitle';

  // Version update
  static const String updateTitleRequired = 'update_title_required';
  static const String updateTitleOptional = 'update_title_optional';
  static const String updateMessageRequired = 'update_message_required';
  static const String updateMessageOptional = 'update_message_optional';

  // Validation
  static const String pleaseEnterCustomerName = 'pleaseEnterCustomerName';
  static const String pleaseEnterQatarId = 'pleaseEnterQatarId';
  static const String invalidQatarId = 'invalidQatarId';
  static const String pleaseEnterPhoneNumber = 'pleaseEnterPhoneNumber';
  static const String invalidPhoneNumber = 'invalidPhoneNumber';
  static const String pleaseEnterUserName = 'pleaseEnterUserName';
  static const String enterValidUserName = 'enterValidUserName';
  static const String pleaseEnterPassword = 'pleaseEnterPassword';
  static const String passwordLengthError = 'passwordLengthError';
  static const String passwordMismatch = 'passwordMismatch';
  static const String fieldRequired = 'fieldRequired';
  static const String enterEmail = 'enterEmail';
  static const String enterValidEmail = 'enterValidEmail';

  // Login
  static const String username = 'username';
  static const String password = 'password';
  static const String login = 'login';
  static const String forgotPassword = 'forgotPassword';
  static const String loggedInSuccesfully = 'loggedInSuccesfully';

  // Home
  static const String home = 'home';
  static const String chooseServices = 'chooseServices';
  static const String customers = 'customers';
  static const String serviceType = 'serviceType';
  static const String shiftType = 'shiftType';
  static const String date = 'date';
  static const String serviceCategory = 'serviceCategory';
  static const String employees = 'employees';
  static const String packages = 'packages';
  static const String driverName = 'driverName';
  static const String discountType = 'discountType';
  static const String discountPercentage = 'discountPercentage';
  static const String areCleaningSuppliesAvaliable =
      'areCleaningSuppliesAvaliable';
  static const String chooseDays = 'chooseDays';
  static const String firstVisitDate = 'firstVisitDate';
  static const String toDate = 'toDate';
  static const String paymentMethod = 'paymentMethod';
  static const String note = 'note';
  static const String totalCost = 'total_cost';
  static const String total = 'total';

  // My Orders
  static const String myOrders = 'myOrders';
  static const String orderDetails = 'orderDetails';
  static const String cancelOrder = 'cancelOrder';
  static const String totalAmount = 'totalAmount';
  static const String totalPaidAmount = 'totalPaidAmount';
  static const String outstandingAmount = 'outstandingAmount';

  // Settings
  static const String settings = 'settings';
  static const String accountInformation = 'accountInformation';
  static const String billing = 'billing';
  static const String termsAndConditions = 'termsAndConditions';
  static const String language = 'language';
  static const String logOut = 'logOut';
  static const String settingsDesc = 'settingsDesc';
  static const String reports = 'reports';

  // Language (shown in its own language, not translated)
  static const String english = 'English';
  static const String arabic = 'العربية';
}
