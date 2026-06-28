import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sjdvs/utils/constents.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../controller/matching_controller.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/custom_matching_score.dart';
import '../widget/custom_table_row.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';

class MatchingDashakootScreen extends StatelessWidget {
  KundliMatchData data;
  MatchingController controller;
  MatchingDashakootScreen(this.data, this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    controller.getDashakoot(data);
    return Obx(
      () {
        if (controller.isDashakootSuccess.isTrue) {
          return ListView(
            children:  [
              Padding(
                padding: const EdgeInsets.only(left: Dimensions.paddingSizeSmall,top:Dimensions.paddingSizeDefault),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomTextMedium(AppLocalizations.of(context).translate('dashakootMatchingPoint'),fontSize: Dimensions.fontSizeLarge,),
                  ],
                ),
              ),
              const Gap(Dimensions.gapExtraExtraLarge),
             // CustomMatchingScore(score: '${controller.dashakootModel.response?.score}/${Constants.dashakootscore}'),
              Container(
                width: Get.width,
                padding: const EdgeInsets.all(10),
                color: Colors.grey.shade200,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomTextMedium(
                      controller.dashakootModel.response!.score.toString(),
                      fontSize: Dimensions.paddingSizeOverLarge,
                    ),
                    CustomTextRegular(
                      '/${Constants.dashakootscore.toString()}',
                      fontSize: Dimensions.paddingSizeLarge,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: Dimensions.fontSizeSmall,right:Dimensions.fontSizeExtraSmall,top:Dimensions.fontSizeExtraSmall),
                child: CustomTextRegular('${controller.dashakootModel.response?.botResponse}'),
              ),
              const Gap(Dimensions.gapDefault),
              Padding(
                padding: const EdgeInsets.only(top:Dimensions.fontSizeFifteen,right:Dimensions.paddingSizeOverLarge),
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.appThemColorColor, // Set your desired background color
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(Dimensions.borderRadiusRounded),
                      bottomRight: Radius.circular(Dimensions.borderRadiusRounded),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top:Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left: Dimensions.paddingSizeExtraLarge),
                    child: CustomTextMedium(
                      AppLocalizations.of(context).translate('gunaMilan'),
                        fontSize: Dimensions.fontSizeLarge,
                      color: AppColors.toolbarText,
                    ),
                  ),

                ),
              ),
              const Gap(Dimensions.gapDefault),
              Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault,left:Dimensions.paddingSizeSmall,right: Dimensions.paddingSizeSmall),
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
                          boy: AppLocalizations.of(context).translate('points'),
                          girl:AppLocalizations.of(context).translate('description')
                      ),
                      CustomTableRow(
                          title: "${controller.dashakootModel.response?.dina?.name}",
                          boy: "${controller.dashakootModel.response?.dina?.dina}/${controller.dashakootModel.response?.dina?.fullScore}",
                          girl: "${controller.dashakootModel.response?.dina?.description}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: "${controller.dashakootModel.response?.gana?.name}",
                          boy: "${controller.dashakootModel.response?.gana?.gana}/${controller.dashakootModel.response?.gana?.fullScore}",
                          girl: "${controller.dashakootModel.response?.gana?.description}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: "${controller.dashakootModel.response?.mahendra?.name}",
                          boy: "${controller.dashakootModel.response?.mahendra?.mahendra}/${controller.dashakootModel.response?.mahendra?.fullScore}",
                          girl: "${controller.dashakootModel.response?.mahendra?.description}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: "${controller.dashakootModel.response?.sthree?.name}",
                          boy: "${controller.dashakootModel.response?.sthree?.sthree}/${controller.dashakootModel.response?.sthree?.fullScore}",
                          girl: "${controller.dashakootModel.response?.sthree?.description}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: "${controller.dashakootModel.response?.yoni?.name}",
                          boy: "${controller.dashakootModel.response?.yoni?.yoni}/${controller.dashakootModel.response?.yoni?.fullScore}",
                          girl: "${controller.dashakootModel.response?.yoni?.description}",
                          color:AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: "${controller.dashakootModel.response?.rasi?.name}",
                          boy: "${controller.dashakootModel.response?.rasi?.rasi}/${controller.dashakootModel.response?.rasi?.fullScore}",
                          girl: "${controller.dashakootModel.response?.rasi?.description}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: "${controller.dashakootModel.response?.rasiathi?.name}",
                          boy: "${controller.dashakootModel.response?.rasiathi?.rasiathi}/${controller.dashakootModel.response?.rasiathi?.fullScore}",
                          girl: "${controller.dashakootModel.response?.rasiathi?.description}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: "${controller.dashakootModel.response?.vasya?.name}",
                          boy: "${controller.dashakootModel.response?.vasya?.vasya}/${controller.dashakootModel.response?.vasya?.fullScore}",
                          girl: "${controller.dashakootModel.response?.vasya?.description}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: "${controller.dashakootModel.response?.rajju?.name}",
                          boy: "${controller.dashakootModel.response?.rajju?.rajju}/${controller.dashakootModel.response?.rajju?.fullScore}",
                          girl: "${controller.dashakootModel.response?.rajju?.description}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRowBottum(
                          title: "${controller.dashakootModel.response?.vedha?.name}",
                          boy: "${controller.dashakootModel.response?.vedha?.vedha}/${controller.dashakootModel.response?.vedha?.fullScore}",
                          girl: "${controller.dashakootModel.response?.vedha?.description}",
                          color: AppColors.colorPrimaryLight
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(10),
              Padding(
                padding: const EdgeInsets.only(top: Dimensions.fontSizeFifteen,right:Dimensions.paddingSizeOverLarge),
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.appThemColorColor,// Set your desired background color
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(Dimensions.borderRadiusRounded),
                      bottomRight: Radius.circular(Dimensions.borderRadiusRounded),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: Dimensions.fontSizeSmall,bottom: Dimensions.fontSizeSmall,left:Dimensions.paddingSizeExtraLarge),
                    child: CustomTextMedium(
                      AppLocalizations.of(context).translate('astroDetails'),
                      fontSize: Dimensions.fontSizeLarge,
                      color: AppColors.toolbarText,
                    ),
                  ),

                ),
              ),
              const Gap(Dimensions.gapDefault),
              Padding (
                padding: const EdgeInsets.only(top: Dimensions.fontSizeFifteen,left:Dimensions.paddingSizeSmall,right:Dimensions.paddingSizeSmall),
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
                          title: AppLocalizations.of(context).translate('name'),
                          boy: data.boyName!,
                          girl: data.girlName!
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('gana'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.gana}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.gana}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('yoni'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.yoni}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.yoni}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('vasya'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.vasya}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.vasya}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('nadi'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.nadi}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.nadi}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('varna'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.varna}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.varna}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('paya'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.paya}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.paya}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('tatva'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.tatva}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.tatva}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('birthDasha'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.birthDasa}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.birthDasa}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('currentDasa'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.currentDasa}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.currentDasa}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('rasi'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.rasi}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.rasi}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('birthDasaTime'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.birthDasaTime}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.birthDasaTime}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title:AppLocalizations.of(context).translate('currentDasaTime'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.currentDasaTime}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.currentDasaTime}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title:AppLocalizations.of(context).translate('luckyGem'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.luckyGem}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.luckyGem}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('luckyNumber'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.luckyNum}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.luckyNum}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('luckyColor'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.luckyColors}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.luckyColors}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title:AppLocalizations.of(context).translate('luckyLetter'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.luckyLetters}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.luckyLetters}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('luckyNameStart'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.luckyNameStart}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.luckyNameStart}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('nakshatraPada'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.nakshatraPada}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.nakshatraPada}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('ascendantSign'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.ascendantSign}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.ascendantSign}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRowBottum(
                          title: AppLocalizations.of(context).translate('nakshatra'),
                          boy: "${controller.dashakootModel.response?.boyAstroDetails?.nakshatra}",
                          girl: "${controller.dashakootModel.response?.girlAstroDetails?.nakshatra}",
                          color:AppColors.colorPrimaryLight
                      ),


                    ],
                  ),
                ),
              ),
              const Gap(10),
            ],
          );
        } else if (controller.isDashakootLoading.isTrue) {
          return ListView.builder(
            itemCount: 10,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return const SimmerListView();
            },
          );
        } else {
          return const EmptyScreen();
        }
      },
    );
  }
}
