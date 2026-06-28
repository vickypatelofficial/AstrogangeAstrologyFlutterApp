import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:get/get.dart';
import 'package:sjdvs/screens/jyotisham_astro/kundli/kundli_panchang_screen.dart';
import 'package:sjdvs/screens/jyotisham_astro/kundli/kundli_specific_chart_screen.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../controller/kundli_controller.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_app_bar.dart';

import 'kundli_ascendants_screen.dart';
import 'kundli_basics_screen.dart';
import 'kundli_dashas_screen.dart';
import 'kundli_dosh_screen.dart';
import 'kundli_planetary_screen.dart';

class KundliTabScreen extends StatelessWidget {
  KundliTabScreen({super.key});
  final KundliController controller = Get.put(KundliController());

  @override
  Widget build(BuildContext context) {
    KundliData data = Get.arguments;

    print("===data===${data.toJson()}=");
    return SafeArea(
      child: DefaultTabController(
        length: 10,
        child: CustomSafeArea(
        child: Scaffold(
          appBar:  CustomAppBar(title: AppLocalizations.of(context).translate('dashKundali'),),
          body: Column(
            children: [
              Container(
                color: AppColors.colorPrimaryLight,
                child: TabBar(
                  labelColor: AppColors.colorPrimaryDark,
                  dividerColor: AppColors.appThemColorColor,
                  unselectedLabelColor: AppColors.black,
                  indicatorColor: AppColors.colorPrimaryDark,
                  isScrollable: true,
                  tabs: <Widget>[
                    Tab(
                        text: AppLocalizations.of(context).translate('lagna')
                    ),
                    Tab(
                        text: AppLocalizations.of(context).translate('navamsa')
                    ),
                    Tab(
                        text: AppLocalizations.of(context).translate('moonchart')
                    ),
                    Tab(
                        text: AppLocalizations.of(context).translate('bhavChalit')
                    ),
                    Tab(
                      text: AppLocalizations.of(context).translate('planetary'),
                    ),
                    // Tab(
                    //   text: AppLocalizations.of(context).translate('chart')
                    // ),
                    Tab(
                      text: AppLocalizations.of(context).translate('basics'),
                    ),
                    Tab(
                      text: AppLocalizations.of(context).translate('panchang'),
                    ),
                    Tab(
                      text: AppLocalizations.of(context).translate('dashas'),
                    ),
                    Tab(
                      text: AppLocalizations.of(context).translate('ascendants'),
                    ),
                     Tab(
                      text: AppLocalizations.of(context).translate('dosh'),
                    ),

                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: <Widget>[
                    KundliSpecificChartScreen(data,'D1',AppLocalizations.of(context).translate('lagna')),
                    KundliSpecificChartScreen(data,'D9',AppLocalizations.of(context).translate('navamsa')),
                    KundliSpecificChartScreen(data,'moon',AppLocalizations.of(context).translate('moonchart')),
                    KundliSpecificChartScreen(data,'bhav_chalit_chart',AppLocalizations.of(context).translate('bhavChalit')),
                    KundliPlanetaryScreen(data),
                    //KundliChartScreen(data),
                    KundliBasicsScreen(data),
                    KundliPanchangScreen(data),
                    KundliDashaScreen(data),
                    KundliAscendantsScreen(data),
                    KundliDoshScreen(data),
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
