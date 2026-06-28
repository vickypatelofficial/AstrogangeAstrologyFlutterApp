import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../../../../utils/images.dart';
import '../controller/love_compatibility_controller.dart';
import '../model/menu_model.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/percentage_progress_widget.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';
import '../widget/simmer/love_compatibility_simmer.dart';

class LoveCompatibilityScreen extends StatelessWidget  {
  LoveCompatibilityScreen({super.key});
  LoveCompatibilityController controller = Get.find();
  final List<MenuModel> horoscopeListCo = [];

  @override
  Widget build(BuildContext context) {
    getHoroscopeList(context);
    controller.isSuccess(false);
    controller.getLoveCompat(horoscopeListCo[controller.girlSelectedNumber.value].number, horoscopeListCo[controller.boySelectedNumber.value].number);
    return SafeArea(
      child: CustomSafeArea(
        child: Scaffold(
        appBar: CustomAppBar(title: AppLocalizations.of(context).translate('loveCompatibility')),
        body: Container(
          decoration:  const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Images.loveComatibilityBg),
              fit: BoxFit.cover,
            ),

          ),
          child: Stack(
            children: [
              Container(
                color: AppColors.appThemColorColor.withOpacity(0.2),
              ),
              Obx(
                    () {
                  if (controller.isSuccess.isTrue) {
                    return Padding(
                      padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Gap(Dimensions.gapExtraLarge),
                          Stack(
                            alignment:Alignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Column(
                                    children: [
                                      Container(
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: AppColors.colorPrimaryLight,
                                          border: Border.all(
                                            color: AppColors.colorPrimaryVariant,
                                            width: 2.0,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(Dimensions.borderRadiusRoundedall),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(Dimensions.paddingSizeExtraLarge),
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                horoscopeListCo[controller.boySelectedNumber.value].image,
                                                width: 40,
                                                height: 40,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const Gap(Dimensions.gapDefault),
                                      CustomTextMedium(horoscopeListCo[controller.boySelectedNumber.value].title.toString(),color: AppColors.white,),
                                    ],
                                  ),
                                  const Gap(10),
                                  Column(
                                    children: [
                                      Container(
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: AppColors.colorPrimaryLight,
                                          border: Border.all(
                                            color: AppColors.colorPrimaryVariant,
                                            width: 2.0,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(Dimensions.borderRadiusRoundedall),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(Dimensions.paddingSizeExtraLarge),
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                horoscopeListCo[controller.girlSelectedNumber.value].image,
                                                width: 40,
                                                height: 40,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const Gap(Dimensions.gapDefault),
                                      CustomTextMedium(horoscopeListCo[controller.girlSelectedNumber.value].title.toString(),color: AppColors.white,),
                                    ],
                                  ),

                                ],
                              ),
                              Center(child: Image.asset(Images.ic_heart,height: 40,width: 40,color: AppColors.pink)),
                            ],
                          ),
                          const Gap(Dimensions.gapExtraLarge),

                          CustomTextMedium('Compatibility Score',color: AppColors.white),
                          PercentageProgressWidget(totalMarks: 100, obtainedMarks: controller.loveCompatModel.response!.score! ),
                          CustomTextRegular('${controller.loveCompatModel.response!.score.toString()}%',color: AppColors.white),

                          const Gap(Dimensions.gapLarge),
                          Container(
                            padding: const EdgeInsets.all(Dimensions.paddingSizeOverSmall),
                            decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(10.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 1,
                                  blurRadius: 2,
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomTextMedium("Are ${horoscopeListCo[controller.boySelectedNumber.value].title} and ${horoscopeListCo[controller.girlSelectedNumber.value].title} compatible",textAlign: TextAlign.start,color: AppColors.appThemColorColor,),
                                const Gap(Dimensions.gapExtraSmall),
                                CustomTextRegular(controller.loveCompatModel.response!.botResponse.toString())
                              ],
                            ),
                          )

                        ],
                      ),
                    );
                  }
                  else if (controller.isLoading.isTrue) {
                    return ListView.builder(
                      itemCount: 10,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return const LoveCompatibilitySimmer();
                      },
                    );
                  } else {
                    return const EmptyScreen();
                  }
                },
              ),

            ],
          ),
        ),
      ),
    ));
  }


  void getHoroscopeList(BuildContext context) {
    horoscopeListCo.clear();
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('aries'), Images.aries, '1'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('taurus'), Images.taurus, '2'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('gemini'), Images.gemini, '3'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('cancer'), Images.cancer, '4'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('leo'), Images.leo, '5'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('virgo'), Images.virgo, '6'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('libra'), Images.libra, '7'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('scorpio'), Images.scorpio, '8'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('sagittarius'), Images.sagittarius, '9'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('capricorn'), Images.capricorn, '10'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('aquarius'), Images.aquarius, '11'));
    horoscopeListCo.add(MenuModel(AppLocalizations.of(context).translate('pisces'), Images.pisces, '12'));
  }

}