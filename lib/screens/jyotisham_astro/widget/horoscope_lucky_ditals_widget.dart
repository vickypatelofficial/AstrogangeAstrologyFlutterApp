import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../../../../utils/images.dart';

class HoroscopeLuckyDetailsWidget extends StatelessWidget {
  final String date;
  final String luckyColorCode;
  final String number;
  final String image;
  final String nakshatra;
  final String colorName;

  const HoroscopeLuckyDetailsWidget(
      {super.key,
      required this.date,
      required this.luckyColorCode,
      required this.number,
      required this.image,
      required this.nakshatra,
      required this.colorName});

  @override
  Widget build(BuildContext context) {
    Color parseColor(String colorString) {
      if (colorString.startsWith('#')) {
        colorString = colorString.substring(1);
      }
      return Color(int.parse(colorString, radix: 16));
    }

    return Center(
      child: Container(
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 1,
                offset: const Offset(1, 2),
              )
            ],
            image: const DecorationImage(
              image: AssetImage(Images.horoscopeBgCard),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(Dimensions.paddingSizeSmall)),
        child: Padding(
          padding: const EdgeInsets.only(
              top: Dimensions.paddingSizeSmall,
              left: Dimensions.paddingSizeSmall),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.center,
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextRegular(date,
                  color: AppColors.white),
              const Gap(Dimensions.gapExtraSmall),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeExtraSmall),
                child: Row(
                  children: [
                    Expanded(
                        child: CustomTextRegular(AppLocalizations.of(context).translate('horoscopeIsReady'),
                            color: AppColors.white,
                            textAlign: TextAlign.start)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                child: Row(children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextRegular(AppLocalizations.of(context).translate('luckyColor'),
                          color: AppColors.white),
                      Row(
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  Dimensions.borderRadiusRounded),
                              color: Color(int.parse(
                                  luckyColorCode.replaceAll('#', '0xFF'))),
                            ),
                          ),
                          const Gap(5),
                          CustomTextRegular("($colorName)",
                              color: AppColors.white,
                              fontSize: Dimensions.fontSizeExtraSmall)
                        ],
                      ),
                      const Gap(5),
                      CustomTextRegular(AppLocalizations.of(context).translate('luckyNumber'),
                          color: AppColors.white),
                      CustomTextRegular(number,
                          color: AppColors.white,
                          fontSize: Dimensions.fontSizeExtraSmall),
                      const Gap(5),
                      CustomTextRegular(
                        AppLocalizations.of(context).translate('zodiac'),
                        color: AppColors.white,
                      ),
                      CustomTextRegular(nakshatra,
                          color: AppColors.white,
                          fontSize: Dimensions.fontSizeExtraSmall),
                    ],
                  ),
                  const Gap(5),
                  Expanded(
                    child: Column(
                      children: [
                        Image.asset(
                          image,
                          width: Dimensions.imageHeightExtraLarge,
                        ),
                      ],
                    ),
                  )
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
