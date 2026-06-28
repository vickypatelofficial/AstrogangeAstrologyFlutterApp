import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import '../../../../utils/app_strings.dart';
import '../../../utils/app_colors.dart';
import '../widget/custom_app_bar.dart';
import 'shubhmuhrat_chogadiya_screen.dart';
import 'shubhmuhrat_hora_screen.dart';


class ShubhMuhratTabScreen extends StatelessWidget {
  const ShubhMuhratTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
      child: DefaultTabController(
        length: 2,
        child: CustomSafeArea(
        child: Scaffold(
          appBar:  CustomAppBar(title: AppStrings.shubhMuhrat),
          body:  Column(
            children: [
              Container(
                color: AppColors.colorPrimaryLight,
                child: const TabBar(
                  labelColor: AppColors.colorPrimaryDark,
                  dividerColor: AppColors.appThemColorColor,
                  unselectedLabelColor: AppColors.black,
                  indicatorColor: AppColors.colorPrimaryDark,
                  tabs: [
                    SizedBox(
                      child: Tab(text: 'Chogadiya'),
                    ),
                    SizedBox(
                      child: Tab(text: 'Hora'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    ChogadiyaScreen(),
                    HoraScreen()
                  ]
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
