import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_medium.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';

import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';

class HoroscopYearlyBoxWidget extends StatelessWidget {
  final String title;
  final String data;
  final String prashent;
  final String image;

  const HoroscopYearlyBoxWidget(
      {
        super.key,
        required this.title,
        required this.data,
        required this.image,
        required this.prashent,
      });

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeExtraSmall, right: Dimensions.paddingSizeExtraSmall),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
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
                    Image.asset(image,width: Dimensions.iconSizeDefault,),
                    const Gap(Dimensions.gapSmall),
                    Expanded(
                      child: CustomTextMedium(title,
                          color: AppColors.black
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right:Dimensions.paddingSizeOverSmall,left: Dimensions.paddingSizeExtraOverSmall),
                      child: Column(
                        children: [
                          CustomTextRegular(prashent)
                        ],
                      ),
                    ),

                  ],
                ),
                const Gap(10),
                Row(
                  children: [
                    Expanded(child: CustomTextRegular(data,
                      color: AppColors.black1,
                    ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}