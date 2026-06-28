import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../controller/kundli_controller.dart';
import '../model/kundli_ascendants_model.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_table_two_row_widget.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';

class KundliAscendantsScreen extends StatelessWidget {
  final KundliData data;
  KundliAscendantsScreen(this.data, {super.key});

  final KundliController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    controller.getAscendants(data);
    return  Obx(
          () {
        if (controller.isAscendantsLoading.value) {
          return  ListView.builder(
            itemCount: 10,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return const SimmerListView();
            },
          );
        } else if (controller.ascendantsModel.status == 200) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomTextMedium(AppLocalizations.of(context).translate('ascendantDetails'),fontSize: Dimensions.fontSizeLarge,),
                    ],
                  ),
                  const Gap(Dimensions.gapDefault),
                  Container(
                    decoration:  BoxDecoration(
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
                      children: [
                        // Assuming ascendantsModel.response is a list, iterate through it
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('ascendant'),
                            data: "${item.ascendant}",
                            color: AppColors.colorPrimaryLight,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('ascendantLord'),
                            data: "${item.ascendantLord}",
                            color: AppColors.colorTableRow,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('ascendantLocation'),
                            data: "${item.ascendantLordLocation}",
                            color: AppColors.colorPrimaryLight,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('ascendantHomeLocation'),
                            data: "${item.ascendantLordHouseLocation}",
                            color: AppColors.colorTableRow,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('generalPrediction'),
                            data: "${item.generalPrediction}",
                            color: AppColors.colorPrimaryLight,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('personalisedPrediction'),
                            data: "${item.personalisedPrediction}",
                            color: AppColors.colorTableRow,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('verbalLocation'),
                            data: "${item.verbalLocation}",
                            color: AppColors.colorPrimaryLight,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('ascendantStrength'),
                            data: "${item.ascendantLordStrength}",
                            color: AppColors.colorTableRow,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('symbol'),
                            data: "${item.symbol}",
                            color: AppColors.colorPrimaryLight,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('zodiacCharacteristics'),
                            data: "${item.zodiacCharacteristics}",
                            color: AppColors.colorTableRow,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('luckyGem'),
                            data: "${item.luckyGem}",
                            color: AppColors.colorPrimaryLight,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('badQualities'),
                            data: "${item.badQualities}",
                            color: AppColors.colorTableRow,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('dayForFasting'),
                            data: "${item.dayForFasting}",
                            color: AppColors.colorPrimaryLight,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('gayatriMantra'),
                            data: "${item.gayatriMantra}",
                            color: AppColors.colorTableRow,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('flagshipQualities'),
                            data: "${item.flagshipQualities}",
                            color: AppColors.colorPrimaryLight,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('spiritualityAdvice'),
                            data: "${item.spiritualityAdvice}",
                            color: AppColors.colorTableRow,
                          ),
                        for (KundliAscendantResponse item in controller.ascendantsModel.response!)
                          CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('goodQualities'),
                            data: "${item.goodQualities}",
                            color: AppColors.colorPrimaryLight,
                          ),
                      ],
                    ),
                  ),
                  const Gap(Dimensions.gapDefault),
                ],
              ),
            ),
          );
        } else {
          return Center(child: Text(AppLocalizations.of(context).translate('noDataAvailable')));
        }
      },
    );
  }
}