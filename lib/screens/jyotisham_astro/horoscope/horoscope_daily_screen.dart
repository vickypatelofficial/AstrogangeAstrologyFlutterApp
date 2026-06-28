import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:get/get.dart';
import 'package:sjdvs/utils/app_colors.dart';

import '../../../../utils/app_strings.dart';
import '../../../../utils/dimensions.dart';
import '../../../../utils/images.dart';
import '../../../main.dart';
import '../controller/horoscope_controller.dart';
import '../model/menu_model.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';

class HoroscopeDailyScreen extends StatefulWidget {
  const HoroscopeDailyScreen({super.key});

  @override
  _HoroscopeDailyScreenState createState() => _HoroscopeDailyScreenState();
}

class _HoroscopeDailyScreenState extends State<HoroscopeDailyScreen> {
  List<MenuModel> horoscopeDailyListCo = [];
  int selectedIndex = 0;
  MenuModel? selectedHoroscope;
  final HoroscopeController controller = Get.put(HoroscopeController());
  String day = 'today';
  String weekScreen = AppStrings.thisWeek.tr; // Default value for week
  Color yesterday = AppColors.appThemColorColor;
  Color today = AppColors.black3;
  Color tomorrow = AppColors.appThemColorColor;

  // Method to fetch weekly horoscope data
  void fetchWeeklyHoroscope() {
    controller.getDailyHoroscope(horoscopeDailyListCo[selectedIndex].number, day);
  }


  @override
  Widget build(BuildContext context) {
    horoscopesSign(context);
    fetchWeeklyHoroscope();
    // Your existing build method
    return CustomSafeArea(
      child: Scaffold(
      appBar: CustomAppBar(title: AppLocalizations.of(context).translate('dailyHoroscope')),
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
                        fetchWeeklyHoroscope();
                        selectedHoroscope = horoscopeDailyListCo[index];
                      });
                    },
                    child: Column(
                      children: [
                        const SizedBox(height: Dimensions.gapExtraSmall),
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
                          child: CustomTextMedium(
                            horoscopeDailyListCo[index].title,
                            textAlign: TextAlign.center,
                            color: AppColors.colorPrimaryDark,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppColors.colorPrimaryVariant,
                    width: 1.5,
                  ),
                  bottom: BorderSide(
                    color: AppColors.colorPrimaryVariant,
                    width: 1.5,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                    right: Dimensions.paddingSizeSmall,
                    left: Dimensions.paddingSizeSmall),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    ElevatedButton(
                      onPressed: () {
                        selectWeek('yesterday', AppLocalizations.of(context).translate('thisWeek'));
                        selectedHoroscope = horoscopeDailyListCo[selectedIndex];
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: yesterday,
                        foregroundColor: AppColors.toolbarText,
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        minimumSize: const Size(30, 30),
                      ),
                      child: const Text("Yesterday"),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: () {
                        selectWeek('today', AppLocalizations.of(context).translate('nextWeek'));
                        selectedHoroscope = horoscopeDailyListCo[selectedIndex];
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: today,
                        foregroundColor: AppColors.toolbarText,
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        minimumSize: const Size(30, 30),
                      ),
                      child: const Text("Today"),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: () {
                        selectWeek('tomorrow', AppLocalizations.of(context).translate('nextWeek'));
                        selectedHoroscope = horoscopeDailyListCo[selectedIndex];
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: tomorrow,
                        foregroundColor: AppColors.toolbarText,
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        minimumSize: const Size(30, 30),
                      ),
                      child: const Text("Tomorrow"),
                    ),
                  ],
                ),
              ),
            ),
            Obx(() {
              if (controller.isDailyHoroscopeSuccess.isTrue) {
                return Padding(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  child: Column(
                    children: [
    
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.colorPrimaryLight,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CustomTextMedium("${controller.dailyHoroscopeModel.response?.date}"),
                        ),
                      ),
    
                      const SizedBox(height: Dimensions.gapDefault),
                      Row(
                        children: [
                          CustomTextMedium(
                            AppLocalizations.of(context).translate('dailyHoroscope'),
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
                                      child: CustomTextRegular("${controller.dailyHoroscopeModel.response?.horoscopeData}",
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
                  ),
                );
              } else if (controller.isDailyHoroscopeLoading.isTrue) {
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
            }),
          ],
        ),
      ),
    ),
        );
  }

  void horoscopesSign(BuildContext context) {
    horoscopeDailyListCo.clear();
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('aries'), Images.aries, '1'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('taurus'), Images.taurus, '2'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('gemini'), Images.gemini, '3'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('cancer'), Images.cancer, '4'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('leo'), Images.leo, '5'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('virgo'), Images.virgo, '6'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('libra'), Images.libra, '7'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('scorpio'), Images.scorpio, '8'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('sagittarius'), Images.sagittarius, '9'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('capricorn'), Images.capricorn, '10'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('aquarius'), Images.aquarius, '11'));
    horoscopeDailyListCo.add(MenuModel(AppLocalizations.of(context).translate('pisces'), Images.pisces, '12'));
  }

  // Method to select week
  void selectWeek(String selectedWeek, String selectWeekScreen) {
    setState(() {
      day = selectedWeek;
      weekScreen = selectWeekScreen;
      yesterday = selectedWeek == 'yesterday'
          ? AppColors.appThemColorColor
          : AppColors.black3;
      today = selectedWeek == 'today'
          ? AppColors.appThemColorColor
          : AppColors.black3;
      tomorrow = selectedWeek == 'tomorrow'
          ? AppColors.appThemColorColor
          : AppColors.black3;
      selectedHoroscope = horoscopeDailyListCo[selectedIndex]; // Update selectedHoroscope here
      fetchWeeklyHoroscope();
    });
  }
}
