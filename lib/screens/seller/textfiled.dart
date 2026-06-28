import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String labelText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool obscureText;
   final bool isReadOnly;
  final bool isPasswordField;

  CustomTextFormField({
    required this.controller,
    required this.focusNode,
    required this.labelText,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.obscureText = false,
     this.isReadOnly = false,
    this.isPasswordField = false,
  });

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context);

    return TextFormField(
      readOnly: isReadOnly,
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      obscureText: isPasswordField ? !obscureText : obscureText,
      decoration: InputDecoration(
        labelText: localization.translate(labelText),
        fillColor: Colors.white,
        isDense: true,
        filled: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        labelStyle: AppTextStyle.subtitleStyle,
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(width: 2, color: AppColors.appThemColorColor),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: BorderSide(width: 2, color: AppColors.appThemColorColor),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(width: 2, color: AppColors.appThemColorColor),
        ),
        focusedErrorBorder: UnderlineInputBorder(
          borderSide: BorderSide(width: 2, color: AppColors.appThemColorColor),
        ),
      ),
      validator: validator,
    );
  }
}