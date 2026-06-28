import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../controller/kundli_controller.dart';
import '../model/data/vedic_data.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';

class KundliKpScreen extends StatelessWidget {
  final KundliData data;
  KundliKpScreen(this.data, {super.key});

  final KundliController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    controller.getKPCharts(data,"north");
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Gap(Dimensions.gapDefault),
            //Bhav Chalit Chart
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CustomTextMedium(AppLocalizations.of(context).translate('bhavChart'),fontSize: Dimensions.fontSizeLarge,),
              ],
            ),
            const Gap(Dimensions.gapExtraLarge),
            Obx(() {
              if (controller.isKpChartSuccess.isTrue) {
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
                          width: 300,
                          height: 300,
                        ),
                      ),
                    ),
                  ],
                );
              } else if (controller.isKpChartLoading.isTrue) {
                return ListView.builder(
                  itemCount: 5,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return const SimmerListView();
                  },
                );
              } else {
                return ListView.builder(
                  itemCount: 5,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return const SimmerListView();
                  },
                );
              }
            }),
            const Gap(Dimensions.gapExtraLarge),
          ],
        ),
      ),
    );
  }
}

