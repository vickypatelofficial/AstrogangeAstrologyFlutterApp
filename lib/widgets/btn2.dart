import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/screens/detail/view_detail_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

class IconButtonWithText2 extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onPressed;
  final Color? iconColor;
  final Color? textColor;
  final Color backgroundColor;
  final double borderRadius;

  IconButtonWithText2({
    Key? key,
    required this.icon,
    required this.text,
    required this.onPressed,
    this.iconColor,
    this.textColor,
    this.backgroundColor = Colors.white,
    this.borderRadius = 8.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      
      elevation: 4,
      color: Colors.white,
      child: ElevatedButton(
       onPressed:onPressed,
        style: ButtonStyle(
          elevation:  MaterialStateProperty.all<double>(0),
          backgroundColor: MaterialStateProperty.all<Color>(backgroundColor),
          shape: MaterialStateProperty.all<OutlinedBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(2),
              child: Icon(
                icon,
                size: 15,
                color: AppColors.appThemColorColor,
              ),
              decoration: BoxDecoration(
                  border:
                      Border.all(color: AppColors.appThemColorColor, width: 2),
                  shape: BoxShape.circle),
            ),
            SizedBox(height: 10), // Adjust the space between icon and text
            Text(text,
                style: AppTextStyle.buttonTextStyle.copyWith(
                  color: AppColors.appThemColorColor,
                )),
          ],
        ),
      ),
    );
  }
}
