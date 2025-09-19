import 'package:flutter/material.dart';

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<Future<Object?>?> navigateTo(String routeName) async {
    return navigatorKey.currentState?.pushNamed(routeName);
  }

  void navigateToAndRemoveUntil(String routeName) {
    navigatorKey.currentState?.pushNamedAndRemoveUntil(
      routeName,
          (Route<dynamic> route) => false,
    );
  }

  void goBack() {
    return navigatorKey.currentState?.pop();
  }
}