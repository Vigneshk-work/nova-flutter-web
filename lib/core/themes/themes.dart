import 'package:flutter/material.dart';
import 'package:novo_website/core/themes/app_font_size.dart';

class AppThemes {
  // Define the primary color
  static const Color primaryColor = Color.fromRGBO(1, 24, 100, 1);
  static const Color secondaryColor = Color.fromRGBO(230, 85, 63, 1);

  // Light theme
  static final ThemeData lightTheme = ThemeData(
    primaryColor: primaryColor,
    secondaryHeaderColor: secondaryColor,
    scaffoldBackgroundColor: const Color.fromRGBO(254, 255, 254, 1),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromRGBO(254, 255, 254, 1),
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(color: Colors.black, fontSize: 20),
      foregroundColor: Colors.white,
    ),
    textTheme: const TextTheme(
      bodySmall: TextStyle(
        color: Colors.black,
        fontFamily: 'Apis',
      ),
      bodyLarge: TextStyle(
        color: Colors.black54,
        fontFamily: 'Apis',
      ),
      bodyMedium: TextStyle(
        color: primaryColor,
        fontSize: 24,
        fontFamily: 'Apis',
        fontWeight: FontWeight.bold,
      ),
    ),
    buttonTheme: const ButtonThemeData(
      buttonColor: primaryColor,
      textTheme: ButtonTextTheme.primary,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
    ),
    checkboxTheme: CheckboxThemeData(
      checkColor: const WidgetStatePropertyAll(Colors.white),
      fillColor: const WidgetStatePropertyAll(primaryColor),
      overlayColor: const WidgetStatePropertyAll(Colors.black),
      side: WidgetStateBorderSide.resolveWith(
        (states) {
          if (states.contains(WidgetState.disabled)) {
            return const BorderSide(color: Colors.grey);
          }
          return const BorderSide(color: primaryColor);
        },
      ),
    ),
    switchTheme: SwitchThemeData(
      trackOutlineColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return Colors.grey;
        }
        return const Color.fromRGBO(230, 85, 63, 1);
      }),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return Colors.grey;
        }
        return const Color.fromRGBO(230, 85, 63, 1);
      }),
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return Colors.grey;
        }
        return const Color.fromRGBO(230, 85, 63, 1);
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return Colors.grey;
        }
        return Colors.transparent;
      }),
      trackOutlineWidth: const WidgetStatePropertyAll(1),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
      selectedItemColor: primaryColor,
      showUnselectedLabels: true,
      showSelectedLabels: true,
      selectedLabelStyle: const TextStyle(fontSize: AppFontSize.s14),
      unselectedLabelStyle: const TextStyle(fontSize: AppFontSize.s12),
      unselectedItemColor: Colors.grey.shade800,
      type: BottomNavigationBarType.fixed,
    ),
  );

  // Dark theme
  static final ThemeData darkTheme = ThemeData(
    primaryColor: primaryColor,
    secondaryHeaderColor: secondaryColor,
    scaffoldBackgroundColor: primaryColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(color: Colors.black, fontSize: 20),
    ),
    textTheme: const TextTheme(
      bodySmall: TextStyle(
        color: Colors.white,
        fontFamily: 'Apis',
      ),
      bodyLarge: TextStyle(
        color: Colors.white54,
        fontFamily: 'Apis',
      ),
      bodyMedium: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontFamily: 'Apis',
        fontWeight: FontWeight.bold,
      ),
    ),
    buttonTheme: const ButtonThemeData(
      buttonColor: primaryColor,
      textTheme: ButtonTextTheme.primary,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
    ),
  );
}
