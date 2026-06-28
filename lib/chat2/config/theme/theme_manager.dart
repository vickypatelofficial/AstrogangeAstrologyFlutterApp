
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter/services.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/utils/app_colors.dart';

ThemeData theme = ThemeData.light().copyWith(
  useMaterial3: false,
  primaryColor: Constants.primaryColor,
  primaryColorDark: Colors.white,
  splashColor: Colors.transparent,
  highlightColor: Colors.transparent,
  scaffoldBackgroundColor: Colors.white,
  cardTheme: CardTheme(
    color: Colors.white,
    shape: RoundedRectangleBorder(
      side: const BorderSide(color: Constants.bg, width: 0.2),
      borderRadius: BorderRadius.circular(6),
    ),
    elevation: 3,
  ),
  appBarTheme: AppBarTheme(
      systemOverlayStyle:  SystemUiOverlayStyle(
        statusBarColor: AppColors.appThemColorColor,
        statusBarIconBrightness: Brightness.dark, // For Android (dark icons)
        statusBarBrightness: Brightness.light, // For iOS (dark icons)
      ),
      backgroundColor: Colors.white,
      foregroundColor: const Color.fromRGBO(0, 0, 0, 1),
      titleTextStyle: CustomStyles.fixAppBarTextStyle
          .copyWith(color: Colors.black, fontWeight: FontWeight.bold),
      elevation: 0,
      centerTitle: true,
      titleSpacing: 5),
  checkboxTheme: CheckboxThemeData(fillColor:
      MaterialStateProperty.resolveWith<Color>((Set<MaterialState> states) {
    if (states.contains(MaterialState.selected)) {
      return Constants.primaryColor;
    }
    return Colors.white;
  })),
  radioTheme: RadioThemeData(fillColor:
      MaterialStateProperty.resolveWith<Color>((Set<MaterialState> states) {
    if (states.contains(MaterialState.selected)) {
      return Constants.primaryColor;
    }
    return Colors.grey;
  })),
  colorScheme: const ColorScheme.light()
      .copyWith(
        brightness: Brightness.light,
        secondary: Constants.secondaryColor,
        primary: Constants.primaryColor,
      )
      .copyWith(background: Colors.white),
);
