import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../utils/app_strings.dart';
import '../../../../utils/dimensions.dart';
import '../../../../utils/images.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../controller/horoscope_controller.dart';
import '../model/menu_model.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';

class HoroscopeYearlyScreen extends StatefulWidget {
  const HoroscopeYearlyScreen({super.key});

  @override
  _HoroscopeYearlyScreenState createState() => _HoroscopeYearlyScreenState();
}
class _HoroscopeYearlyScreenState extends State<HoroscopeYearlyScreen> {

  final HoroscopeController controller = Get.put(HoroscopeController());
  int selectedIndex = 0;
  List<MenuModel> horoscopeDailyListCo = [];


  void fetchWeeklyHoroscope() {
    controller.getMonthlyHoroscope(horoscopeDailyListCo[selectedIndex].number);
  }

  @override
  Widget build(BuildContext context) {
    horoscopesSign(context);
    fetchWeeklyHoroscope();
    return SafeArea(
      child: CustomSafeArea(
        child: Scaffold(
        appBar: CustomAppBar(title: AppLocalizations.of(context).translate('monthlyHoroscope')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 85, // Set an explicit height for the ListView
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: horoscopeDailyListCo.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                          fetchWeeklyHoroscope(); // Fetch weekly horoscope data when horoscope sign is selected
                        });
                      },
                      child: Column(
                        children: [
                          const Gap(Dimensions.gapExtraSmall),
                          Container(
                            width: 60,
                            height: 60,
                            padding: const EdgeInsets.all(10.0),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: selectedIndex == index
                                    ? AppColors.colorPrimaryDark
                                    : AppColors.colorPrimaryLight,
                              ),
                              borderRadius: BorderRadius.circular(50),
                              color: selectedIndex == index
                                  ? AppColors.colorPrimaryLight
                                  : AppColors.white,
                            ),
                            child: Image.asset(
                              horoscopeDailyListCo[index].image,
                              height: 50,
                              width: 50,
                            ),
                          ),
                          SizedBox(
                            width: 80,
                            // height: 22,
                            child: CustomTextMedium(
                              horoscopeDailyListCo[index].title,
                              textAlign: TextAlign.center,
                              color: AppColors.colorPrimaryDark
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Obx(() {
                  if (controller.isYearlySuccess.isTrue) {
                    return Padding(
                      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                      child: Column(
                        children: [
                          Column(
                            children: [

                              Container(
                                decoration: BoxDecoration(
                                    color: AppColors.colorPrimaryLight,
                                    borderRadius: BorderRadius.circular(10)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CustomTextMedium("${controller.horoscopeMonthlyModel.response?.month}"),
                                ),
                              ),
                              const Gap(10),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.colorPrimaryLight,
                                        borderRadius: BorderRadius.circular(10)
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        children: [
                                          CustomTextMedium("Challenging Days"),
                                          CustomTextMedium("${controller.horoscopeMonthlyModel.response?.challengingDays}"),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const Gap(10),
                                  Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.colorPrimaryLight,
                                        borderRadius: BorderRadius.circular(10)
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                       child: Column(
                                         children: [
                                            CustomTextMedium("Standout Days"),
                                            CustomTextMedium("${controller.horoscopeMonthlyModel.response?.standoutDays}"),
                                         ],
                                       ),
                                    ),
                                  ),
                                ],
                              ),



                              const SizedBox(height: Dimensions.gapDefault),
                              Row(
                                children: [
                                  CustomTextMedium(
                                    AppLocalizations.of(context).translate('monthlyHoroscope'),
                                    textAlign: TextAlign.start,
                                    fontSize: Dimensions.fontSizeLarge,
                                  ),
                                ],
                              ),
                              const SizedBox(height: Dimensions.gapDefault),
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(
                                      Dimensions.borderRadiusDefault),
                                  border: Border.all(
                                    color: AppColors.colorPrimaryVariant,
                                    width: 1,
                                  ),
                                ),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                        Dimensions.paddingSizeSmall),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: CustomTextRegular("${controller.horoscopeMonthlyModel.response?.horoscopeData}",
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                            ],
                          )
                        ],
                      ),
                    );
                  } else if (controller.isYearlyLoading.isTrue) {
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
      ),
    ));
  }

  void horoscopesSign(BuildContext context) {
    horoscopeDailyListCo.clear();
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('aries'), Images.aries,'1'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('taurus'), Images.taurus,'2'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('gemini'), Images.gemini,'3'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('cancer'), Images.cancer,'4'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('leo'), Images.leo,'5'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('virgo'), Images.virgo,'6'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('libra'), Images.libra,'7'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('scorpio'), Images.scorpio,'8'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('sagittarius'), Images.sagittarius,'9'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('capricorn'), Images.capricorn,'10'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('aquarius'), Images.aquarius,'11'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('pisces'), Images.pisces,'12'));
  }
}
