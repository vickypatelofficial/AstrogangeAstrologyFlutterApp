import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/pages_list_modal.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/product/product_detail_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/placholder.dart';

class ProductListScreen extends StatefulWidget {
  final String catId;
  final String catName;
  const ProductListScreen(
      {super.key, required this.catId, required this.catName});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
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
        onChanged: _filterData,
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

    // Fetch data after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchPages(Constants.products + "?category_id=${widget.catId}");
    });
  }

  void _filterData(String query) {
    setState(() {
      _filteredData = Provider.of<ApiProvider>(context, listen: false)
          .pagesListModal
          .data!
          .where((page) =>
              (page.name == null ? page.title : page.name)!
                  .toLowerCase()
                  .contains(query.toLowerCase()) ??
              false)
          .toList();
    });
  }

  Future<void> _refreshData() async {
    // Trigger the refresh operation
    await Provider.of<ApiProvider>(context, listen: false)
        .fetchPages(Constants.products + "?category_id=${widget.catId}");
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: _isSearching
            ? TextStyle(color: AppColors.white)
            : AppTextStyle.headingStyle.copyWith(color: AppColors.white),
        title: _isSearching ? _buildSearchField() : Text('${widget.catName}'),
        actions: _buildAppBarActions(),
      ),
      body: Consumer<ApiProvider>(builder: (context, provider, _) {
        var data = _isSearching ? _filteredData : provider.pagesListModal.data;

        if (data == null || provider.isLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        } else {
          return RefreshIndicator(
            onRefresh: _refreshData, // The refresh function
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              itemCount: data.length,
              itemBuilder: (context, index) {
                var images = data[index].productImages == null
                    ? []
                    : jsonDecode(data[index].productImages!);

                return Card(
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(
                            title: "${data[index].title ?? ""}",
                            api: Constants.products +
                                "?slug=${data[index].slug == null ? "" : data[index].slug}",
                          ),
                        ),
                      );
                    },
                    contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: CachedNetworkImage(
                        imageUrl: Constants.imageBaseUrl +
                            "${data[index].image == null ? images.isNotEmpty ? images[0] : "" : data[index].image}",
                        width: 100,
                        height: 100,
                        fit: BoxFit.contain,
                        placeholder: (context, url) => SpinKitCircle(
                          color: AppColors.appThemColorColor,
                          size: 50.0,
                        ),
                        errorWidget: (context, url, error) =>
                            PlaceHolderWidget(),
                      ),
                    ),
                    title: Text(
                      "${data[index].title == null ? "" : data[index].title}",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    subtitle: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:
                                '${AppLocalizations.of(context).translate('rupee_sign')}${data[index].price == null ? "" : data[index].price} ',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.green,
                            ),
                          ),
                          TextSpan(
                            text:
                                '${AppLocalizations.of(context).translate('rupee_sign')}${data[index].deletedPrice == null ? "" : data[index].deletedPrice}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.red,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    ),
                    trailing: TextButton(
                      child:
                          Text(AppLocalizations.of(context).translate('view')),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailScreen(
                              title: "${data[index].title ?? ""}",
                              api: Constants.products +
                                  "?slug=${data[index].slug == null ? "" : data[index].slug}",
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          );
        }
      }),
    ));
  }
}
