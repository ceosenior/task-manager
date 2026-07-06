import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_app/src/core/constants/appAssets/icons/app_icons.dart';

void main() {
  test('AppIcons paths are defined', () {
    expect(AppIcons.search, 'assets/icons/search.svg');
    expect(AppIcons.profile, 'assets/icons/profile.svg');
    expect(AppIcons.homeInactive, contains('home-inactive'));
  });

  test('AppIcons theme helpers return correct asset', () {
    expect(
      AppIcons.homeActive(Brightness.light),
      AppIcons.homeActiveLight,
    );
    expect(
      AppIcons.homeActive(Brightness.dark),
      AppIcons.homeActiveDark,
    );
    expect(
      AppIcons.arrowLeft(Brightness.light),
      AppIcons.arrowLeftLight,
    );
    expect(
      AppIcons.arrowLeft(Brightness.dark),
      AppIcons.arrowLeftDark,
    );
  });
}
