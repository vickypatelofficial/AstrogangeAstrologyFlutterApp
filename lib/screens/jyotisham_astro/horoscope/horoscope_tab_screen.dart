import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../../../../utils/images.dart';
import '../widget/custom_app_bar.dart';
import '../widget/text/custom_text_medium.dart';
import 'horoscope_daily_screen.dart';
import 'horoscope_monthly_screen.dart';
import 'horoscope_weekly_screen.dart';

class HoroscopeTabScreen extends StatelessWidget {
  const HoroscopeTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
      child: Scaffold(
      appBar: CustomAppBar(title: AppLocalizations.of(context).translate('horoscope')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall,horizontal: Dimensions.paddingSizeExtraSmall),
          child: Column(
            children: [
              // const Gap(Dimensions.paddingSizeSmall),
              GestureDetector(
                onTap: (){
                  Get.to(const HoroscopeDailyScreen());
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(Dimensions.borderRadiusSmall),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 1,
                          // offset: const Offset(0,2),
                        ),
                      ]
                  ),
    
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeMediumSmall,horizontal: Dimensions.paddingSizeSmall),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(Dimensions.borderRadiusRounded),
                            color: AppColors.colorPrimaryLight,
                          ),
                          child: Image.asset(Images.dailyHoroscope,width:30,height: 30,),
                        ),
                        const Gap(10),
                        Expanded(
                          child: CustomTextMedium(AppLocalizations.of(context).translate('dailyHoroscope'),fontSize: Dimensions.fontSizeLarge,color: AppColors.black),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 2),
                          child: Image.asset(Images.arrowNext,height: 22,color: AppColors.colorPrimaryDark),
                        )
    
                      ],
                    ),
                  ),
                ),
              ),
              const Gap(Dimensions.gapDefault),
              GestureDetector(
                onTap: (){
                  Get.to(const HoroscopeWeeklyScreen());
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(Dimensions.borderRadiusSmall),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 2,
                          // offset: const Offset(0,2),
                        ),
                      ]
                  ),
    
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeMediumSmall,horizontal: Dimensions.paddingSizeSmall),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(Dimensions.borderRadiusRounded),
                            color: AppColors.colorPrimaryLight,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                            child: Image.asset(Images.weeklyHoroscope,width:30,height: 30,),
                          ),
                        ),
                        const Gap(10),
                        Expanded(
                          child: CustomTextMedium(AppLocalizations.of(context).translate('weeklyHoroscope'),fontSize: Dimensions.fontSizeLarge,color: AppColors.black),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 2),
                          child: Image.asset(Images.arrowNext,height: 22,color: AppColors.colorPrimaryDark),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const Gap(Dimensions.gapDefault),
              GestureDetector(
                onTap: (){
                  Get.to(const HoroscopeYearlyScreen());
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(Dimensions.borderRadiusSmall),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 2,
                          // offset: const Offset(0,2),
                        ),
                      ]
                  ),
    
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeMediumSmall,horizontal: Dimensions.paddingSizeSmall),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(Dimensions.borderRadiusRounded),
                            color: AppColors.colorPrimaryLight,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                            child: Image.asset(Images.yearlyHoroscope,width:30,height:30,),
                          ),
                        ),
                        const Gap(10),
                        Expanded(
                          child: CustomTextMedium(AppLocalizations.of(context).translate('monthlyHoroscope'),fontSize: Dimensions.fontSizeLarge,color: AppColors.black),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 2),
                          child: Image.asset(Images.arrowNext,height: 22,color: AppColors.colorPrimaryDark),
                        )
    
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
        );
  }
}
