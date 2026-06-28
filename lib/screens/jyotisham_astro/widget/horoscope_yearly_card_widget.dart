import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_medium.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';

import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';

class HoroscopeYearlyCardWidget extends StatelessWidget {
  final String title;
  final String data;
  final String image;
  final String score;

  const HoroscopeYearlyCardWidget(
      {
        super.key, required this.title,
        required this.data,
        required this.image,
        required this.score,
      });

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(1),
      child: Card(
        child: Column(
          children: [
            Container(
              decoration:  BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 1,
                    offset: const Offset(0, 1),
                  )
                ],
                color: AppColors.appThemColorColor,
                borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(Dimensions.borderRadiusDefault),
                    topLeft: Radius.circular(Dimensions.borderRadiusDefault)),
              ),
              child: Padding(
                  padding: const EdgeInsets.only(top:Dimensions.paddingSizeExtraSmall,bottom: Dimensions.paddingSizeExtraSmall,right:Dimensions.paddingSizeSmall ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Gap(Dimensions.gapDefault),
                      Image.asset(image,width: Dimensions.iconSizeMedium,color: AppColors.toolbarText),
                      const Gap(Dimensions.gapDefault),
                      Expanded(
                        child: CustomTextMedium(
                          title,
                          fontSize: Dimensions.fontSizeLarge,
                          color: AppColors.toolbarText,
                        ),
                      ),
                      CustomTextMedium(
                        score,
                        fontSize: Dimensions.fontSizeLarge,
                        color: AppColors.toolbarText,
                      ),
                    ],
                  )
              ),
            ),
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeMediumSmall),
                  child: CustomTextRegular(data
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}