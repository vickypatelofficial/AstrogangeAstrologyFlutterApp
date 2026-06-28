import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../controller/kundli_controller.dart';
import '../model/data/vedic_data.dart';
import '../widget/current_mahadasha_widget.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';

class KundliDashaScreen extends StatelessWidget {
  final KundliData data;

  KundliDashaScreen(this.data, {super.key});

  final KundliController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    controller.getMahaDasha(data);
    return CustomSafeArea(
        child: Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Gap(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Obx(() => GestureDetector(
                      onTap: () {
                        controller.dashaSelectedType.value =
                            "Current Mahadasha";
                        controller.getMahaDasha(data);
                      },
                      child: Container(
                        margin:
                            const EdgeInsets.all(Dimensions.marginSizeSmall),
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 1,
                                offset: const Offset(0, 1),
                              )
                            ],
                            color: controller.dashaSelectedType.value ==
                                    "Current Mahadasha"
                                ? AppColors.appThemColorColor
                                : AppColors.white,
                            borderRadius: BorderRadius.circular(
                                Dimensions.borderRadiusSmall),
                            border: Border.all(
                                width: 1, color: AppColors.appThemColorColor)),
                        child: Padding(
                          padding: const EdgeInsets.all(
                              Dimensions.paddingSizeExtraSmall),
                          child: CustomTextRegular(
                            "Current Mahadasha",
                            color: controller.dashaSelectedType.value ==
                                    "Current Mahadasha"
                                ? AppColors
                                    .toolbarText // Set text color to white when selected
                                : AppColors.black,
                          ),
                        ),
                      ),
                    )),
                Obx(() => GestureDetector(
                      onTap: () {
                        controller.dashaSelectedType.value =
                            "Current Mahadasha Full";
                        // controller.getSpecificDasha(
                        //     data, "", "", "", "", "mahadasha");
                         controller.getCurrentMahaDashaFull(data);
                      },
                      child: Container(
                        margin:
                            const EdgeInsets.all(Dimensions.marginSizeSmall),
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 1,
                                offset: const Offset(0, 1),
                              )
                            ],
                            color: controller.dashaSelectedType.value ==
                                    "Current Mahadasha Full"
                                ? AppColors.appThemColorColor
                                : AppColors.white,
                            borderRadius: BorderRadius.circular(
                                Dimensions.borderRadiusSmall),
                            border: Border.all(
                                width: 1, color: AppColors.appThemColorColor)),
                        child: Padding(
                          padding: const EdgeInsets.all(
                              Dimensions.paddingSizeExtraSmall),
                          child: CustomTextRegular(
                            "Current Mahadasha Full",
                            color: controller.dashaSelectedType.value ==
                                    "Current Mahadasha Full"
                                ? AppColors
                                    .toolbarText // Set text color to white when selected
                                : AppColors.black,
                            // Set text color to black when not selected
                          ),
                        ),
                      ),
                    )),
              ],
            ),
            const Gap(5),
            Obx(
              () {
                if (controller.isDashaSuccess.isTrue) {
                  return controller.dashaSelectedType.value ==
                          "Current Mahadasha"
                      ? _widgetMahadasha(context)
                      : _widgetMahadashaFull(context);
                } else if (controller.isDashaLoading.value) {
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
            ),
          ],
        ),
      ),
    ));
  }

  Widget _widgetMahadasha(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      child: Column(
        children: [
          const Gap(Dimensions.gapDefault),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.appThemColorColor,
                width: 1.0,
              ),
              color: AppColors.colorPrimaryLight,
              borderRadius: const BorderRadius.all(
                Radius.circular(Dimensions.borderRadiusDefault),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomTextMedium(
                    AppLocalizations.of(context).translate('currentMahadasha'),
                    fontSize: Dimensions.fontSizeLarge,
                  ),
                  const Gap(Dimensions.gapExtraOverLarge),
                ],
              ),
            ),
          ),
          const Gap(Dimensions.gapDefault),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomTextRegular(
                AppLocalizations.of(context).translate('mahadashaa'),
              ),
            ],
          ),
          CurrentMahadasha(
            name: "${controller.mahadashaModel.response?.mahadasha?.name}",
            start: "${controller.mahadashaModel.response?.mahadasha?.start}",
            end: "${controller.mahadashaModel.response?.mahadasha?.end}",
          ),
          const Gap(Dimensions.gapDefault),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomTextRegular(
                AppLocalizations.of(context).translate('antardasha'),
              ),
            ],
          ),
          const Gap(Dimensions.gapExtraExtraSmall),
          CurrentMahadasha(
            name: "${controller.mahadashaModel.response?.antardasha?.name}",
            start: "${controller.mahadashaModel.response?.antardasha?.start}",
            end: "${controller.mahadashaModel.response?.antardasha?.end}",
          ),
          const Gap(Dimensions.gapDefault),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomTextRegular(
                AppLocalizations.of(context).translate('paryantardasha'),
              ),
            ],
          ),
          CurrentMahadasha(
            name: "${controller.mahadashaModel.response?.paryantardasha?.name}",
            start:
                "${controller.mahadashaModel.response?.paryantardasha?.start}",
            end: "${controller.mahadashaModel.response?.paryantardasha?.end}",
          ),
          const Gap(Dimensions.gapDefault),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomTextRegular(
                AppLocalizations.of(context).translate('shookshamadasha'),
              ),
            ],
          ),
          CurrentMahadasha(
            name:
                "${controller.mahadashaModel.response?.shookshamadasha?.name}",
            start:
                "${controller.mahadashaModel.response?.shookshamadasha?.start}",
            end: "${controller.mahadashaModel.response?.shookshamadasha?.end}",
          ),
          const Gap(Dimensions.gapDefault),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomTextRegular(
                AppLocalizations.of(context).translate('pranadasha'),
              ),
            ],
          ),
          CurrentMahadasha(
            name: "${controller.mahadashaModel.response?.pranadasha?.name}",
            start: "${controller.mahadashaModel.response?.pranadasha?.start}",
            end: "${controller.mahadashaModel.response?.pranadasha?.end}",
          ),
          const Gap(Dimensions.gapDefault),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomTextMedium(
                AppLocalizations.of(context).translate('orderDashas'),
                color: AppColors.black1,
                fontSize: Dimensions.fontSizeLarge,
              ),
            ],
          ),
          const Gap(Dimensions.gapDefault),
          CurrentMahadasha(
            name:
                "${controller.mahadashaModel.response?.orderOfDashas?.major?.name}",
            start:
                "${controller.mahadashaModel.response?.orderOfDashas?.major?.start}",
            end:
                "${controller.mahadashaModel.response?.orderOfDashas?.major?.end}",
          ),
          const Gap(Dimensions.gapDefault),
          CurrentMahadasha(
            name:
                "${controller.mahadashaModel.response?.orderOfDashas?.minor?.name}",
            start:
                "${controller.mahadashaModel.response?.orderOfDashas?.minor?.start}",
            end:
                "${controller.mahadashaModel.response?.orderOfDashas?.minor?.end}",
          ),
          const Gap(Dimensions.gapDefault),
          CurrentMahadasha(
            name:
                "${controller.mahadashaModel.response?.orderOfDashas?.subMinor?.name}",
            start:
                "${controller.mahadashaModel.response?.orderOfDashas?.subMinor?.start}",
            end:
                "${controller.mahadashaModel.response?.orderOfDashas?.subMinor?.end}",
          ),
          const Gap(Dimensions.gapDefault),
          CurrentMahadasha(
            name:
                "${controller.mahadashaModel.response?.orderOfDashas?.subSubMinor?.name}",
            start:
                "${controller.mahadashaModel.response?.orderOfDashas?.subSubMinor?.start}",
            end:
                "${controller.mahadashaModel.response?.orderOfDashas?.subSubMinor?.end}",
          ),
        ],
      ),
    );
  }

  // Widget _widgetMahadashaFull(BuildContext context) {
  //   String show = "mahadasha";
  //   String? selectedMahadasha;
  //   String? selecteAntardasha;
  //   String? selecteParyantardasha;
  //   String? selecteShookshamadasha;
  //   // controller.getSpecificDasha(data, "", "", "", "", show);
  //   return Obx(
  //         () {
  //       if (controller.isMahaDashaLoading.value) {
  //         return const Center(child: CircularProgressIndicator());
  //       }
  //       else if (controller.mahadashaSuccess.value) {
  //         return Visibility(
  //           visible: show == "mahadasha",
  //           child: Padding(
  //             padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
  //             child: Column(
  //               children: [
  //                 const Gap(15),
  //                 Container(
  //                   decoration: BoxDecoration(
  //                     border: Border.all(
  //                       color: AppColors.appThemColorColor,
  //                       width: 1.0,
  //                     ),
  //                     color: AppColors.colorPrimaryLight,
  //                     borderRadius: const BorderRadius.all(
  //                       Radius.circular(Dimensions.borderRadiusDefault),
  //                     ),
  //                   ),
  //                   child: Padding(
  //                     padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
  //                     child: Row(
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       children: [
  //                         CustomTextMedium(
  //                           AppLocalizations.of(context).translate('mahadashaa'),
  //                           fontSize: Dimensions.fontSizeLarge,
  //                         ),
  //                         const Gap(Dimensions.gapExtraOverLarge),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //                 const Gap(Dimensions.gapDefault),
  //                 ListView.builder(
  //                   shrinkWrap: true,
  //                   physics: const BouncingScrollPhysics(),
  //                   itemCount:
  //                   controller.dashaMahadasha.response!.mahadasha?.length,
  //                   itemBuilder: (BuildContext context, int index) {
  //                     return Padding(
  //                       padding:
  //                       const EdgeInsets.only(top:  Dimensions.paddingSizeDefault),
  //                       child: GestureDetector(
  //                         onTap: () {
  //                           selectedMahadasha = controller
  //                               .dashaMahadasha.response!.mahadasha![index].name
  //                               .toString();
  //                           show = "antardasha";
  //                           controller.getSpecificDasha(
  //                               data,
  //                               selectedMahadasha,
  //                               "",
  //                               "",
  //                               "",
  //                               show);
  //                         },
  //
  //                         child:CurrentMahadasha(
  //                           name: controller.dashaMahadasha.response!.mahadasha![index].name.toString(),
  //                           start: controller.dashaMahadasha.response!.mahadasha![index].start.toString(),
  //                           end: controller.dashaMahadasha.response!.mahadasha![index].end.toString(),
  //                         ) ,
  //                       ),
  //                     );
  //                   },
  //                 )
  //               ],
  //             ),
  //           ),
  //         );
  //       }
  //       else if (controller.antardashaSuccess.value) {
  //         return Visibility(
  //           visible: show == "antardasha",
  //           child: Padding(
  //             padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
  //             child: Column(
  //               children: [
  //                 const Gap(15),
  //                 Container(
  //                   decoration: BoxDecoration(
  //                     border: Border.all(
  //                       color: AppColors.appThemColorColor,
  //                       width: 1.0,
  //                     ),
  //                     color: AppColors.colorPrimaryLight,
  //                     borderRadius: const BorderRadius.all(
  //                       Radius.circular(Dimensions.borderRadiusDefault),
  //                     ),
  //                   ),
  //                   child: Padding(
  //                     padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
  //                     child: Row(
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       children: [
  //                         CustomTextMedium(
  //                           AppLocalizations.of(context).translate('antardasha'),
  //                           fontSize: Dimensions.fontSizeLarge,
  //                         ),
  //                         const Gap(Dimensions.gapExtraOverLarge),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //                 const Gap(Dimensions.gapDefault),
  //                 ListView.builder(
  //                   shrinkWrap: true,
  //                   physics: const BouncingScrollPhysics(),
  //                   itemCount:
  //                   controller.dashaAntardasha.response!.antardasha?.length,
  //                   itemBuilder: (BuildContext context, int index) {
  //                     return Padding(
  //                       padding: const EdgeInsets.only(top:  Dimensions.paddingSizeSmall),
  //                       child: GestureDetector(
  //                         onTap: () {
  //                           selecteAntardasha = controller.dashaAntardasha
  //                               .response!.antardasha![index].name
  //                               .toString();
  //                           show = "paryatnadasha";
  //                           controller.getSpecificDasha(data, selectedMahadasha,
  //                               selecteAntardasha, "", "", show);
  //                         },
  //                         child:CurrentMahadasha(
  //                           name: controller.dashaAntardasha.response!.antardasha![index].name.toString(),
  //                           start:  controller.dashaAntardasha.response!.antardasha![index].start.toString(),
  //                           end: controller.dashaAntardasha.response!.antardasha![index].end.toString(),
  //                         ),
  //
  //                       ),
  //                     );
  //                   },
  //                 )
  //               ],
  //             ),
  //           ),
  //         );
  //       }
  //       else if (controller.paryantardashaSuccess.value) {
  //         return Visibility(
  //           visible: show == "paryatnadasha",
  //           child: Padding(
  //             padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
  //             child: Column(
  //               children: [
  //                 const Gap(15),
  //                 Container(
  //                   decoration: BoxDecoration(
  //                     border: Border.all(
  //                       color: AppColors.appThemColorColor,
  //                       width: 1.0,
  //                     ),
  //                     color: AppColors.colorPrimaryLight,
  //                     borderRadius: const BorderRadius.all(
  //                       Radius.circular(Dimensions.borderRadiusDefault),
  //                     ),
  //                   ),
  //                   child: Padding(
  //                     padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
  //                     child: Row(
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       children: [
  //                         CustomTextMedium(
  //                           AppLocalizations.of(context).translate('paryantardasha'),
  //                           fontSize: Dimensions.fontSizeLarge,
  //                         ),
  //                         const Gap(Dimensions.gapExtraOverLarge),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //                 const Gap(Dimensions.gapDefault),
  //                 ListView.builder(
  //                   shrinkWrap: true,
  //                   physics: const BouncingScrollPhysics(),
  //                   itemCount:
  //                   controller.dashaParyantardasha.response!.paryantardasha?.length,
  //                   itemBuilder: (BuildContext context, int index) {
  //                     return Padding(
  //                       padding:
  //                       const EdgeInsets.only(top:  Dimensions.paddingSizeSmall),
  //                       child: GestureDetector(
  //                         onTap: () {
  //                           selecteParyantardasha = controller.dashaParyantardasha.response!.paryantardasha![index].name
  //                               .toString();
  //                           show = "shookshamadasha";
  //                           controller.getSpecificDasha(data, selectedMahadasha,
  //                               selecteAntardasha, selecteParyantardasha, "", show);
  //                         },
  //                         child:CurrentMahadasha(
  //                           name:  controller.dashaParyantardasha.response!.paryantardasha![index].name.toString(),
  //                           start: controller.dashaParyantardasha.response!.paryantardasha![index].start.toString(),
  //                           end: controller.dashaParyantardasha.response!.paryantardasha![index].end.toString(),
  //                         ),
  //                       ),
  //                     );
  //                   },
  //                 )
  //               ],
  //             ),
  //           ),
  //         );
  //       }
  //       else if (controller.shookshamadashaSuccess.value) {
  //         return Visibility(
  //           visible: show == "shookshamadasha",
  //           child: Padding(
  //             padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
  //             child: Column(
  //               children: [
  //                 const Gap(15),
  //                 Container(
  //                   decoration: BoxDecoration(
  //                     border: Border.all(
  //                       color: AppColors.appThemColorColor,
  //                       width: 1.0,
  //                     ),
  //                     color: AppColors.colorPrimaryLight,
  //                     borderRadius: const BorderRadius.all(
  //                       Radius.circular(Dimensions.borderRadiusDefault),
  //                     ),
  //                   ),
  //                   child: Padding(
  //                     padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
  //                     child: Row(
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       children: [
  //                         CustomTextMedium(
  //                           AppLocalizations.of(context).translate('shookshamadasha'),
  //                           fontSize: Dimensions.fontSizeLarge,
  //                         ),
  //                         const Gap(Dimensions.gapExtraOverLarge),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //                 const Gap(Dimensions.gapDefault),
  //                 ListView.builder(
  //                   shrinkWrap: true,
  //                   physics: const BouncingScrollPhysics(),
  //                   itemCount:
  //                   controller.dashaShookshamadasha.response!.shookshamadasha?.length,
  //                   itemBuilder: (BuildContext context, int index) {
  //                     return Padding(
  //                       padding:
  //                       const EdgeInsets.only(top: Dimensions.paddingSizeSmall),
  //                       child: GestureDetector(
  //                         onTap: () {
  //                           selecteShookshamadasha = controller.dashaShookshamadasha.response!.shookshamadasha![index].name
  //                               .toString();
  //                           show = "pranadasha";
  //                           controller.getSpecificDasha(data, selectedMahadasha,
  //                               selecteAntardasha, selecteParyantardasha, selecteShookshamadasha, show);
  //                         },
  //                         child:CurrentMahadasha(
  //                           name: controller.dashaShookshamadasha.response!.shookshamadasha![index].name.toString(),
  //                           start: controller.dashaShookshamadasha.response!.shookshamadasha![index].start.toString(),
  //                           end: controller.dashaShookshamadasha.response!.shookshamadasha![index].end.toString(),
  //                         ),
  //
  //                       ),
  //                     );
  //                   },
  //                 )
  //               ],
  //             ),
  //           ),
  //         );
  //       }
  //       else if (controller.pranadashaSuccess.value) {
  //         return Visibility(
  //           visible: show == "pranadasha",
  //           child: Padding(
  //             padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
  //             child: Column(
  //               children: [
  //                 const Gap(15),
  //                 Container(
  //                   decoration: BoxDecoration(
  //                     border: Border.all(
  //                       color: AppColors.appThemColorColor,
  //                       width: 1.0,
  //                     ),
  //                     color: AppColors.colorPrimaryLight,
  //                     borderRadius: const BorderRadius.all(
  //                       Radius.circular(Dimensions.borderRadiusDefault),
  //                     ),
  //                   ),
  //                   child: Padding(
  //                     padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
  //                     child: Row(
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       children: [
  //                         CustomTextMedium(
  //                           AppLocalizations.of(context).translate('pranadasha'),
  //                           fontSize: Dimensions.fontSizeLarge,
  //                         ),
  //                         const Gap(Dimensions.gapExtraOverLarge),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //                 const Gap(Dimensions.gapDefault),
  //                 ListView.builder(
  //                   shrinkWrap: true,
  //                   physics: const BouncingScrollPhysics(),
  //                   itemCount:
  //                   controller.dashaPranadasha.response!.pranadasha?.length,
  //                   itemBuilder: (BuildContext context, int index) {
  //                     return Padding(
  //                       padding:
  //                       const EdgeInsets.only(top: Dimensions.paddingSizeSmall),
  //
  //                       child:CurrentMahadasha(
  //                         name: controller.dashaPranadasha.response!.pranadasha![index].name.toString(),
  //                         start: controller.dashaPranadasha.response!.pranadasha![index].start.toString(),
  //                         end: controller.dashaPranadasha.response!.pranadasha![index].end.toString(),
  //                       ),
  //
  //                     );
  //                   },
  //                 )
  //               ],
  //             ),
  //           ),
  //         );
  //       }
  //       else {
  //         return Center(
  //           child: Column(
  //             children: [
  //               const Gap(100),
  //               Text(
  //                AppLocalizations.of(context).translate('noRecordFound'),
  //               )
  //             ],
  //           ),
  //         );
  //       }
  //     },
  //   );
  // }

//CurrentMahaDashaFull

  Widget _widgetMahadashaFull(BuildContext context) {
    return Obx(() {
      if (controller.isCurrentMahaDashaFullLoading.isTrue) {
        return const Center(child: CircularProgressIndicator());
      } else if (controller.isCurrentMahaDashaFullSuccess.isTrue) {
        return Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              const Gap(Dimensions.gapDefault),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.appThemColorColor,
                    width: 1.0,
                  ),
                  color: AppColors.colorPrimaryLight,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(Dimensions.borderRadiusDefault),
                  ),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomTextMedium(
                        AppStrings.currentMahadashaFull.tr,
                        fontSize: Dimensions.fontSizeLarge,
                      ),
                      const Gap(Dimensions.gapExtraOverLarge),
                    ],
                  ),
                ),
              ),
              const Gap(Dimensions.gapDefault),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextMedium(
                    AppStrings.mahadashaa,
                    color: AppColors.black1,
                    fontSize: Dimensions.fontSizeLarge,
                  ),
                ],
              ),
              const Gap(Dimensions.gapDefault),
              ListView.builder(
                  itemCount:
                      controller.mahadashafullModel.response?.mahadasha?.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          bottom: Dimensions.paddingSizeDefault),
                      child: Container(
                          // Set the width as needed
                          // Set the height as needed
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 2),
                              )
                            ],
                            border: Border.all(
                              color: AppColors.appThemColorColor,
                              width: 1.0,
                            ),
                            color: AppColors.colorPrimaryLight,
                            // Background color
                            borderRadius: const BorderRadius.all(
                              Radius.circular(Dimensions
                                  .borderRadiusDefault), // Adjust the radius as needed
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(
                                Dimensions.paddingSizeExtraSmall),
                            child: Row(
                              children: [
                                CustomTextMedium(
                                  controller.mahadashafullModel.response!
                                      .mahadasha![index].name
                                      .toString(),
                                ),
                                const Gap(Dimensions.gapExtraOverLarge),
                                Expanded(
                                  child: Column(
                                    children: [
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .mahadasha![index].start
                                            .toString(),
                                      ),
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .mahadasha![index].end
                                            .toString(),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )),
                    );
                  }),
              const Gap(Dimensions.gapExtraSmall),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextMedium(
                    AppStrings.antardasha,
                    color: AppColors.black1,
                    fontSize: Dimensions.fontSizeLarge,
                  ),
                ],
              ),
              const Gap(Dimensions.gapDefault),
              ListView.builder(
                  itemCount: controller
                      .mahadashafullModel.response?.antardasha?.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          bottom: Dimensions.paddingSizeDefault),
                      child: Container(
                          // Set the width as needed
                          // Set the height as needed
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 2),
                              )
                            ],
                            border: Border.all(
                              color: AppColors.appThemColorColor,
                              width: 1.0,
                            ),
                            color: AppColors.colorPrimaryLight,
                            // Background color
                            borderRadius: const BorderRadius.all(
                              Radius.circular(Dimensions
                                  .borderRadiusDefault), // Adjust the radius as needed
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(
                                Dimensions.paddingSizeExtraSmall),
                            child: Row(
                              children: [
                                CustomTextMedium(
                                  controller.mahadashafullModel.response!
                                      .antardasha![index].name
                                      .toString(),
                                ),
                                const Gap(Dimensions.gapExtraOverLarge),
                                Expanded(
                                  child: Column(
                                    children: [
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .antardasha![index].start
                                            .toString(),
                                      ),
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .antardasha![index].end
                                            .toString(),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )),
                    );
                  }),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextMedium(
                    AppStrings.paryantardasha,
                    color: AppColors.black1,
                    fontSize: Dimensions.fontSizeLarge,
                  ),
                ],
              ),
              const Gap(Dimensions.gapDefault),
              ListView.builder(
                  itemCount: controller
                      .mahadashafullModel.response?.paryantardasha?.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          bottom: Dimensions.paddingSizeDefault),
                      child: Container(
                          // Set the width as needed
                          // Set the height as needed
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 2),
                              )
                            ],
                            border: Border.all(
                              color: AppColors.appThemColorColor,
                              width: 1.0,
                            ),
                            color: AppColors.colorPrimaryLight,
                            // Background color
                            borderRadius: const BorderRadius.all(
                              Radius.circular(Dimensions
                                  .borderRadiusDefault), // Adjust the radius as needed
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(
                                Dimensions.paddingSizeExtraSmall),
                            child: Row(
                              children: [
                                CustomTextMedium(
                                  controller.mahadashafullModel.response!
                                      .paryantardasha![index].name
                                      .toString(),
                                ),
                                const Gap(Dimensions.gapExtraOverLarge),
                                Expanded(
                                  child: Column(
                                    children: [
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .paryantardasha![index].start
                                            .toString(),
                                      ),
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .paryantardasha![index].end
                                            .toString(),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )),
                    );
                  }),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextMedium(
                    AppStrings.shookshamadasha,
                    color: AppColors.black1,
                    fontSize: Dimensions.fontSizeLarge,
                  ),
                ],
              ),
              const Gap(Dimensions.gapDefault),
              ListView.builder(
                  itemCount: controller
                      .mahadashafullModel.response?.shookshamadasha?.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          bottom: Dimensions.paddingSizeDefault),
                      child: Container(
                          // Set the width as needed
                          // Set the height as needed
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 2),
                              )
                            ],
                            border: Border.all(
                              color: AppColors.appThemColorColor,
                              width: 1.0,
                            ),
                            color: AppColors.colorPrimaryLight,
                            // Background color
                            borderRadius: const BorderRadius.all(
                              Radius.circular(Dimensions
                                  .borderRadiusDefault), // Adjust the radius as needed
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(
                                Dimensions.paddingSizeExtraSmall),
                            child: Row(
                              children: [
                                CustomTextMedium(
                                  controller.mahadashafullModel.response!
                                      .shookshamadasha![index].name
                                      .toString(),
                                ),
                                const Gap(Dimensions.gapExtraOverLarge),
                                Expanded(
                                  child: Column(
                                    children: [
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .shookshamadasha![index].start
                                            .toString(),
                                      ),
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .shookshamadasha![index].end
                                            .toString(),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )),
                    );
                  }),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomTextMedium(
                    AppStrings.pranadasha,
                    color: AppColors.black1,
                    fontSize: Dimensions.fontSizeLarge,
                  ),
                ],
              ),
              const Gap(Dimensions.gapDefault),
              ListView.builder(
                  itemCount: controller
                      .mahadashafullModel.response?.pranadasha?.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          bottom: Dimensions.paddingSizeDefault),
                      child: Container(
                          // Set the width as needed
                          // Set the height as needed
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 2),
                              )
                            ],
                            border: Border.all(
                              color: AppColors.appThemColorColor,
                              width: 1.0,
                            ),
                            color: AppColors.colorPrimaryLight,
                            // Background color
                            borderRadius: const BorderRadius.all(
                              Radius.circular(Dimensions
                                  .borderRadiusDefault), // Adjust the radius as needed
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(
                                Dimensions.paddingSizeExtraSmall),
                            child: Row(
                              children: [
                                CustomTextMedium(
                                  controller.mahadashafullModel.response!
                                      .pranadasha![index].name
                                      .toString(),
                                ),
                                const Gap(Dimensions.gapExtraOverLarge),
                                Expanded(
                                  child: Column(
                                    children: [
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .pranadasha![index].start
                                            .toString(),
                                      ),
                                      CustomTextRegular(
                                        controller.mahadashafullModel.response!
                                            .pranadasha![index].end
                                            .toString(),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )),
                    );
                  }),
            ],
          ),
        );
      } else {
        return const EmptyScreen();
      }
    });
  }
}
