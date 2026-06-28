import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_list.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/home_page.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';
import 'package:sjdvs/utils/constents.dart';
import '../../../chat2/config/utils/text_styles.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../controller/matching_controller.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';

class MatchingResultsScreen extends StatelessWidget {
  final KundliMatchData data;
  final MatchingController controller;

  const MatchingResultsScreen(this.data, this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    controller.getAsthakoot(data);
    return Obx(
      () {
        if (controller.isAsthakootSuccess.isTrue) {
          return ListView(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: Dimensions.paddingSizeSmall,
                    top: Dimensions.paddingSizeDefault),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomTextMedium(
                      AppLocalizations.of(context)
                          .translate('ashtakootMatchingPoint'),
                      fontSize: Dimensions.fontSizeLarge,
                    ),
                  ],
                ),
              ),
              const Gap(Dimensions.gapExtraExtraLarge),
              Container(
                width: Get.width,
                padding: const EdgeInsets.all(10),
                color: Colors.grey.shade200,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomTextMedium(
                      controller.asthakootModel.response!.score.toString(),
                      fontSize: Dimensions.paddingSizeOverLarge,
                    ),
                    CustomTextRegular(
                      '/${Constants.ashtakootescore.toString()}',
                      fontSize: Dimensions.paddingSizeLarge,
                    ),
                  ],
                ),
              ),
              const Gap(10),
              Padding(
                padding: const EdgeInsets.only(
                    left: Dimensions.paddingSizeSmall,
                    right: Dimensions.paddingSizeDefault,
                    top: Dimensions.paddingSizeSmall),
                child: Text(
                  '${controller.asthakootModel.response?.botResponse}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const Gap(40),
              GestureDetector(
                onTap: () {
                  if (Constants.box.read("access_token") ==
                                      null) {
                                    Navigator.pushNamed(
                                        context, AstrologerList.routeName);
                                  } else {
                                    Navigator.pushNamed(
                                      context,
                                      HomePage.routeName,
                                    );
                                  }
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Card(
                    color: AppColors.appThemColorColor,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AstrologerList.routeName,
                          );
                        },
                        child: Column(
                          children: [
                            Text(
                              AppLocalizations.of(context)
                                  .translate('talk_to_astrologers'),
                              style: CustomStyles.headingTextStyle
                                  .copyWith(color: Colors.white),
                            ),
                            Text(
                              AppLocalizations.of(context)
                                  .translate('click_here'),
                              style: CustomStyles.bodyTextStyle.copyWith(
                                color: Colors.yellow,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        } else if (controller.isAsthakootLoading.isTrue) {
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
