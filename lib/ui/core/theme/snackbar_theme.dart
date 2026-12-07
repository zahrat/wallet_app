import 'package:flutter/material.dart';
import 'package:wallet_app/ui/core/theme/text_theme.dart';

final lightSnackbarTheme = SnackBarThemeData(
  backgroundColor: Color.fromARGB(255, 221, 221, 221),
  contentTextStyle: lightTextTheme.titleMedium!.copyWith(color: Colors.black),
  actionTextColor: Colors.white,
  actionBackgroundColor: Colors.red,
);

final darkSnackbarTheme = SnackBarThemeData(
  backgroundColor: Color.fromARGB(255, 221, 221, 221),
  contentTextStyle: lightTextTheme.titleMedium!.copyWith(color: Colors.black),
  actionTextColor: Colors.white,
  actionBackgroundColor: Colors.red,
);
