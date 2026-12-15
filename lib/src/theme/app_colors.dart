import 'package:flutter/material.dart';

abstract class AppColors {
  static const List<Color> splashGradientColors = [
    Color(0xFFF4F9FF),
    Color(0xFFE3F0FF),
  ];
  static const List<double> splashGradientStops = [0.234, 0.5324];
  static LinearGradient get splashGradient => const LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    stops: splashGradientStops,
    transform: GradientRotation(138.65 * 3.14159265359 / 180),
    colors: splashGradientColors,
  );

  static const List<Color> serviceCardGradientColors = [
    Color(0x251E71A3),
    Color(0xFF034C78),
  ];
  static const List<double> serviceCardGradientStops = [0.0, 0.9856];

  static LinearGradient get serviceCardGradient => const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: serviceCardGradientStops,
    colors: serviceCardGradientColors,
  );

  static const Color scaffoldColor = Color(0xFFE9EFFE);
  static const Color dialogColor = Color(0xFFF0F4FE);
  static const Color tabBarColor = Color(0xFFE8F6FF);

  static const Color primary = Color(0xFF1E71A3); //#1E71A3
  static const Color greyText = Color(0xFF7C7F88); //#7C7F88
  static const Color blackText = Color(0xFF363A46); // #363A46
  static const Color blueTitle = Color(0xFF1E7BE2); //#1E7BE2
  static const Color blueText = Color(0xFF1E71A3); //#1E71A3
  static const Color greenText = Color(0xFF0BA366); //#0BA366

  static const Color red = Color(0xFFF0453F);
  static const Color unSelectedText = Color(0xFF878787); //#878787
  static const Color unSelectedGrey = Color(0xFFDCE6EC); //##DCE6EC
  static const Color selectedBlue = Color(0xFF003A5D); //#003A5D
  static const Color tabsBackground = Color(0xFFCDCDCD);
  static const Color disabledButtonBackground = Color(0xB871A3B2);
  static const Color backArrow = Color(0xB8034C78);
  static const Color dividerGrey = Color(0xffC2C2C2);

  //////////////////////////////////*
  static const Color primaryLight = Color(0x6E6A43BC);
  static const Color warningPayText = Color(0xFF808285);
  static const Color cardGrey = Color(0xFFDEDEDE);

  static const Color profileName = Color(0xFFD1D3D4);

  static Color hexToColor(String? hex) {
    if (hex == null) return primary;
    return Color(int.parse(hex.replaceAll("#", "0xff")));
  }

  static const MaterialColor primarySwatch = MaterialColor(
    0xFF1E71A3,
    <int, Color>{
      50: Color(0xFFE3F2F9),
      100: Color(0xFFB3DCF0),
      200: Color(0xFF81C6E6),
      300: Color(0xFF4EAFDC),
      400: Color(0xFF289DD4),
      500: Color(0xFF1E71A3), // Base color
      600: Color(0xFF1A6594),
      700: Color(0xFF165683),
      800: Color(0xFF124873),
      900: Color(0xFF0A2F56),
    },
  );

  static const Color white = Color(0xFFFFFFFF);
  static const Color gray = Color(0xFFAAAAAA);
  static const Color rose = Color(0xFFF8D5CC);
  static const Color darkRed = Color(0xFFBC0000);
  static const Color black900 = Color(0xFF484848);
  static const Color lightGray = Color(0xFFE5E5E5);
  static const Color grey600 = Color(0xFF757575);
  static const Color green = Color(0xFF69A94B);
  static const Color mediumGray = Color(0xFFD7D7D7);
  static const Color grayBorder = Color(0xFFCCCCCC);
  static const Color darkGray = Color(0xFF727272);
  static const Color lightGray01 = Color(0xFFF1F1F1);
  static const Color lightGray02 = Color(0xFFD9D9D9); // A7A9A
  static const Color gray02 = Color(0xFF888888);
  static const Color black800 = Color(0xFF444444);
  static const Color stoneGray = Color(0xFF949494);
  static const Color offWhite = Color(0xFFF6F6F6);
  static const Color lightPeach = Color(0xFFFFF5F1);
  static const Color dimGray = Color(0xFF555555);
  static const Color grayishCharcoal = Color(0xFF595959);

  // Material palette values used by widgets
  static const Color black = Color(0xFF000000);
  static const Color black87 = Color(0xDD000000);
  static const Color black38 = Color(0x61000000);
  static const Color black12 = Color(0x1F000000);
  static const Color materialGrey = Color(0xFF9E9E9E);
  static const Color materialRed = Color(0xFFF44336);
  static const Color materialGreen = Color(0xFF4CAF50);
  static const Color transparent = Color(0x00000000);

  // Order cards & details
  static const Color cardTitleGrey = Color(0xFF767676);
  static const Color cardValueDark = Color(0xFF27272A);
  static const Color cardTotalGreen = Color(0xFF218B15);
  static const Color cardBorderGrey = Color(0xFFD8D8D8);
  static const Color cardDividerGrey = Color(0xFFE5E7EB);
  static const Color lightBlueBackground = Color(0xFFEEF6FF);
  static const Color lightPinkBackground = Color(0xFFFFEFF3);
  static const Color paleBlueBackground = Color(0xFFE4F0FF);
  static const Color lavenderBackground = Color(0xFFE5DEFF);
  static const Color deepPurple = Color(0xFF512DA8);

  // Order status colors
  static const Color statusGreen = Color(0xFF2E7D32);
  static const Color statusOrange = Color(0xFFE65100);
  static const Color statusRed = Color(0xFFC62828);
  static const Color statusGrey = Color(0xFF424242);
  static const Color statusBlue = Color(0xFF1565C0);

  // Order summary page
  static const Color summaryBackground = Color(0xFFF3F5F9);
  static const Color summaryCardBackground = Color(0xFFE8EEF9);
  static const Color summaryAccentBlue = Color(0xFF4A6FA5);

  // Toasts
  static const Color toastDark = Color(0xFF222222);
  static const Color toastRed = Color(0xFFF91717);
  static const Color deepCleanGrey100 = Color(0xFFF5F5F5);
  static const Color deepCleanGrey200 = Color(0xFFEEEEEE);
  static const Color deepCleanGrey700 = Color(0xFF616161);
  static const Color deepCleanRed400 = Color(0xFFEF5350);
  static const Color ordersRed50 = Color(0xFFFFEBEE);
}
