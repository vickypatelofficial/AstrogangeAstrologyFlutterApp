import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';

import 'package:sjdvs/chat2/config/utils/text_styles.dart';

class GradientButton extends StatelessWidget {
  final Widget child;
  final Function() onPressed;
  final List<Color>? colors;
  const GradientButton(
      {Key? key, required this.child, required this.onPressed, this.colors})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors ?? [Constants.secondaryColor, Constants.primaryColor],
        ),
      ),
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(),
            textStyle: CustomStyles.buttonTextStyle),
        onPressed: onPressed,
        child: child,
      ),
    );
  }
}
