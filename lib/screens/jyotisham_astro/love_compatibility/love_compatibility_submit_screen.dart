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
import '../widget/matching_nakshtra_custom_bottom.dart';
import '../widget/text/custom_text_medium.dart';
import 'love_compatibility_detail_screen.dart';

class LoveCompatibilitySubmitScreen extends StatelessWidget {
  LoveCompatibilitySubmitScreen({super.key});
  final List<MenuModel> horoscopeListCo = [];

  final LoveCompatibilityController controller = Get.put(LoveCompatibilityController());

  @override
  Widget build(BuildContext context) {
    getHoroscopeList(context);
    return CustomSafeArea(
      child: Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context).translate('loveCompatibility'),
      ),
      body: ListView(
        children: [
          Column(
            children: [
              const Gap(30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() => GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return CustomBottomSheet(
                            horoscopeListCo: horoscopeListCo,
                            onItemSelected: (selectedIndex) {
                              controller.updateBoySelectedNumber(selectedIndex);
                            },
                          );
                        },
                      );
                    },
                    child: controller.boySelectedNumber.value != -1
                        ? Row(
                      children: [
                        Column(
                          children: [
                            const Gap(Dimensions.gapExtraLarge),
                            Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 2),
                                  )
                                ],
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
                                      width: 50,
                                      height: 50,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const Gap(Dimensions.gapDefault),
                            CustomTextMedium(horoscopeListCo[controller.boySelectedNumber.value].title.toString()),
                          ],
                        ),
                        const Gap(Dimensions.gapSizeFifty),
                      ],
                    )
                        : Row(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 2),
                              )
                            ],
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
                                  Images.male,
                                  width: 50,
                                  height: 30,
                                ),
                                Text(AppLocalizations.of(context).translate('male'))
                              ],
                            ),
                          ),
                        ),
                        const Gap(30),
                      ],
                    ),
                  )),
                  Obx(() => GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return CustomBottomSheet(
                            horoscopeListCo: horoscopeListCo,
                            onItemSelected: (selectedIndex) {
                              controller.updateGirlSelectedNumber(selectedIndex);
                            },
                          );
                        },
                      );
                    },
                    child: controller.girlSelectedNumber.value != -1
                        ? Row(
                      children: [
                        Column(
                          children: [
                            const Gap(Dimensions.gapExtraLarge),
                            Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 2),
                                  )
                                ],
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
                                      width: 50,
                                      height: 50,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const Gap(Dimensions.gapDefault),
                            CustomTextMedium(horoscopeListCo[controller.girlSelectedNumber.value].title.toString()),
                          ],
                        ),
                      ],
                    )
                        : Row(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 2),
                              )
                            ],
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
                                  Images.female,
                                  width: 50,
                                  height: 30,
                                ),
                                Text(AppLocalizations.of(context).translate('female'))
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
    
                ],
              ),
              const Gap(Dimensions.gapOverLarge),
              Obx(() => Visibility(
                visible: controller.boySelectedNumber.value != -1 &&
                    controller.girlSelectedNumber.value != -1 &&
                    controller.showButton.value,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.appThemColorColor,
                  ),
    
                  onPressed: () {
                    Get.to(LoveCompatibilityScreen());
                  },
    
                  child: Text(AppLocalizations.of(context).translate('showNow'),
                    style: const TextStyle(
                      color: AppColors.toolbarText ,
                      fontWeight: FontWeight.bold,
                      fontSize: Dimensions.fontSizeLarge,
                    ),
                  ),
                ),
              )),
              Visibility(
                visible: controller.showButton.isFalse &&
                    controller.isLoading.isFalse &&
                    controller.loveCompatModel.status != 200,
                child: const Center(child: Text('No data available')),
              ),
            ],
          ),
        ],
      ),
    ),
        );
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