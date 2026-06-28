import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

class HeadingText extends StatelessWidget {
  final String text;

 HeadingText({
    Key? key,
    required this.text,
   
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10,top: 10,bottom: 10),
      child: Row(
        children: [
          Text(
            text,
            style: AppTextStyle.headingStyle,
            textAlign: TextAlign.left,
          ),
        ],
      ),
    );
  }
}

