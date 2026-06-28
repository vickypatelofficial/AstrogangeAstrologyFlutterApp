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

class MatchingAsthakootScreen extends StatelessWidget {
  final KundliMatchData data;
  final MatchingController controller;

  const MatchingAsthakootScreen(this.data, this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
        if (controller.isAsthakootSuccess.isTrue) {
          return ListView(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: Dimensions.paddingSizeSmall,top:Dimensions.paddingSizeDefault),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomTextMedium(AppLocalizations.of(context).translate('gunaMilanDetail'),fontSize: Dimensions.fontSizeLarge,),
                  ],
                ),
              ),
              const Gap(Dimensions.gapDefault),
              Padding(
                padding: const EdgeInsets.only(
                    top: Dimensions.paddingSizeDefault,
                    left: Dimensions.paddingSizeSmall,
                    right: Dimensions.paddingSizeSmall),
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
                          girl: AppLocalizations.of(context).translate('description')
                      ),
                      CustomTableRow(
                          title: "${controller.asthakootModel.response?.varna?.name}",
                          boy: "${controller.asthakootModel.response?.varna?.varna}/${controller.asthakootModel.response?.varna?.fullScore}",
                          girl: "${controller.asthakootModel.response?.varna?.description}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: "${controller.asthakootModel.response?.vasya?.name}",
                          boy: "${controller.asthakootModel.response?.vasya?.vasya}/${controller.asthakootModel.response?.vasya?.fullScore}",
                          girl: "${controller.asthakootModel.response?.vasya?.description}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: "${controller.asthakootModel.response?.tara?.name}",
                          boy: "${controller.asthakootModel.response?.tara?.tara}/${controller.asthakootModel.response?.tara?.fullScore}",
                          girl: "${controller.asthakootModel.response?.tara?.description}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: "${controller.asthakootModel.response?.yoni?.name}",
                          boy: "${controller.asthakootModel.response?.yoni?.yoni}/${controller.asthakootModel.response?.yoni?.fullScore}",
                          girl: "${controller.asthakootModel.response?.yoni?.description}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: "${controller.asthakootModel.response?.grahamaitri?.name}",
                          boy: "${controller.asthakootModel.response?.grahamaitri?.grahamaitri}/${controller.asthakootModel.response?.grahamaitri?.fullScore}",
                          girl: "${controller.asthakootModel.response?.grahamaitri?.description}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: "${controller.asthakootModel.response?.gana?.name}",
                          boy: "${controller.asthakootModel.response?.gana?.gana}/6",
                          girl: "${controller.asthakootModel.response?.gana?.description}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableRow(
                          title: "${controller.asthakootModel.response?.bhakoot?.name}",
                          boy: "${controller.asthakootModel.response?.bhakoot?.bhakoot}/${controller.asthakootModel.response?.bhakoot?.fullScore}",
                          girl: "${controller.asthakootModel.response?.bhakoot?.description}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRowBottum(
                          title: "${controller.asthakootModel.response?.nadi?.name}",
                          boy: "${controller.asthakootModel.response?.nadi?.nadi}/${controller.asthakootModel.response?.nadi?.fullScore}",
                          girl: "${controller.asthakootModel.response?.nadi?.description}",
                          color: AppColors.colorPrimaryLight
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(10),
              Padding(
                padding: const EdgeInsets.only(
                    top: Dimensions.paddingSizeDefault,
                    right: Dimensions.paddingSizeOverLarge),
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.appThemColorColor,
                    // Set your desired background color
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(Dimensions.borderRadiusRounded),
                      bottomRight: Radius.circular(Dimensions.borderRadiusRounded),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        top: Dimensions.paddingSizeSmall,
                        bottom: Dimensions.paddingSizeSmall,
                        left: Dimensions.paddingSizeExtraLarge),
                    child: CustomTextMedium(
                      AppLocalizations.of(context).translate('astroDetails'),
                      textAlign: TextAlign.start,
                      fontSize: Dimensions.fontSizeLarge,
                      color: AppColors.toolbarText,
                    ),
                  ),
                ),
              ),
              const Gap(Dimensions.gapDefault),
              Padding(
                padding: const EdgeInsets.only(
                    top: Dimensions.paddingSizeDefault,
                    left: Dimensions.paddingSizeSmall,
                    right: Dimensions.paddingSizeSmall
                ),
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
                        title:AppLocalizations.of(context).translate('name'),
                        boy: data.boyName!,
                        girl: data.girlName!,
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('gana'),
                          boy: "${controller.asthakootModel.response?.boyAstroDetails?.gana}",
                          girl: "${controller.asthakootModel.response?.girlAstroDetails?.gana}",
                          color: AppColors.colorTableRow),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('yoni'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.yoni}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.yoni}",
                          color: AppColors.colorPrimaryLight),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('vasya'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.vasya}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.vasya}",
                          color: AppColors.colorTableRow),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('nadi'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.nadi}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.nadi}",
                          color: AppColors.colorPrimaryLight),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('varna'),
                          boy: "${controller.asthakootModel.response?.boyAstroDetails?.varna}",
                          girl: "${controller.asthakootModel.response?.girlAstroDetails?.varna}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('paya'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.paya}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.paya}",
                          color: AppColors.colorPrimaryLight),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('tatva'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.tatva}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.tatva}",
                          color: AppColors.colorTableRow),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('birthDasha'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.birthDasa}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.birthDasa}",
                          color: AppColors.colorPrimaryLight),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('currentDasa'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.currentDasa}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.currentDasa}",
                          color: AppColors.colorTableRow),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('rasi'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.rasi}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.rasi}",
                          color: AppColors.colorPrimaryLight),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('birthDasaTime'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.birthDasaTime}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.birthDasaTime}",
                          color: AppColors.colorTableRow),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('currentDasaTime'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.currentDasaTime}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.currentDasaTime}",
                          color: AppColors.colorPrimaryLight),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('luckyGem'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.luckyGem}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.luckyGem}",
                          color: AppColors.colorTableRow),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('luckyNumber'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.luckyNum}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.luckyNum}",
                          color: AppColors.colorPrimaryLight),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('luckyColor'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.luckyColors}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.luckyColors}",
                          color: AppColors.colorTableRow),
                      CustomTableRow(
                          title:AppLocalizations.of(context).translate('luckyLetter'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.luckyLetters}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.luckyLetters}",
                          color: AppColors.colorPrimaryLight),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('luckyNameStart'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.luckyNameStart}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.luckyNameStart}",
                          color: AppColors.colorTableRow),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('nakshatraPada'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.nakshatraPada}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.nakshatraPada}",
                          color: AppColors.colorPrimaryLight),
                      CustomTableRow(
                          title: AppLocalizations.of(context).translate('ascendantSign'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.ascendantSign}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.ascendantSign}",
                          color: AppColors.colorTableRow),
                      CustomTableRowBottum(
                          title: AppLocalizations.of(context).translate('nakshatra'),
                          boy:
                          "${controller.asthakootModel.response?.boyAstroDetails?.nakshatra}",
                          girl:
                          "${controller.asthakootModel.response?.girlAstroDetails?.nakshatra}",
                          color: AppColors.colorPrimaryLight),
                    ],
                  ),
                ),
              ),
            ],
          );
        } else if (controller.isAsthakootLoading.isTrue) {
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
