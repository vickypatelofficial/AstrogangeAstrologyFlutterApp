import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../../../../utils/images.dart';
import '../model/data/vedic_data.dart';
import '../searchPlace/search_place_screen.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/custom_table_two_row_widget.dart';
import '../controller/panchang_controller.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';

class PanchangDetailScreenBackup extends StatelessWidget {
  PanchangDetailScreenBackup({super.key});

  final _formKey = GlobalKey<FormState>();
  final PanchangController controller = Get.put(PanchangController());
  final TextEditingController _birthDateController = TextEditingController();
  final TextEditingController _birthPlaceController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    KundliData data = Get.arguments;
    controller.getPanchang(data);
    return SafeArea(
      child: CustomSafeArea(
        child: Scaffold(
        appBar: CustomAppBar(title: AppLocalizations.of(context).translate('panchang')),
        body: SingleChildScrollView(
          child: Obx(
                () {
              if (controller.isPanchangLoading.value) {
                return ListView.builder(
                  itemCount: 10,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return const SimmerListView();
                  },
                );
              } else if (controller.panchangModel.status == 200) {
                return  Padding(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  child: Column(
                    children: [
                      //Timer
                      Obx(() => CustomTextMedium(
                        controller.currentTime.value,
                        fontSize: 42,
                      )),

                      Container(
                        color: AppColors.colorPrimaryDark,
                        child: Row(
                          children: [
                            Expanded(child: Column(
                              children: [
                                CustomTextMedium(
                                  "TITHI",
                                  textAlign: TextAlign.center,
                                  color: AppColors.white,
                                  fontSize: Dimensions.fontSizeLarge,
                                ),
                                CustomTextRegular(
                                  "${controller.panchangModel.response?.tithi?.number}",
                                  textAlign: TextAlign.center,
                                  color: AppColors.white,
                                  fontSize: 40,
                                ),
                                CustomTextMedium(
                                  "${controller.panchangModel.response?.tithi?.name}",
                                  textAlign: TextAlign.center,
                                  color: AppColors.white,
                                  fontSize: Dimensions.fontSizeLarge,
                                ),
                                CustomTextRegular(
                                  "Start:${controller.panchangModel.response?.tithi?.start}",
                                  textAlign: TextAlign.center,
                                  color: AppColors.white,
                                  fontSize: Dimensions.fontSizeDefault,
                                ),
                                CustomTextRegular(
                                  "End:${controller.panchangModel.response?.tithi?.end}",
                                  textAlign: TextAlign.center,
                                  color: AppColors.white,
                                  fontSize: Dimensions.fontSizeDefault,
                                ),
                              ],
                            )),
                            Expanded(child: Column(
                              children: [
                                CustomTextMedium(
                                  "${controller.panchangModel.response?.advancedDetails?.vaara}",
                                  textAlign: TextAlign.center,
                                  color: AppColors.white,
                                  fontSize: Dimensions.fontSizeExtraLarge,
                                ),

                                CustomTextRegular(
                                  "${controller.panchangModel.response?.date}",
                                  textAlign: TextAlign.center,
                                  color: AppColors.white,
                                  fontSize: Dimensions.fontSizeLarge,
                                ),
                                CustomTextRegular(
                                  "${controller.panchangModel.response?.rasi?.name}",
                                  textAlign: TextAlign.center,
                                  color: AppColors.white,
                                  fontSize: Dimensions.fontSizeLarge,
                                )
                              ],
                            ))
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          CustomTextMedium(
                            "${controller.panchangModel.response?.date}",
                            textAlign: TextAlign.center,
                            color: AppColors.appThemColorColor,
                            fontSize: Dimensions.fontSizeLarge,
                          ),
                          const SizedBox(height: Dimensions.gapExtraSmall),
                          CustomTextMedium(
                            "${controller.panchangModel.response?.rasi?.name}",
                            textAlign: TextAlign.center,
                            color: AppColors.appThemColorColor,
                            fontSize: Dimensions.fontSizeLarge,
                          ),
                          const SizedBox(height: Dimensions.gapExtraSmall),
                          // start
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: AppColors.colorPrimaryLight,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.2),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 2),
                                      )
                                    ],
                                  ),

                                  child: Padding(
                                    padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(Images.panchangSun, width: 30),
                                        const Gap(Dimensions.gapDefault),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.sunRise}", fontSize: Dimensions.fontSizeSmall),
                                              CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.sunSet}", fontSize: Dimensions.fontSizeSmall),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const Gap(Dimensions.gapLarge),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: AppColors.colorPrimaryLight,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.2),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 2),
                                      )
                                    ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(Images.panchangMoon, width: 25),
                                        const Gap(Dimensions.gapDefault),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.moonRise}", fontSize: Dimensions.fontSizeSmall),
                                              CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.moonSet}", fontSize: Dimensions.fontSizeSmall),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // end
                         Gap(Dimensions.gapLarge),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.colorPrimaryLight,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.4),
                                  spreadRadius: 1,
                                  blurRadius: 2,
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      CustomTextRegular(AppLocalizations.of(context).translate('nextFullMoon')),
                                      const SizedBox(width: Dimensions.gapDefault),
                                      Expanded(
                                        child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.nextFullMoon}", fontSize: Dimensions.fontSizeSmall),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: Dimensions.gapDefault),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      CustomTextRegular(AppLocalizations.of(context).translate('nextNewMoon')),
                                      const SizedBox(width: Dimensions.gapDefault),
                                      Expanded(
                                        child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.nextNewMoon}", fontSize: Dimensions.fontSizeSmall),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: Dimensions.gapDefault),
                                  Container(
                                    decoration: const BoxDecoration(
                                      border: Border(
                                        top: BorderSide(color: AppColors.appThemColorColor, width: 0.5),
                                        bottom: BorderSide(color: AppColors.appThemColorColor, width: 0.5),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        const SizedBox(height: Dimensions.gapExtraSmall),
                                        CustomTextMedium(
                                          AppLocalizations.of(context).translate('abhijitMuhurta'),
                                        ),
                                        const Gap(5),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CustomTextRegular(AppLocalizations.of(context).translate('startMuhurta')),
                                            const SizedBox(width: Dimensions.gapSmall),
                                            Expanded(child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.abhijitMuhurta?.start}", fontSize: Dimensions.fontSizeSmall)),
                                          ],
                                        ),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CustomTextRegular(AppLocalizations.of(context).translate('endMuhurta')),
                                            const SizedBox(width: Dimensions.gapSmall),
                                            Expanded(child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.abhijitMuhurta?.end}", fontSize: Dimensions.fontSizeSmall)),
                                          ],
                                        ),
                                        const SizedBox(height: Dimensions.gapExtraSmall),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: Dimensions.gapDefault),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      CustomTextRegular(AppLocalizations.of(context).translate('vaara')),
                                      const SizedBox(width: Dimensions.gapSizeFifty),
                                      Expanded(
                                        child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.vaara}", fontSize: Dimensions.fontSizeSmall),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      CustomTextRegular(AppLocalizations.of(context).translate('dishaShool')),
                                      const SizedBox(width: Dimensions.gapLarge),
                                      Expanded(
                                        child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.dishaShool}", fontSize: Dimensions.fontSizeSmall),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      CustomTextRegular(AppLocalizations.of(context).translate('rahukaal')),
                                      const SizedBox(width: Dimensions.gapOverLarge),
                                      Expanded(
                                        child: CustomTextRegular("${controller.panchangModel.response?.rahukaal}", fontSize: Dimensions.fontSizeSmall),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      CustomTextRegular(AppLocalizations.of(context).translate('gulika')),
                                      const SizedBox(width: Dimensions.gapSizeFifty),
                                      Expanded(
                                        child: CustomTextRegular("${controller.panchangModel.response?.gulika}", fontSize: Dimensions.fontSizeSmall),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      CustomTextRegular(AppLocalizations.of(context).translate('yamakanto')),
                                      const SizedBox(width: Dimensions.gapLarge),
                                      Expanded(
                                        child: CustomTextRegular("${controller.panchangModel.response?.yamakanta}", fontSize: Dimensions.fontSizeSmall),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const Gap(Dimensions.gapDefault),
                      // code by sunil
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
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
                          ),
                          child: Column(
                            children: [
                              CustomTableTwoRowWidget(
                                  title: AppLocalizations.of(context).translate('sakaSamvaatName'),
                                  data: "${controller.panchangModel.response?.advancedDetails?.years?.sakaSamvaatName}",
                                  color: AppColors.colorPrimaryLight
                              ),
                              CustomTableTwoRowWidget(
                                  title: AppLocalizations.of(context).translate('ayana'),
                                  data: "${controller.panchangModel.response?.advancedDetails?.masa?.ayana}",
                                  color: AppColors.colorTableRow
                              ),
                              CustomTableTwoRowWidget(
                                  title: AppLocalizations.of(context).translate('ritu'),
                                  data: "${controller.panchangModel.response?.advancedDetails?.masa?.ritu}",
                                  color: AppColors.colorPrimaryLight
                              ),
                              CustomTableTwoRowWidget(
                                  title: AppLocalizations.of(context).translate('adhikMaasa'),
                                  data: "${controller.panchangModel.response?.advancedDetails?.masa?.adhikMaasa}",
                                  color: AppColors.colorTableRow
                              ),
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

                            ],
                          ),
                        ),
                      ),

