import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_medium.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';

class CurrentMahadasha extends StatelessWidget {
  final String name;
  final String start;
  final String end;

  const CurrentMahadasha(
      {
        super.key,
        required this.name,
        required this.start,
        required this.end
        ,
      });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          // Set the width as needed
          // Set the height as needed
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: const Offset(0, 2),
                )
              ],
              border: Border.all(
                color: AppColors.appThemColorColor,
                width: 1.0,
              ),
              color: AppColors.colorPrimaryLight, // Background color
              borderRadius: const BorderRadius.all(
                Radius.circular(Dimensions.borderRadiusDefault), // Adjust the radius as needed
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
              child: Row(
                children: [
                  CustomTextMedium(name),
                  const Gap(Dimensions.gapExtraOverLarge),
                  Expanded(
                    child: Column(
                      children: [
                        CustomTextRegular(start),
                        CustomTextRegular(end),
                      ],
                    ),
                  )
                ],
              ),
            )
        ),
        const Gap(10)
      ],
    );
  }
}