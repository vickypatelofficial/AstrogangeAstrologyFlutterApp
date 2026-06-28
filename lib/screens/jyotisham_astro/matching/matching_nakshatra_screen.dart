import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sjdvs/utils/constents.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../../../../utils/images.dart';
import '../controller/matching_controller.dart';
import '../model/menu_model.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_matching_score.dart';
import '../widget/custom_table_row.dart';
import '../widget/matching_nakshtra_custom_bottom.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';

class MatchingNakshatraScreen extends StatelessWidget {
  KundliMatchData data;
  MatchingController controller;
  MatchingNakshatraScreen(this.data, this.controller, {super.key});

  final List<MenuModel> horoscopeListCo = [];

  @override
  Widget build(BuildContext context) {
    getHoroscopesSign();
    return CustomSafeArea(
      child: Scaffold(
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
                                child: Image.asset(
                                  horoscopeListCo[controller.boySelectedNumber.value].image,
                                  width: 50,
                                  height: 50,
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
                                child: Image.asset(
                                  horoscopeListCo[controller.girlSelectedNumber.value].image,
                                  width: 50,
                                  height: 50,
                                ),
                              ),
                            ),
                            const Gap(Dimensions.gapDefault),
                            Text(horoscopeListCo[controller.girlSelectedNumber.value].title.toString()),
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
              const Gap(30),
              Obx(() => Visibility(
                visible: controller.boySelectedNumber.value != -1 &&
                    controller.girlSelectedNumber.value != -1 &&
                    controller.showButton.value,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.appThemColorColor,
                  ),
                  onPressed: () {
                    controller.getNakshatra(
                        int.parse(horoscopeListCo[controller.girlSelectedNumber.value].number),
                        int.parse(horoscopeListCo[controller.boySelectedNumber.value].number));
                  },
                  child: CustomTextMedium(AppLocalizations.of(context).translate('showNow'),color: AppColors.toolbarText
    
                  ),
                ),
              )),
              Visibility(
                visible: controller.showButton.isFalse &&
                    controller.isNakshatraLoading.isFalse &&
                    controller.nakshatraModel.status != 200,
                child: const Center(child: Text('No data available')),
              ),
              Obx(() {
                if (controller.isNakshatraLoading.value) {
                  return ListView.builder(
                    itemCount: 10,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return const SimmerListView();
                    },
                  );
                } else if (controller.isNakshatraSuccess.value) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: Dimensions.paddingSizeSmall, top: Dimensions.paddingSizeDefault),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CustomTextMedium(AppLocalizations.of(context).translate('dashakootMatchingPoint'), fontSize: Dimensions.fontSizeLarge),
                          ],
                        ),
                      ),
                      const Gap(20),
                      CustomMatchingScore(score: '${controller.nakshatraModel.response?.score}/${Constants.dashakootscore}',),
                      Padding(
                        padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeSmall, top: Dimensions.paddingSizeSmall),
                        child: CustomTextRegular('${controller.nakshatraModel.response?.botResponse}'),
                      ),
                      const Gap(20),
                      Row(
                        children: [
                          Container(
                            width: 250,
                            decoration: const BoxDecoration(
                              color: AppColors.appThemColorColor,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(Dimensions.borderRadiusRounded),
                                bottomRight: Radius.circular(Dimensions.borderRadiusRounded),
                              ),
                            ),
                            child:  Padding(
                              padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall, bottom: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeExtraLarge),
                              child: CustomTextMedium(
                                AppLocalizations.of(context).translate('gunaMilan'),
                                fontSize: Dimensions.fontSizeLarge,
                                color: AppColors.toolbarText,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(Dimensions.gapDefault),
                      Padding(
                        padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault,left:Dimensions.paddingSizeSmall,right:Dimensions.paddingSizeSmall),
                        child: Container(
                          decoration:  BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 1,
                                  blurRadius: 2,
                                  offset: const Offset(0, 2),
                                )
                              ],
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Column(
                            children: [
                              CustomTableRowRadius(
                                  title: AppLocalizations.of(context).translate('guna'),
                                  boy:AppLocalizations.of(context).translate('gunaMilan'),
                                  girl: AppLocalizations.of(context).translate('description')
                              ),
                              CustomTableRow(
                                  title: "${controller.nakshatraModel.response?.dina?.name}",
                                  boy: "${controller.nakshatraModel.response?.dina?.dina}/${controller.nakshatraModel.response?.dina?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.dina?.description}",
                                  color: AppColors.colorTableRow
                              ),
                              CustomTableRow(
                                  title: "${controller.nakshatraModel.response?.gana?.name}",
                                  boy: "${controller.nakshatraModel.response?.gana?.gana}/${controller.nakshatraModel.response?.gana?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.gana?.description}",
                                  color: AppColors.colorPrimaryLight
                              ),
                              CustomTableRow(
                                  title: "${controller.nakshatraModel.response?.mahendra?.name}",
                                  boy: "${controller.nakshatraModel.response?.mahendra?.mahendra}/${controller.nakshatraModel.response?.mahendra?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.mahendra?.description}",
                                  color: AppColors.colorTableRow
                              ),
                              CustomTableRow(
                                  title: "${controller.nakshatraModel.response?.sthree?.name}",
                                  boy: "${controller.nakshatraModel.response?.sthree?.sthree}/${controller.nakshatraModel.response?.sthree?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.sthree?.description}",
                                  color: AppColors.colorPrimaryLight
                              ),
                              CustomTableRow(
                                  title: "${controller.nakshatraModel.response?.yoni?.name}",
                                  boy: "${controller.nakshatraModel.response?.yoni?.yoni}/${controller.nakshatraModel.response?.yoni?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.yoni?.description}",
                                  color: AppColors.colorTableRow
                              ),
                              CustomTableRow(
                                  title: "${controller.nakshatraModel.response?.rasi?.name}",
                                  boy: "${controller.nakshatraModel.response?.rasi?.rasi}/${controller.nakshatraModel.response?.rasi?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.rasi?.description}",
                                  color: AppColors.colorPrimaryLight
                              ),
                              CustomTableRow(
                                  title: "${controller.nakshatraModel.response?.rasiathi?.name}",
                                  boy: "${controller.nakshatraModel.response?.rasiathi?.rasiathi}/${controller.nakshatraModel.response?.rasiathi?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.rasiathi?.description}",
                                  color: AppColors.colorTableRow
                              ),
                              CustomTableRow(
                                  title: "${controller.nakshatraModel.response?.vasya?.name}",
                                  boy: "${controller.nakshatraModel.response?.vasya?.vasya}/${controller.nakshatraModel.response?.vasya?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.vasya?.description}",
                                  color: AppColors.colorPrimaryLight
                              ),
                              CustomTableRow(
                                  title: "${controller.nakshatraModel.response?.rajju?.name}",
                                  boy: "${controller.nakshatraModel.response?.rajju?.rajju}/${controller.nakshatraModel.response?.rajju?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.rajju?.description}",
                                  color: AppColors.colorTableRow
    
                              ),
                              CustomTableRowBottum(
                                  title: "${controller.nakshatraModel.response?.vedha?.name}",
                                  boy: "${controller.nakshatraModel.response?.vedha?.vedha}/${controller.nakshatraModel.response?.vedha?.fullScore}",
                                  girl: "${controller.nakshatraModel.response?.vedha?.description}",
                                  color: AppColors.colorPrimaryLight
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Gap(Dimensions.gapLarge)
                    ],
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
              ),
            ],
          ),
        ],
      ),
    ),
        );
  }

  getHoroscopesSign() {
    horoscopeListCo.clear();
    horoscopeListCo.add(MenuModel('Ashwini', Images.ashwini,'1'));
    horoscopeListCo.add(MenuModel('Bharani', Images.bharani,'2'));
    horoscopeListCo.add(MenuModel('Krittika', Images.krittika,'3'));
    horoscopeListCo.add(MenuModel('Rohini', Images.rohini,'4'));
    horoscopeListCo.add(MenuModel('Mrigashira', Images.mrigashira,'5'));
    horoscopeListCo.add(MenuModel('Ardra', Images.ardra,'6'));
    horoscopeListCo.add(MenuModel('Punarvasu', Images.punarvasu,'7'));
    horoscopeListCo.add(MenuModel('Pushya', Images.pushya,'8'));
    horoscopeListCo.add(MenuModel('Ashlesha', Images.ashlesha,'9'));
    horoscopeListCo.add(MenuModel('Magha', Images.magha,'10'));
    horoscopeListCo.add(MenuModel('Purvaphalguni', Images.purvaphalguni,'11'));
    horoscopeListCo.add(MenuModel('Uttaraphalguni', Images.uttaraphalguni,'12'));
    horoscopeListCo.add(MenuModel('Hasta', Images.hasta,'13'));
    horoscopeListCo.add(MenuModel('Chitra', Images.chitra,'14'));
    horoscopeListCo.add(MenuModel('Swati', Images.swati,'15'));
    horoscopeListCo.add(MenuModel('Vishakha', Images.vishakha,'16'));
    horoscopeListCo.add(MenuModel('Anuradha', Images.anuradha,'17'));
    horoscopeListCo.add(MenuModel('Jyeshtha', Images.jyeshtha,'18'));
    horoscopeListCo.add(MenuModel('Mula', Images.mula,'19'));
    horoscopeListCo.add(MenuModel('Purvashadha', Images.purvashadha,'20'));
    horoscopeListCo.add(MenuModel('Uttarashadha', Images.uttarashadha,'21'));
    horoscopeListCo.add(MenuModel('Sravana', Images.sravana,'22'));
    horoscopeListCo.add(MenuModel('Dhanista', Images.dhanista,'23'));
    horoscopeListCo.add(MenuModel('Shatabhisha', Images.shatabhisha,'24'));
    horoscopeListCo.add(MenuModel('Purvabhadra', Images.purvabhadra,'25'));
    horoscopeListCo.add(MenuModel('Uttarabhadra', Images.uttarabhadra,'26'));
    horoscopeListCo.add(MenuModel('Revati', Images.revati,'27'));



  }
}





