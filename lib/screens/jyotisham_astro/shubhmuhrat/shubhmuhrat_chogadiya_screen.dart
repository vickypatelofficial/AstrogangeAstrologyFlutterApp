import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../utils/app_strings.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../controller/shubhmuhrat_conttroller.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';

class ChogadiyaScreen extends StatelessWidget {
   ChogadiyaScreen({super.key});
   ShubhmuhratController controller = Get.put(ShubhmuhratController());

  @override
  Widget build(BuildContext context) {
    controller.getChoghadiya();
    return  CustomSafeArea(
        child: Scaffold(
      body: SingleChildScrollView(
        child: Obx(
              () {
            if (controller.isChoghadiyaSuccess.isTrue) {
              return  Column(
                children: [
                  const Gap(Dimensions.gapDefault),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(topRight: Radius.circular(20),bottomRight: Radius.circular(20)),
                          color: AppColors.appThemColorColor
                        ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: Dimensions.paddingSizeExtraLarge,top: Dimensions.paddingSizeExtraSmall,bottom: Dimensions.paddingSizeExtraSmall,right: Dimensions.paddingSizeOverLarge),
                            child: CustomTextMedium(AppStrings.day.tr,color: AppColors.toolbarText,fontSize: Dimensions.fontSizeLarge,),
                          )
                      ),
                    ],
                  ),
                   const Gap(Dimensions.gapDefault),
                  Padding(
                    padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                    child: ListView.builder(
                      itemCount: controller.choghadiyaModel.response?.day?.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15.0),
                          child: Container(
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
                              borderRadius: BorderRadius.circular(Dimensions.borderRadiusDefault), // Adjust the radius as needed
                              border: Border.all(
                                color: AppColors.appThemColorColor,
                                width: 1, // Adjust the border width as needed
                              ),
                            ),
                            child:  Padding(
                              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(child: CustomTextMedium(controller.choghadiyaModel.response!.day![index].muhurat.toString(),fontSize: Dimensions.fontSizeExtraLarge,color: AppColors.colorPrimaryDark)),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.colorPrimaryVariant,
                                          borderRadius: BorderRadius.circular(Dimensions.borderRadiusLarge), // Adjust the radius as needed
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(top:Dimensions.paddingSizeOverSmall,bottom: Dimensions.paddingSizeOverSmall,right: Dimensions.paddingSizeSmall,left:Dimensions.paddingSizeOverSmall),
                                          child: CustomTextMedium(controller.choghadiyaModel.response!.day![index].type.toString(),color: AppColors.toolbarText,),
                                        ),
                                      )

                                    ],
                                  ),
                                  const Gap(Dimensions.gapDefault),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CustomTextMedium(AppStrings.startDate.tr,color: AppColors.appThemColorColor,),
                                            CustomTextRegular(controller.choghadiyaModel.response!.day![index].start.toString()),

                                          ],
                                        ),
                                      ),
                                      const Gap(Dimensions.gapDefault),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CustomTextMedium(AppStrings.endDate.tr,color: AppColors.appThemColorColor),
                                            CustomTextRegular(controller.choghadiyaModel.response!.day![index].end.toString()),
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                          decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(topRight: Radius.circular(20),bottomRight: Radius.circular(20)),
                              color: AppColors.appThemColorColor
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: Dimensions.paddingSizeExtraLarge,top: Dimensions.paddingSizeExtraSmall,bottom: Dimensions.paddingSizeExtraSmall,right: Dimensions.paddingSizeOverLarge),
                            child: CustomTextMedium(AppStrings.night.tr,color: AppColors.toolbarText,fontSize: Dimensions.fontSizeLarge,),
                          )
                      ),                    ],
                  ),
                  const Gap(Dimensions.gapDefault),
                  Padding(
                    padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                    child: ListView.builder(
                        itemCount: controller.choghadiyaModel.response?.night?.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              Column(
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
                                      color: AppColors.colorPrimaryLight,
                                      borderRadius: BorderRadius.circular(Dimensions.borderRadiusDefault), // Adjust the radius as needed
                                      border: Border.all(
                                        color: AppColors.colorPrimaryVariant,
                                        width: 1, // Adjust the border width as needed
                                      ),
                                    ),
                                    child:  Padding(
                                      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(child: CustomTextMedium(controller.choghadiyaModel.response!.night![index].muhurat.toString(),fontSize: Dimensions.fontSizeLarge,color: AppColors.colorPrimaryDark,)),
                                              Container(
                                                decoration: BoxDecoration(
                                                  color: AppColors.colorPrimaryVariant,
                                                  borderRadius: BorderRadius.circular(Dimensions.borderRadiusLarge), // Adjust the radius as needed
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.only(top:Dimensions.paddingSizeOverSmall,bottom: Dimensions.paddingSizeOverSmall,right: Dimensions.paddingSizeSmall,left:Dimensions.paddingSizeOverSmall),
                                                  child: CustomTextMedium(controller.choghadiyaModel.response!.night![index].type.toString(),color: AppColors.toolbarText,),
                                                ),
                                              )
                                            ],
                                          ),
                                          const Gap(Dimensions.gapDefault),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    CustomTextMedium("Start Date",color: AppColors.appThemColorColor),
                                                    CustomTextRegular(controller.choghadiyaModel.response!.night![index].start.toString()),

                                                  ],
                                                ),
                                              ),
                                              const Gap(Dimensions.gapDefault),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    CustomTextMedium("End Date",color: AppColors.appThemColorColor,),
                                                    CustomTextRegular(controller.choghadiyaModel.response!.night![index].end.toString()),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              const Gap(Dimensions.gapLarge),
                            ],
                          );
                        }
                    ),
                  ),
                ],
              );
            } else if (controller.isChoghadiyaLoading.isTrue) {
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
      ),
    ));
  }
}
