import 'package:flutter/material.dart';

class LightColors {
  static final Color primaryColor = HexColor.fromHex("#092215");
  static final Color lightGreen = HexColor.fromHex("#67E1B5");
  static final Color lightRed = HexColor.fromHex("#FE7244");
  static final Color black = HexColor.fromHex("#010100");
  static final Color darkGrey = HexColor.fromHex("#E4E7EA");
  static final Color grey = HexColor.fromHex("#F8F9FA");
  static final Color lightGrey = HexColor.fromHex("#CBCBCB");
  static final Color lightBlack = HexColor.fromHex("#3E556A");
  static final Color darkGreen = HexColor.fromHex("#092215");
  static final Color darkGreenButton = HexColor.fromHex("#154F30");
  static final Color green = HexColor.fromHex("#154F30");
  static final Color yellow = HexColor.fromHex("#FFE66D");
  static final Color orangeYellow = HexColor.fromHex("#F2C14E");
  static final Color white = HexColor.fromHex("#FFFFFF");
  static final Color lightWhite = HexColor.fromHex("#E8E8E8");
  static final Color buttonGreen = HexColor.fromHex("#00723A");
  static final Color expiredGrey = HexColor.fromHex("#B1B1B1");
  static final Color darkYellow = HexColor.fromHex("#DCAC3C");
  static final Color lightGrey2 = HexColor.fromHex("#F4F4F4");
  static final Color lightGreen2 = HexColor.fromHex("#F1FFF8");
}

class DarkColors {
  static final Color white = HexColor.fromHex("#FFFFFF");
  static final Color grey = HexColor.fromHex("#949494");
  static final Color black = HexColor.fromHex("#010100");
  static final Color greyishBlue = HexColor.fromHex("#B3C1CE");
  static final Color red = HexColor.fromHex("CF3938");
  static final Color green = HexColor.fromHex("22A979");
  static final Color darkGreen = HexColor.fromHex("#101C14");
  static final Color greenGrey = HexColor.fromHex("#2E382E");
  static final Color yellow = HexColor.fromHex("#FFE66D");
  static final Color buttonLayout = HexColor.fromHex("#1b3125");
  static final Color lightGreenGradient = HexColor.fromHex("#1D392B");
  static final Color mediumGreenGradient = HexColor.fromHex("#193024");
  static final Color darkGreenGradient = HexColor.fromHex("#1E1E1E");
  static final Color menuLightGreenGradient = HexColor.fromHex("#07441B");
  static final Color menuDarkGreenGradient = HexColor.fromHex("#04270F");
}

extension HexColor on Color {
  static Color fromHex(String hexColorString) {
    hexColorString = hexColorString.replaceAll('#', '');
    if (hexColorString.length == 6) {
      hexColorString = 'FF$hexColorString';
    }
    return Color(int.parse(hexColorString, radix: 16));
  }
}
