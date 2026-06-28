import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:get/get.dart';
import 'package:sjdvs/screens/jyotisham_astro/matching/matching_results_screen.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../controller/matching_controller.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_app_bar.dart';
import 'matching_aggregate_screen.dart';
import 'matching_asthakoot_screen.dart';
import 'matching_dashakoot_screen.dart';
import 'matching_nakshatra_screen.dart';

class MatchingTabScreen extends StatelessWidget {
   MatchingTabScreen({super.key});
  final MatchingController controller = Get.put(MatchingController());

  @override
  Widget build(BuildContext context) {
    KundliMatchData data = Get.arguments;

    return SafeArea(
      child: DefaultTabController(
        length: 5,
        child: CustomSafeArea(
        child: Scaffold(
          appBar:  CustomAppBar(title: AppLocalizations.of(context).translate('matchMatching')),
          body: Column(
            children: [
              Container(
                color: AppColors.colorPrimaryLight,
                child: TabBar(
                  labelColor: AppColors.colorPrimaryDark,
                  dividerColor: AppColors.appThemColorColor,
                  unselectedLabelColor: AppColors.black,
                  indicatorColor: AppColors.colorPrimaryDark,
                  isScrollable: true, // Important flag for scrollable TabBar
                  tabs: <Widget>[
                    Tab(
                      text: AppLocalizations.of(context).translate('result'),
                    ),
                    Tab(
                      text: AppLocalizations.of(context).translate('details'),
                    ),
                    Tab(
                      text: AppLocalizations.of(context).translate('dashakoot'),
                    ),
                    Tab(
                      text: AppLocalizations.of(context).translate('aggregate'),
                    ),
                    Tab(
                      text: AppLocalizations.of(context).translate('nakshatra'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    MatchingResultsScreen(data,controller),
                    MatchingAsthakootScreen(data,controller),
                    MatchingDashakootScreen(data,controller),
                    MatchingAggregateScreen(data,controller),
                    MatchingNakshatraScreen(data,controller),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
