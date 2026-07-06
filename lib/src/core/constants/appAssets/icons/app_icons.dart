import 'package:flutter/material.dart';

class AppIcons {
  AppIcons._();

  static const String arrowLeftDark = 'assets/icons/arrow-left-dark.svg';
  static const String arrowLeftLight = 'assets/icons/arrow-left-light.svg';
  static const String homeInactive = 'assets/icons/home-inactive-light+dark.svg';
  static const String homeActiveLight = 'assets/icons/home-active-light.svg';
  static const String homeActiveDark = 'assets/icons/home-active-dark.svg';
  static const String search = 'assets/icons/search.svg';
  static const String profile = 'assets/icons/profile.svg';

  static String homeActive(Brightness brightness) {
    return brightness == Brightness.dark ? homeActiveDark : homeActiveLight;
  }

  static String arrowLeft(Brightness brightness) {
    return brightness == Brightness.dark ? arrowLeftDark : arrowLeftLight;
  }
}

extension AppIconsContext on BuildContext {
  String get homeActiveIcon => AppIcons.homeActive(Theme.of(this).brightness);

  String get arrowLeftIcon => AppIcons.arrowLeft(Theme.of(this).brightness);
}
