import 'package:flutter/material.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? btnColor;
  final bool? isLoading;

  const CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,  this.btnColor, this. isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: ElevatedButton(
        onPressed: onPressed,
        child:
        isLoading??false? CircularProgressIndicator(color: AppColors.white,):
         Text(
          text,
          style: TextStyle(color: Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          textStyle: AppTextStyle.buttonTextStyle.copyWith(color: Colors.white),
          backgroundColor:btnColor?? Theme.of(context).primaryColor, // Use appThemColor as primary color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero, // Border radius of 0
          ),
        ),
      ),
    );
  }
}
