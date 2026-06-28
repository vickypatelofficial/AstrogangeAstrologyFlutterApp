import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../controller/kundli_controller.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/custom_table_two_row_widget.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../../../../utils/dimensions.dart';
import '../widget/text/custom_text_medium.dart';

class KundliPanchangScreen extends StatelessWidget{
  final KundliData data;
  KundliPanchangScreen(this.data, {super.key});

  final KundliController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    controller.getPanchang(data);
    return Obx(() {
      if (controller.isPanchangLoading.value) {
        return   ListView.builder(
          itemCount: 10,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return const SimmerListView();
          },
        );
      } else if (controller.panchangModel.status == 200) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomTextMedium(AppLocalizations.of(context)
                        .translate('dailyPanchang'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                      CustomTableTwoRowWidget(
                          title: AppLocalizations.of(context).translate('paksha'),
                          data: "${controller.panchangModel.response?.advancedDetails?.masa?.paksha}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableTwoRowWidget(
                          title: AppLocalizations.of(context).translate('tithi'),
                          data: "${controller.panchangModel.response?.tithi?.name}",
                          color: AppColors.colorTableRow
                      ),
                      CustomTableTwoRowWidget(
                          title: AppLocalizations.of(context).translate('nakshatra'),
                          data: "${controller.panchangModel.response?.nakshatra?.name}",
                          color: AppColors.colorPrimaryLight
                      ),
                      CustomTableTwoRowWidget(
                          title: AppLocalizations.of(context).translate('hinduDay'),
                          data:  "${controller.panchangModel.response?.advancedDetails?.vaara}",
                          color: AppColors.colorTableRow
                      ),  CustomTableTwoRowWidget(
                          title: AppLocalizations.of(context).translate('yoga'),
                          data:"${controller.panchangModel.response?.yoga?.name}",
                          color: AppColors.colorPrimaryLight
                      ),  CustomTableTwoRowWidget(
                          title: AppLocalizations.of(context).translate('karana'),
                          data: "${controller.panchangModel.response?.karana?.name}",
                          color: AppColors.colorTableRow
                      ),  CustomTableTwoRowWidget(
                          title: AppLocalizations.of(context).translate('sunRise'),
                          data: "${controller.panchangModel.response?.advancedDetails?.sunRise}",
                          color: AppColors.colorPrimaryLight
                      ),  CustomTableTwoRowWidget(
                          title: AppLocalizations.of(context).translate('sunSet'),
                          data:"${controller.panchangModel.response?.advancedDetails?.sunSet}",
                          color: AppColors.colorTableRow
                      ),
                    ],
                  ),
                ),
                const Gap(Dimensions.gapExtraSmall)
              ],
            ),
          ),
        );
      } else {
        return const EmptyScreen();
      }
    },);
  }
}
