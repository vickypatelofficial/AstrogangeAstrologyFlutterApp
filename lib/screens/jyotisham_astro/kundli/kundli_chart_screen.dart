import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:get/get.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../controller/kundli_controller.dart';
import '../model/chart_menu_model.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/simmer/simmer_list_view.dart';

class KundliChartScreen extends StatelessWidget {
  final KundliData data;

  KundliChartScreen(this.data, {super.key});

  final KundliController controller = Get.find();
  final List<ChartMenuModel> chartTypesList = [];
  final List<ChartMenuModel> chartChannelList = [];

  @override
  Widget build(BuildContext context) {
    // Populate the lists
    getChartTypes(context);
    getChartChannel(context);

    // Ensure the lists are not empty before accessing their elements
    if (chartTypesList.isNotEmpty && chartChannelList.isNotEmpty) {
      // Set initial selection
      controller.chartSelectedIndex.value = 0;
      controller.chartChannelSelectedIndex.value = 0;
      // Fetch the initial chart
      controller.getCharts(
        chartTypesList[0].name,
        data,
        chartChannelList[0].name,
      );
    }

    return Container(
      color: AppColors.white,
      child: Column(
        children: [
          // Chart types ListView
          SizedBox(
            height: 55,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: chartTypesList.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    controller.chartSelectedIndex.value = index;
                    controller.getCharts(
                      chartTypesList[index].name,
                      data,
                      chartChannelList[controller.chartChannelSelectedIndex.value].name,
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
                      color: controller.chartSelectedIndex.value == index
                          ? AppColors.appThemColorColor
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(Dimensions.borderRadiusSmall),
                      border: Border.all(
                        width: 1,
                        color: controller.chartSelectedIndex.value == index
                            ? AppColors.appThemColorColor
                            : AppColors.grey, // Use a different color when not selected
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                      child: Text(
                        chartTypesList[index].title,
                        style: TextStyle(
                          color: controller.chartSelectedIndex.value == index
                              ? AppColors.toolbarText
                              : AppColors.black,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  )),
                );
              },
            ),
          ),

          // Chart channel ListView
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
                      chartTypesList[controller.chartSelectedIndex.value].name,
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
                          fontSize: 13,
                        ),
                      ),
                    ),
                  )),
                );
              },
            ),
          ),

          // Chart display area
          Expanded(
            child: Obx(() {
              if (controller.isChartSuccess.isTrue) {
                return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Display SVG chart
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
                            color: AppColors.colorChart
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: SvgPicture.string(
                            controller.chartSvg.value, // Assuming chartSvg is a valid SVG string
                          ),
                        ),
                      ),
                    ],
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
          ),
        ],
      ),
    );
  }

  void getChartTypes(BuildContext context) {
    chartTypesList.clear();
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('lagna'), "D1"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('dreshkana'), "D3"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('chaturthamsa'), "D4"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('shastamsa'), "D6"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('saptamsa'), "D7"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('astamsa'), "D8"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('navamsa'), "D9"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('dasamsa'), "D10"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('dwadasamsa'), "D12"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('shodashamsa'), "D16"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('vimshama'), "D20"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('chaturVimshamsa'), "D24"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('nakshatramsa'), "D27"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('trimshamsha'), "D30"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('khaVedamsa'), "D40"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('akshaKhaVedamsa'), "D45"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('shastiamsha'), "D60"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('bhavChalit'), "bhav_chalit_chart"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('moonchart'), "moon"));
    chartTypesList.add(ChartMenuModel(AppLocalizations.of(context).translate('sun'), "sun"));
  }

  void getChartChannel(BuildContext context) {
    chartChannelList.clear();
    chartChannelList.add(ChartMenuModel(AppLocalizations.of(context).translate('north'), "north"));
    chartChannelList.add(ChartMenuModel(AppLocalizations.of(context).translate('south'), "south"));
  }
}

