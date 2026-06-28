import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

class CustomButton3 extends StatelessWidget {
  final String text;
    final String text2;
  final VoidCallback onPressed;
  final Color? btnColor;

  const CustomButton3({
    Key? key,
    required this.text,
    required this.onPressed,  this.btnColor, required this.text2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(color: Colors.white),
            ),
             Text(
              text2,
              style: TextStyle(color: Colors.white,fontSize: 11),
            ),
          ],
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