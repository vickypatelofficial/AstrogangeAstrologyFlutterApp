import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';

import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/poja/pujabooking_screen.dart';
import 'package:sjdvs/screens/poja/search.dart';
import 'package:sjdvs/screens/product/product_list.dart';
import 'package:sjdvs/screens/trip/vanarashitrip.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/common_card.dart';

class SearchPujaScreen extends StatefulWidget {
  final bool isPujaBokking;
  final bool isProductList;
  final bool isTrip;
  final String api;
  final String title;

  const SearchPujaScreen({
    Key? key,
    required this.title,
    required this.api,
    required this.isPujaBokking,
    required this.isTrip,
    required this.isProductList,
  }) : super(key: key);

  @override
  State<SearchPujaScreen> createState() => _SearchPujaScreenState();
}

class _SearchPujaScreenState extends State<SearchPujaScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchViewDetailPages(widget.api);
    });
  }

 

  List<Widget> _buildAppBarActions() {
    return [
      IconButton(
        icon: Icon(Icons.search),
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => PujaSearchScreen(
                api: widget.api,
                    title: widget.title,
                    
                  )));
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: AppColors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle:
              AppTextStyle.headingStyle.copyWith(color: AppColors.white),
          title: Text(widget.title),
          actions: _buildAppBarActions(),
        ),
        body: Consumer<ApiProvider>(builder: (context, provider, _) {
          var data2 = provider.pagesListModal4.data;

          if (provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return data2!.isEmpty
                ? Center(
                    child: Text(AppLocalizations.of(context)
                        .translate("No_Data_Found")),
                  )
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GridView.builder(
                      shrinkWrap:
                          true, // Use this to let GridView take only the necessary height
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 8.0,
                        childAspectRatio: 2.0 / 1.9,
                      ),
                      itemCount: data2.length,
                      itemBuilder: (context, index) {
                        return CommonCard(
                          imagePath: data2[index].image == null
                              ? data2[index].image1!
                              : data2[index].image!,
                          title: data2[index].name == null
                              ? data2[index].title!
                              : data2[index].name!,
                          onPressed: () {
                            if (widget.isTrip) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => VanarashiTripScreen(
                                          catId: '${data2[index].id}',
                                          catName: '${data2[index].name}',
                                        )),
                              );
                            } else {
                              widget.isPujaBokking
                                  ? Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              PujaBookingScreen(
                                                catName:
                                                    data2[index].name == null
                                                        ? data2[index].title!
                                                        : data2[index].name!,
                                                catId: '${data2[index].id}',
                                              )),
                                    )
                                  : widget.isProductList
                                      ? Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  ProductListScreen(
                                                    catId: '${data2[index].id}',
                                                    catName:
                                                        '${data2[index].title!}',
                                                  )),
                                        )
                                      : Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  DetailScreen(
                                                                                                        isPuja: true,

                                                    title: data2[index].name ==
                                                            null
                                                        ? data2[index].title!
                                                        : data2[index].name!,
                                                    api: Constants.page +
                                                        "?slug=${data2[index].slug}",
                                                  )),
                                        );
                            }
                          },
                        );
                      },
                    ),
                  );
          }
        })));
  }
}
