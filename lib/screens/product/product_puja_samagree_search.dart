import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/product/product_detail_screen.dart';
import 'package:sjdvs/screens/product/product_list.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/common_card.dart';
import 'package:sjdvs/widgets/heading.dart';
import 'package:sjdvs/widgets/placholder.dart';

class PujaSamagriSearchScreen extends StatefulWidget {
  final String title;
  final String api;

  const PujaSamagriSearchScreen({
    Key? key,
    required this.title,
    required this.api,
  }) : super(key: key);

  @override
  State<PujaSamagriSearchScreen> createState() =>
      _PujaSamagriSearchScreenState();
}

class _PujaSamagriSearchScreenState extends State<PujaSamagriSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  List<String?> dropdownValues = [];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .searchPages(widget.api, _searchController.text);
    });
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      Provider.of<ApiProvider>(context, listen: false)
          .searchPujaSamgri(widget.api, _searchController.text);
    });
  }

  List<Widget> _buildAppBarActions() {
    return [
      IconButton(
        icon: Icon(Icons.close),
        onPressed: () {
          setState(() {
            Navigator.of(context).pop();
            _searchController.clear();
          });
        },
      ),
    ];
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
        decoration: InputDecoration(
          isDense: true,
          hintText:
              AppLocalizations.of(context).translate('search_hint'),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Future<void> _refresh() async {
    await Provider.of<ApiProvider>(context, listen: false)
        .searchPujaSamgri(widget.api, _searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: AppColors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle: TextStyle(color: AppColors.white),
          title: _buildSearchField(),
          actions: _buildAppBarActions(),
        ),
        body: Consumer<ApiProvider>(builder: (context, provider, _) {
          if (provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else {
            var data1 = provider.pujaSamagriSearchResponse.data == null
                ? null
                : provider.pujaSamagriSearchResponse.data!.products!.isEmpty
                    ? []
                    : provider.pujaSamagriSearchResponse.data!.products;
            return data1 == null || data1.isEmpty
                ? Center(
                    child: Text(AppLocalizations.of(context)
                        .translate("No_Search_Result_Found")),
                  )
                : RefreshIndicator(
                    onRefresh: _refresh,
                    child: SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: Column(
                        children: [
                          HeadingText(
                              text: AppLocalizations.of(context)
                                  .translate('puja_samagri')),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GridView.builder(
                              shrinkWrap:
                                  true, // GridView takes only the necessary height
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 8.0,
                                childAspectRatio: 2.0 / 1.9,
                              ),
                              itemCount: provider
                                  .pujaSamagriSearchResponse.data!
                                  .productCategories!.length,
                              itemBuilder: (context, index) {
                                var data3 = provider
                                    .pujaSamagriSearchResponse
                                    .data!
                                    .productCategories!;
                                return CommonCard(
                                  imagePath: data3[index].image == null
                                      ? ""
                                      : data3[index].image!,
                                  title: data3[index].title == null
                                      ? ""
                                      : data3[index].title!,
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                ProductListScreen(
                                                  catId:
                                                      '${data3[index].id}',
                                                  catName:
                                                      '${data3[index].title!}',
                                                )));
                                  },
                                );
                              },
                            ),
                          ),
                          HeadingText(
                              text: AppLocalizations.of(context)
                                  .translate('products')),
                          provider.pujaSamagriSearchResponse.data == null ||
                                  provider.pujaSamagriSearchResponse.data!
                                      .products!.isEmpty
                              ? Center(child: SizedBox())
                              : ListView.builder(
                                  shrinkWrap:
                                      true, // ListView takes only the necessary height
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: provider.pujaSamagriSearchResponse
                                      .data!.products!.length,
                                  itemBuilder: (context, index) {
                                    var data4 = provider
                                        .pujaSamagriSearchResponse
                                        .data!
                                        .products!;
                                    return Card(
                                      margin: EdgeInsets.all(5),
                                      child: ListTile(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ProductDetailScreen(
                                                        title:
                                                            "${data4[index].title ?? ""}",
                                                        api: Constants.products +
                                                            "?slug=${data4[index].slug == null ? "" : data4[index].slug}",
                                                      )),
                                            );
                                          },
                                          contentPadding: EdgeInsets.symmetric(
                                              vertical: 10.0),
                                          leading: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            child: CachedNetworkImage(
                                              imageUrl: Constants.imageBaseUrl +
                                                  "${data4[index].image == null ? "" : data4[index].image!}",
                                              width: 100,
                                              height: 100,
                                              fit: BoxFit.contain,
                                              placeholder: (context, url) =>
                                                  SpinKitCircle(
                                                color: AppColors
                                                    .appThemColorColor,
                                                size: 50.0,
                                              ),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      PlaceHolderWidget(),
                                            ),
                                          ),
                                          title: Text(
                                            "${data4[index].title == null ? "" : data4[index].title}",
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          subtitle: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text:
                                                      '${AppLocalizations.of(context).translate('rupee_sign')}${data4[index].price == null ? "" : data4[index].price} ',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.green,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text:
                                                      '${AppLocalizations.of(context).translate('rupee_sign')}${data4[index].deletedPrice == null ? "" : data4[index].deletedPrice}',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.red,
                                                    decoration: TextDecoration
                                                        .lineThrough,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          trailing: TextButton(
                                            child: Text(AppLocalizations.of(
                                                    context)
                                                .translate('view')),
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        ProductDetailScreen(
                                                          title:
                                                              "${data4[index].title ?? ""}",
                                                          api: Constants.products +
                                                              "?slug=${data4[index].slug == null ? "" : data4[index].slug}",
                                                        )),
                                              );
                                            },
                                          )),
                                    );
                                  }),
                        ],
                      ),
                    ),
                  );
          }
        })));
  }
}
