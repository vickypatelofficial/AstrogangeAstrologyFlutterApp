import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/app_colors.dart';

class FloatingButtonWithText extends StatelessWidget {
  final IconData icon;
  final String text;
  final Function onPressed;

  const FloatingButtonWithText({
    required this.icon,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      elevation: 2,
      shape: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.appThemColorColor),
        borderRadius: BorderRadius.circular(10)
      ),
      backgroundColor: AppColors.appThemColorColor,
      
      foregroundColor: AppColors.white,
      onPressed: onPressed as void Function()?,
      icon: Icon(icon),
      label: Text(text,style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
    );
  }
}

