import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../controller/kundli_controller.dart';
import '../model/chart_menu_model.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../../../../utils/dimensions.dart';

class KundliSpecificChartScreen extends StatelessWidget {
  final KundliData data;
  final String type;
  final String name;
  KundliSpecificChartScreen(this.data,this.type, this.name, {super.key});

  final KundliController controller = Get.find();
  final List<ChartMenuModel> chartChannelList = [];

  @override
  Widget build(BuildContext context) {
    getChartChannel(context);
    controller.getCharts(
      type,
      data,
      chartChannelList[controller.chartChannelSelectedIndex.value].name,
    );
    return Container(
      color: AppColors.white,
      child: Column(
        children: [
          // // Chart types ListView
          // SizedBox(
          //   height: 55,
          //   child: ListView.builder(
          //     scrollDirection: Axis.horizontal,
          //     itemCount: chartTypesList.length,
          //     itemBuilder: (context, index) {
          //       return GestureDetector(
          //         onTap: () {
          //           controller.chartSelectedIndex.value = index;
          //           controller.getCharts(
          //             chartTypesList[index].name,
          //             data,
          //             chartChannelList[controller.chartChannelSelectedIndex.value].name,
          //           );
          //         },
          //         child: Obx(() => Container(
          //           margin: const EdgeInsets.all(Dimensions.marginSizeSmall),
          //           decoration: BoxDecoration(
          //             boxShadow: [
          //               BoxShadow(
          //                 color: Colors.grey.withOpacity(0.2),
          //                 spreadRadius: 1,
          //                 blurRadius: 1,
          //                 offset: const Offset(0, 1),
          //               )
          //             ],
          //             color: controller.chartSelectedIndex.value == index
          //                 ? AppColors.appThemColorColor
          //                 : AppColors.white,
          //             borderRadius: BorderRadius.circular(Dimensions.borderRadiusSmall),
          //             border: Border.all(
          //               width: 1,
          //               color: controller.chartSelectedIndex.value == index
          //                   ? AppColors.appThemColorColor
          //                   : AppColors.grey, // Use a different color when not selected
          //             ),
          //           ),
          //           child: Padding(
          //             padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
          //             child: Text(
          //               chartTypesList[index].title,
          //               style: TextStyle(
          //                 color: controller.chartSelectedIndex.value == index
          //                     ? AppColors.toolbarText
          //                     : AppColors.black,
          //                 fontSize: 13,
          //               ),
          //             ),
          //           ),
          //         )),
          //       );
          //     },
          //   ),
          // ),
          //
          // // Chart channel ListView
          const Gap(10),
          SizedBox(
            width: 150,
            height: 55,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: chartChannelList.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    controller.chartChannelSelectedIndex.value = index;
                    controller.getCharts(
                      type,
                      data,
                      chartChannelList[index].name,
                    );
                  },
                  child: Obx(() => Container(
                    margin: const EdgeInsets.all(Dimensions.marginSizeSmall),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 1,
                          offset: const Offset(0, 1),
                        )
                      ],
                      color: controller.chartChannelSelectedIndex.value == index
                          ? AppColors.appThemColorColor
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(Dimensions.borderRadiusSmall),
                      border: Border.all(
                        width: 1,
                        color: controller.chartChannelSelectedIndex.value == index
                            ? AppColors.appThemColorColor
                            : AppColors.grey, // Use a different color when not selected
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                      child: Text(
                        chartChannelList[index].title,
                        style: TextStyle(
                          color: controller.chartChannelSelectedIndex.value == index
                              ? AppColors.toolbarText
                              : AppColors.black,
                        ),
                      ),
                    ),
                  )),
                );
              },
            ),
          ),
          const Gap(20),
          // Chart display area
          Obx(() {
            if (controller.isChartSuccess.isTrue) {
              return Padding(
                padding: const EdgeInsets.all(6.0),
                child: SvgPicture.string(
                  controller.chartSvg.value,
                    width: Get.width, // Assuming chartSvg is a valid SVG string
                ),
              );
            } else if (controller.isChartLoading.isTrue) {
              return ListView.builder(
                itemCount: 5,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return const SimmerListView();
                },
              );
            } else {
              return const EmptyScreen();
            }
          }),
        ],
      ),
    );
  }

  void getChartChannel(BuildContext context) {
    chartChannelList.clear();
    chartChannelList.add(ChartMenuModel(AppLocalizations.of(context).translate('north'), "north"));
    chartChannelList.add(ChartMenuModel(AppLocalizations.of(context).translate('south'), "south"));
  }
}
