import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter/widgets.dart';
import 'package:sjdvs/screens/detail/view_detail_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/widgets/shadow_container.dart';

class AstrologyCard2 extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback? onPressed;

  const AstrologyCard2({
    Key? key,
    required this.imagePath,
    required this.title,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: ShadowContainer(
          child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(
              imagePath,
              width: 40,
              height: 50,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child: Text(
              title,
              style: AppTextStyle.cardtitleStyle,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      )),
    );
  }
}

class AstrologyCard4 extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback? onPressed;

  const AstrologyCard4({
    Key? key,
    required this.imagePath,
    required this.title,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: ShadowContainer(
          child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                imagePath,
                width: 50,
                height: 50,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              child: Text(
                title,
                style: AppTextStyle.cardtitleStyle2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      )),
    );
  }
}

class AstrologyCard5 extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback? onPressed;

  const AstrologyCard5({
    Key? key,
    required this.imagePath,
    required this.title,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: ShadowContainer(
          child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(
              imagePath,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child: Text(
              title,
              style: AppTextStyle.buttonTextStyle.copyWith(color: Colors.black, fontWeight: FontWeight.w500,),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      )),
    );
  }
}