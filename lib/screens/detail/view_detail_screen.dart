// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/pages_list_modal.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/poja/pujabooking_screen.dart';
import 'package:sjdvs/screens/product/product_list.dart';
import 'package:sjdvs/screens/trip/vanarashitrip.dart';

import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/common_card.dart';

class ViewDetailScreen extends StatefulWidget {
  final bool isPujaBokking;
  final bool isProductList;
  final bool isTrip;
  final String api;
  final String title;

  const ViewDetailScreen({
    Key? key,
    required this.title,
    required this.api,
    required this.isPujaBokking,
    required this.isTrip,
    required this.isProductList,
  }) : super(key: key);

  @override
  State<ViewDetailScreen> createState() => _ViewDetailScreenState();
}

class _ViewDetailScreenState extends State<ViewDetailScreen> {
  bool _isSearching = false;
  TextEditingController _searchController = TextEditingController();
  late List<Datum> _filteredData = [];

  List<Widget> _buildAppBarActions() {
    if (_isSearching) {
      return [
        IconButton(
          icon: Icon(Icons.close),
          onPressed: () {
            setState(() {
              _isSearching = false;
            });
          },
        ),
      ];
    } else {
      return [
        IconButton(
          icon: Icon(Icons.search),
          onPressed: () {
            setState(() {
              _isSearching = true;
            });
          },
        ),
      ];
    }
  }

  Widget _buildSearchField() {
    return Container(
      margin: EdgeInsets.zero,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _filterData, //
        decoration: InputDecoration(
          isDense: true,
          hintText: AppLocalizations.of(context).translate('search_hint'),
          border: InputBorder.none,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchViewDetailPages(widget.api);
    });
  }

  void _filterData(String query) {
    setState(() {
      _filteredData = Provider.of<ApiProvider>(context, listen: false)
          .pagesListModal4
          .data!
          .where((page) {
        if (page.name == null && page.title == null) {
          return false;
        }
        // Get the name or title (whichever is not null) and convert to lower case
        final nameOrTitle = (page.name ?? page.title ?? "").toLowerCase();
        return nameOrTitle.contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: AppColors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle: _isSearching
              ? TextStyle(color: AppColors.white)
              : AppTextStyle.headingStyle.copyWith(color: AppColors.white),
          title: _isSearching ? _buildSearchField() : Text(widget.title),
          actions: _buildAppBarActions(),
        ),
        body: Consumer<ApiProvider>(builder: (context, provider, _) {
          var data2 = provider.pagesListModal4.data;

          if (data2 == null || provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else {
            var data =
                _isSearching ? _filteredData : provider.pagesListModal4.data;

            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 8.0,
                  childAspectRatio: 2.0 / 1.9,
                ),
                itemCount: data!.length,
                itemBuilder: (context, index) {
                  return CommonCard(
                    imagePath: data[index].image == null
                        ? data[index].image1!
                        : data[index].image!,
                    title: data[index].name == null
                        ? data[index].title!
                        : data[index].name!,
                    onPressed: () {
                      print("===${widget.isTrip}=====");
                      if (widget.isTrip) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => VanarashiTripScreen(
                                    catId: '${data[index].id}',
                                    catName: '${data[index].name}',
                                  )),
                        );
                      } else {
                        widget.isPujaBokking
                            ? Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => PujaBookingScreen(
                                          catName: data[index].name == null
                                              ? data[index].title!
                                              : data[index].name!,
                                          catId: '${data[index].id}',
                                        )),
                              )
                            : widget.isProductList
                                ? Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ProductListScreen(
                                              catId: '${data[index].id}',
                                              catName: '${data[index].title!}',
                                            )),
                                  )
                                : Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => DetailScreen(
                                              isPuja: false,
                                              title: data[index].name == null
                                                  ? data[index].title!
                                                  : data[index].name!,
                                              api: Constants.page +
                                                  "?slug=${data[index].slug}",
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
