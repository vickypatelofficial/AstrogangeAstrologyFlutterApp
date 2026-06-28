import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_medium.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';

class AggregateData extends StatelessWidget {
  final String title;
  final String boy ;
  final String boydata;
  final String girl;
  final String girldata;
  final String ortherdata;

  const AggregateData(
      {super.key,
        required this.title,
        required this.boy,
        required this.boydata,
        required this.girl,
        required this.girldata,
        required this.ortherdata}
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 2),
            )
          ],
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color:AppColors.colorPrimaryDark ),
        color: AppColors.white
      ),
      child: Column(
        children: [
          const Gap(Dimensions.gapDefault),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextMedium(title,fontSize: Dimensions.fontSizeLarge,),
            ],
          ),
          const Gap(Dimensions.gapSmall),
          Padding(
            padding: const EdgeInsets.only(left:Dimensions.paddingSizeLarge),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Card(
                  color: AppColors.colorPrimaryLight ,
                  child: Padding(
                    padding: const EdgeInsets.only(top:Dimensions.gapSmall,bottom: Dimensions.gapSmall,left: Dimensions.paddingSizeLarge,right: Dimensions.paddingSizeLarge),
                    child: Row(
                      children: [
                        CustomTextRegular(boy),
                        CustomTextRegular(boydata ),
                      ],
                    ),
                  ),
                ),
                Card(
                  color: AppColors.colorPrimaryLight ,
                  child: Padding(
                    padding: const EdgeInsets.only(top:Dimensions.gapSmall,bottom: Dimensions.gapSmall,left: Dimensions.paddingSizeLarge,right: Dimensions.paddingSizeLarge),
                    child: Row(
                      children: [
                        CustomTextRegular(girl),
                        CustomTextRegular(girldata),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: Center(child: CustomTextRegular(ortherdata,textAlign: TextAlign.center),)
          ),
          const Gap(Dimensions.gapExtraSmall)
        ],
      ),
    );
  }
}