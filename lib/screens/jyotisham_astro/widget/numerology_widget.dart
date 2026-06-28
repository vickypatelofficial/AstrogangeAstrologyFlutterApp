import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_medium.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';

import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';

class NumerologyWidget extends StatelessWidget {
  final String title;
  final String number;
  final String image;
  final String meaning;
  final String description;

  const NumerologyWidget(
      {
        super.key,
        required this.title,
        required this.image,
        required this.number,
        required this.meaning,
        required this.description,
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 2),
          )
        ],
        color: AppColors.white,
        borderRadius: BorderRadius.circular(Dimensions.borderRadiusDefault), // Adjust the radius as needed
        border: Border.all(
          color: AppColors.colorPrimaryVariant,
          width: 1, // Adjust the border width as needed
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          child: Column(
            children: [
              Row(
                children: [
                  Image.asset(image,width: 28),
                  const Gap(Dimensions.gapExtraSmall),
                  Expanded(
                    child: CustomTextMedium(title),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                    child: Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 2),
                            )
                          ],
                          borderRadius: BorderRadius.circular(Dimensions.borderRadiusRounded),
                          border: Border.all(
                            width: 0.2,
                            color: AppColors.appThemColorColor
                          ),
                          color: AppColors.colorPrimaryLight
                      ),
                      child: Center(child: Text(number)),
                    ),
                  )
                ],
              ),
              const Gap(Dimensions.gapDefault),
              Row(
                children: [
                  Expanded(child: CustomTextRegular(meaning,color: AppColors.black)),
                ],
              ),
              const Gap(Dimensions.gapExtraSmall),
              Row(
                children: [
                  Expanded(child: CustomTextRegular(description,color: AppColors.black10)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}