                      const Gap(Dimensions.gapDefault),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomTextMedium(AppLocalizations.of(context).translate('tithi'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                                title: AppLocalizations.of(context).translate('tithi'),
                                data: "${controller.panchangModel.response?.tithi?.name}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('tithiNumber'),
                                data: "${controller.panchangModel.response?.tithi?.number}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nextTithi'),
                                data: "${controller.panchangModel.response?.tithi?.nextTithi}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('tithiType'),
                                data: "${controller.panchangModel.response?.tithi?.type}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('tithiDiety'),
                                data: "${controller.panchangModel.response?.tithi?.diety}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('tithiStart'),
                                data: "${controller.panchangModel.response?.tithi?.start}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('tithiEnd'),
                                data: "${controller.panchangModel.response?.tithi?.end}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('tithiMeaning'),
                                data: "${controller.panchangModel.response?.tithi?.meaning}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title:AppLocalizations.of(context).translate('tithiSpecial'),
                                data: "${controller.panchangModel.response?.tithi?.special}",
                                color: AppColors.colorPrimaryLight
                            ),

                          ],
                        ),
                      ),
                      const Gap(Dimensions.gapDefault),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomTextMedium(AppLocalizations.of(context).translate('masa'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                                title: AppLocalizations.of(context).translate('amantaName'),
                                data: "${controller.panchangModel.response?.advancedDetails?.masa?.amantaName}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('alternateAmantaName'),
                                data: "${controller.panchangModel.response?.advancedDetails?.masa?.alternateAmantaName}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('adhikMaasa'),
                                data: "${controller.panchangModel.response?.advancedDetails?.masa?.adhikMaasa}",
                                color: AppColors.colorPrimaryLight
                            ),

                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('ayana'),
                                data: "${controller.panchangModel.response?.advancedDetails?.masa?.ayana}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('moonPhase'),
                                data: "${controller.panchangModel.response?.advancedDetails?.masa?.moonPhase}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('paksha'),
                                data: "${controller.panchangModel.response?.advancedDetails?.masa?.paksha}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('ritu'),
                                data: "${controller.panchangModel.response?.advancedDetails?.masa?.ritu}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('rituTamil'),
                                data: "${controller.panchangModel.response?.advancedDetails?.masa?.rituTamil}",
                                color: AppColors.colorPrimaryLight
                            ),

                          ],
                        ),
                      ),
                      const Gap(Dimensions.gapDefault),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomTextMedium(AppLocalizations.of(context).translate('nakshatra'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                                title: AppLocalizations.of(context).translate('nakshatra'),
                                data: "${controller.panchangModel.response?.nakshatra?.name}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nakshatraLord'),
                                data: "${controller.panchangModel.response?.nakshatra?.lord}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nakshatraDiety'),
                                data: "${controller.panchangModel.response?.nakshatra?.diety}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nakshatraStartTime'),
                                data: "${controller.panchangModel.response?.nakshatra?.start}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nakshatraEndTime'),
                                data: "${controller.panchangModel.response?.nakshatra?.end}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nextNakshatra'),
                                data: "${controller.panchangModel.response?.nakshatra?.nextNakshatra}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nakshatraNumber'),
                                data: "${controller.panchangModel.response?.nakshatra?.number}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nakshatraMeaning'),
                                data: "${controller.panchangModel.response?.nakshatra?.meaning}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nakshatraSpecial'),
                                data: "${controller.panchangModel.response?.nakshatra?.special}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nakshatraSummary'),
                                data: "${controller.panchangModel.response?.nakshatra?.summary}",
                                color: AppColors.colorTableRow
                            ),

                          ],
                        ),
                      ),
                      const Gap(Dimensions.gapDefault),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomTextMedium(AppLocalizations.of(context).translate('years'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                                title: AppLocalizations.of(context).translate('kali'),
                                data: "${controller.panchangModel.response?.advancedDetails?.years?.kali}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('saka'),
                                data: "${controller.panchangModel.response?.advancedDetails?.years?.saka}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('vikramSamvaat'),
                                data: "${controller.panchangModel.response?.advancedDetails?.years?.vikramSamvaat}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('kaliSamvaatNumber'),
                                data: "${controller.panchangModel.response?.advancedDetails?.years?.kaliSamvaatNumber}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('kaliSamvaatName'),
                                data: "${controller.panchangModel.response?.advancedDetails?.years?.kaliSamvaatName}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('vikramSamvaatNumber'),
                                data: "${controller.panchangModel.response?.advancedDetails?.years?.vikramSamvaatNumber}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('vikramSamvaatName'),
                                data: "${controller.panchangModel.response?.advancedDetails?.years?.vikramSamvaatName}",
                                color: AppColors.colorPrimaryLight
                            ),

                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('sakaSamvaatNumber'),
                                data: "${controller.panchangModel.response?.advancedDetails?.years?.sakaSamvaatNumber}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('sakaSamvaatName'),
                                data: "${controller.panchangModel.response?.advancedDetails?.years?.sakaSamvaatName}",
                                color: AppColors.colorPrimaryLight
                            ),
                          ],
                        ),
                      ),
                      const Gap(Dimensions.gapDefault),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomTextMedium(AppLocalizations.of(context).translate('yoga'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                                title: AppLocalizations.of(context).translate('yoga'),
                                data: "${controller.panchangModel.response?.yoga?.name}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('yogaNumber'),
                                data: "${controller.panchangModel.response?.yoga?.number}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('yogaStartTime'),
                                data: "${controller.panchangModel.response?.yoga?.start}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('yogaEndTime'),
                                data: "${controller.panchangModel.response?.yoga?.end}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('nextYoga'),
                                data: "${controller.panchangModel.response?.yoga?.nextYoga}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('yogaMeaning'),
                                data: "${controller.panchangModel.response?.yoga?.meaning}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('yogaSpecial'),
                                data: "${controller.panchangModel.response?.yoga?.special}",
                                color: AppColors.colorPrimaryLight
                            ),
                          ],
                        ),
                      ),
                      const Gap(Dimensions.gapDefault),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomTextMedium(AppLocalizations.of(context).translate('karana'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                                title: AppLocalizations.of(context).translate('karana'),
                                data: "${controller.panchangModel.response?.karana?.name}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('karanaNumber'),
                                data: "${controller.panchangModel.response?.karana?.number}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('karanaLord'),
                                data: "${controller.panchangModel.response?.karana?.lord}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('karanaType'),
                                data: "${controller.panchangModel.response?.karana?.type}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('karanaDiety'),
                                data: "${controller.panchangModel.response?.karana?.diety}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('karanaStartTime'),
                                data: "${controller.panchangModel.response?.karana?.start}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('karanaEndTime'),
                                data: "${controller.panchangModel.response?.karana?.end}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title:  AppLocalizations.of(context).translate('nextKarana'),
                                data: "${controller.panchangModel.response?.karana?.nextKarana}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('karanaSpecial'),
                                data: "${controller.panchangModel.response?.karana?.special}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('karanaNext'),
                                data: "${controller.panchangModel.response?.karana?.nextKarana}",
                                color: AppColors.colorTableRow
                            ),
                          ],
                        ),
                      ),
                      const Gap(Dimensions.gapDefault),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomTextMedium(AppLocalizations.of(context).translate('advancedDetails'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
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
                                title: AppLocalizations.of(context).translate('dayName'),
                                data: "${controller.panchangModel.response?.day?.name}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('ayanamsaName'),
                                data: "${controller.panchangModel.response?.ayanamsa?.name}",
                                color: AppColors.colorTableRow
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('moonYoginiNivas'),
                                data: "${controller.panchangModel.response?.advancedDetails?.moonYoginiNivas}",
                                color: AppColors.colorPrimaryLight
                            ),
                            CustomTableTwoRowWidget(
                                title: AppLocalizations.of(context).translate('ahargana'),
                                data: "${controller.panchangModel.response?.advancedDetails?.ahargana}",
                                color: AppColors.colorTableRow
                            ),
                          ],
                        ),
                      ),
                      const Gap(Dimensions.gapDefault)
                    ],
                  ),
                );
              } else {
                return const EmptyScreen();
              }
            },
          ),
        ),
      ),
    ));
  }
  Future<void> showDatePickerDialog(
      BuildContext context, TextEditingController textController) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('dd/MM/yyyy').format(pickedDate);
      textController.text = formattedDate;
    }
  }
}
