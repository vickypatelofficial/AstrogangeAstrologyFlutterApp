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
import '../widget/matching_aggregate_data_widget.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';

class MatchingAggregateScreen extends StatelessWidget {
  KundliMatchData data;
  MatchingController controller;
  MatchingAggregateScreen(this.data, this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    controller.getAggregate(data);
    return Obx(() {
        if (controller.isAggregateSuccess.isTrue) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 2),
                          )
                        ],
                      borderRadius: BorderRadius.circular(Dimensions.borderRadiusSmall),
                      border: Border.all(color: AppColors.colorPrimaryDark),
                      color: AppColors.white// Set the border color to red
                    ),
                    child: Column(
                      children: [
                        const Gap(Dimensions.gapDefault),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextMedium(AppLocalizations.of(context).translate('aggregateMatchingPoint'),fontSize: Dimensions.fontSizeLarge,),
                          ],
                        ),
                        const Gap(Dimensions.gapDefault),
                        CustomMatchingScore(score: '${controller.aggregateModel.response?.score}/${Constants.aggregatescore}',),
                        Padding(
                          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                          child: Card(
                            color: AppColors.colorPrimaryLight,
                            child: Padding(
                              padding: const EdgeInsets.all( Dimensions.paddingSizeDefault),
                              child: Text('${controller.aggregateModel.response?.extendedResponse}',
                                  style: const TextStyle(
                                    color: AppColors.black,

                                  )),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeDefault),
                          child:  CustomTextRegular(
                              '${controller.aggregateModel.response?.botResponse}'),
                        ),
                      ],
                    ),
                  ),
                  const Gap(Dimensions.gapExtraLarge),
                  Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 2),
                        )
                      ],
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(Dimensions.borderRadiusSmall),
                      border: Border.all(color: AppColors.colorPrimaryDark),
                    ),
                    child: Column(
                      children: [
                        const Gap(Dimensions.gapDefault),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextMedium(AppLocalizations.of(context).translate('ashtakootMatchingPoint'),fontSize: Dimensions.fontSizeLarge,),
                          ],
                        ),
                        const Gap(Dimensions.gapDefault),
                        CustomMatchingScore(score: '${controller.aggregateModel.response?.ashtakootScore}',),
                        const Gap(Dimensions.gapDefault),
                      ],
                    ),
                  ),
                  const Gap(Dimensions.gapExtraLarge),
                  Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 2),
                        )
                      ],
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(Dimensions.borderRadiusSmall),
                      border: Border.all(color: AppColors.colorPrimaryDark),
                    ),
                    child: Column(
                      children: [
                        const Gap(Dimensions.gapDefault),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextMedium(AppLocalizations.of(context).translate('dashakootMatchingPoint'),fontSize: Dimensions.fontSizeLarge,),
                          ],
                        ),
                        const Gap(Dimensions.gapDefault),
                        CustomMatchingScore(score: '${controller.aggregateModel.response?.dashkootScore}',),
                        const Gap(Dimensions.gapDefault),
                      ],
                    ),
                  ),
                  const Gap(Dimensions.gapExtraLarge),
                  AggregateData(
                      boy: AppLocalizations.of(context).translate('boy'),
                      girl: AppLocalizations.of(context).translate('girl') ,
                      title: AppLocalizations.of(context).translate('mangalDosh'),
                      boydata: "${controller.aggregateModel.response?.mangaldoshPoints?.boy}",
                      girldata: "${controller.aggregateModel.response?.mangaldoshPoints?.girl}",
                      ortherdata: '${controller.aggregateModel.response?.mangaldosh}'),
                  const Gap(Dimensions.gapExtraLarge),
                  AggregateData(
                      boy: AppLocalizations.of(context).translate('boy'),
                      girl: AppLocalizations.of(context).translate('girl'),
                      title: AppLocalizations.of(context).translate('pitraDosh'),
                      boydata:
                      '${controller.aggregateModel.response?.pitradoshPoints?.boy}',
                      girldata:
                      '${controller.aggregateModel.response?.pitradoshPoints?.girl}',
                      ortherdata:
                      '${controller.aggregateModel.response?.pitradosh}'),
                  const Gap(Dimensions.gapExtraLarge),
                  AggregateData(
                      boy: AppLocalizations.of(context).translate('boy'),
                      girl: AppLocalizations.of(context).translate('girl'),
                      title: AppLocalizations.of(context).translate('kaalsarpDosh'),
                      boydata: ' ${controller.aggregateModel.response?.kaalsarpPoints?.boy}',
                      girldata: ' ${controller.aggregateModel.response?.kaalsarpPoints?.girl}',
                      ortherdata: '${controller.aggregateModel.response?.kaalsarpdosh}'),
                  const Gap(Dimensions.gapExtraLarge),
                  AggregateData(
                      boy:AppLocalizations.of(context).translate('boy'),
                      girl: AppLocalizations.of(context).translate('girl'),
                      title: AppLocalizations.of(context).translate('manglikDoshSaturn'),
                      boydata:
                      ' ${controller.aggregateModel.response?.manglikdoshSaturnPoints?.boy}',
                      girldata:
                      ' ${controller.aggregateModel.response?.manglikdoshSaturnPoints?.girl}',
                      ortherdata:
                      '${controller.aggregateModel.response?.manglikdoshSaturn}'),
                  const Gap(Dimensions.gapExtraLarge),
                  AggregateData(
                      boy: AppLocalizations.of(context).translate('boy'),
                      girl: AppLocalizations.of(context).translate('girl'),
                      title: AppLocalizations.of(context).translate('manglikDoshRahuketu'),
                      boydata:
                      ' ${controller.aggregateModel.response?.manglikdoshRahuketuPoints?.boy}',
                      girldata:
                      ' ${controller.aggregateModel.response?.manglikdoshRahuketuPoints?.girl}',
                      ortherdata:
                      '${controller.aggregateModel.response?.manglikdoshRahuketu}'),
                  const Gap(Dimensions.gapDefault)
                ],
              ),
            ),
          );
        } else if (controller.isAggregateLoading.isTrue) {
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
