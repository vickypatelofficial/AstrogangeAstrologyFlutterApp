import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/festival_callender_modal.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';

import '../../providers/api_provider.dart';

class FestivalCallenderScreen extends StatefulWidget {
  final String title;
  const FestivalCallenderScreen({super.key, required this.title});

  @override
  State<FestivalCallenderScreen> createState() =>
      _FestivalCallenderScreenState();
}

class _FestivalCallenderScreenState extends State<FestivalCallenderScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late int currentMonthIndex;

  @override
  void initState() {
    super.initState();

    // Get the current month index (0 = January, 11 = December)
    currentMonthIndex = DateTime.now().month - 1;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).fetchFestivalCallender();
    });

    // Initialize the TabController with the current month as the initial index
    _tabController =
        TabController(length: 12, vsync: this, initialIndex: currentMonthIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CustomSafeArea(
        child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.arrow_back),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle:
              AppTextStyle.headingStyle.copyWith(color: Colors.white),
          title: Text(widget.title),
        ),
        body: Consumer<ApiProvider>(builder: (context, provider, _) {
          return Column(
            children: [
              Container(
                width: double.infinity,
                color: Colors.white,
                child: Center(
                  child: TabBar(
                    isScrollable: true,
                    labelStyle: AppTextStyle.drawerStyle,
                    controller: _tabController,
                    indicator: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.appThemColorColor,
                          width: 2.0,
                        ),
                      ),
                    ),
                    tabs: List.generate(12, (index) {
                      // Read language code from GetStorage
                      final selectedLang =
                          Constants.box.read("selectedLanguage") == "hi"
                              ? 'hi'
                              : 'en';

                      // Set the locale manually
                      final month = DateFormat('MMMM', selectedLang)
                          .format(DateTime(2024, index + 1));

                      return Tab(
                        text: month,
                      );
                    }),
                  ),
                ),
              ),
              Expanded(
                child: provider.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : provider.festivalCallenderModal.data == null ||
                            provider.festivalCallenderModal.data!.isEmpty
                        ? Center(
                            child: Text(AppLocalizations.of(context)
                                .translate("No_Data_Found")),
                          )
                        : TabBarView(
                            controller: _tabController,
                            children: _buildTabViews(provider),
                          ),
              ),
            ],
          );
        }),
      ),
    ));
  }

  List<Widget> _buildTabViews(ApiProvider provider) {
    final List<Widget> tabViews = [];

    // Loop through each month from January to December
    for (int i = 0; i < 12; i++) {
      // Get the full month name for the current index
      final String monthName = DateFormat('MMMM').format(DateTime(2024, i + 1));

      // Filter the data based on the month name
      final List<Datum> filteredData = provider.festivalCallenderModal.data!
          .where((data) => data.name == monthName)
          .toList();

      // Create the widget for the tab view
      final Widget tabView = filteredData.isNotEmpty
          ? Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              color: Colors.white,
              child: Container(
                height: 20,
                color: Colors.white,
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                child: Html(
                  data: filteredData.first.description ?? "",
                ),
              ),
            )
          : Center(
              child:
                  Text(AppLocalizations.of(context).translate("No_Data_Found")),
            );

      tabViews.add(tabView);
    }

    return tabViews;
  }
}
