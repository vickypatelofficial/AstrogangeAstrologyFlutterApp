import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../controller/kundli_controller.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/custom_table_two_row_widget.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';

class KundliBasicsScreen extends StatelessWidget {
  final KundliData data;
  KundliBasicsScreen(this.data, {super.key});

  final KundliController controller = Get.find();

  @override
  Widget build(BuildContext context) {

    controller.getAvakhada(data);

    return Obx(() {
        if (controller.isBasicsDetailsLoading.value) {
          return   ListView.builder(
            itemCount: 10,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return const SimmerListView();
            },
          );
        } else if (controller.basicsDetailsModel.status == 200) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: Column(
                children: [
                  Row(
                     mainAxisAlignment: MainAxisAlignment.start,
                     children: [
                       CustomTextMedium(AppLocalizations.of(context)
                           .translate('kundliBasics'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                            title: "Name",
                            data: data.name,
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: "D.O.B",
                            data: data.dob,
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: "T.O.B",
                            data: data.tob,
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: "P.O.B",
                            data: data.place,
                            color: AppColors.colorTableRow
                        ),
                      ],
                    ),
                  ),
                  const Gap(Dimensions.gapDefault),
                  Row(
                     mainAxisAlignment: MainAxisAlignment.start,
                     children: [
                       CustomTextMedium(AppLocalizations.of(context).translate('kundliDetails'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                            title: AppLocalizations.of(context).translate('nakshatraPada'),
                            data: "${controller.basicsDetailsModel.response?.nakshatraPada}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('gana'),
                            data: "${controller.basicsDetailsModel.response?.gana}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('nadi'),
                            data: "${controller.basicsDetailsModel.response?.nadi}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('nakshatra'),
                            data: "${controller.basicsDetailsModel.response?.nakshatra}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('nakshatraLord'),
                            data: "${controller.basicsDetailsModel.response?.nakshatraLord}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('singLord'),
                            data: "${controller.basicsDetailsModel.response?.rasiLord}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('tithi'),
                            data: "${controller.basicsDetailsModel.response?.tithi}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('varna'),
                            data: "${controller.basicsDetailsModel.response?.varna}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('vashya'),
                            data: "${controller.basicsDetailsModel.response?.vasya}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('yog'),
                            data: "${controller.basicsDetailsModel.response?.yoga}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('yoni'),
                            data: "${controller.basicsDetailsModel.response?.yoni}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('ascendants'),
                            data: "${controller.basicsDetailsModel.response?.ascendantSign}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('nameAlphabet'),
                            data: "${controller.basicsDetailsModel.response?.nameStart}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('paya'),
                            data: "${controller.basicsDetailsModel.response?.paya}",
                            color:AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('sunSing'),
                            data: "${controller.basicsDetailsModel.response?.sunSign}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('tatva'),
                            data: "${controller.basicsDetailsModel.response?.tatva}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('fortuneStone'),
                            data: "${controller.basicsDetailsModel.response?.fortuneStone}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('ascendantNakshatra'),
                            data: "${controller.basicsDetailsModel.response?.ascendantNakshatra}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('rasi'),
                            data: "${controller.basicsDetailsModel.response?.rasi}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('karana'),
                            data: "${controller.basicsDetailsModel.response?.karana}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('lifeStone'),
                            data: "${controller.basicsDetailsModel.response?.lifeStone}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('luckyStone'),
                            data: "${controller.basicsDetailsModel.response?.luckyStone}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('rasiLoard'),
                            data: "${controller.basicsDetailsModel.response?.rasiLord}",
                            color: AppColors.colorPrimaryLight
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