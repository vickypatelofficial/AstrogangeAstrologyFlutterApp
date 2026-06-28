import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class CustomSafeArea extends StatelessWidget {
  final Widget child;

  const CustomSafeArea({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
      statusBarColor: AppColors.appThemColorColor,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.light,
      ),
      child: Container(
        color: AppColors.appThemColorColor,
        child: SafeArea(
          child: child,
        ),
      ),
    );
  }
}