import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/poja/book_puja.dart';
import 'package:sjdvs/screens/poja/pujabooking_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/common_card.dart';
import 'package:sjdvs/widgets/heading.dart';
import 'package:sjdvs/widgets/placholder.dart';

class PujaSearchScreen extends StatefulWidget {
  final String title;
  final String api;

  const PujaSearchScreen({
    Key? key,
    required this.title,
    required this.api,
  }) : super(key: key);

  @override
  State<PujaSearchScreen> createState() => _PujaSearchScreenState();
}

class _PujaSearchScreenState extends State<PujaSearchScreen> {
  TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  List<String?> dropdownValues = [];
  var pujaTyep;
  var pujaAmonut;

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
          .searchPages(widget.api, _searchController.text);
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
          hintText: AppLocalizations.of(context).translate('search_hint'),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Future<void> _refreshData() async {
    await Provider.of<ApiProvider>(context, listen: false)
        .searchPages(widget.api, _searchController.text);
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
            var data3 = provider.searchResultModal.data == null
                ? null
                : provider.searchResultModal.data!.pujaCategories!.isEmpty
                    ? []
                    : provider.searchResultModal.data!.pujaCategories;

            var data1 = provider.searchResultModal.data == null
                ? null
                : provider.searchResultModal.data!.pujas!.isEmpty
                    ? []
                    : provider.searchResultModal.data!.pujas;
            return data1 == null || data1.isEmpty
                ? Center(
                    child: Text(AppLocalizations.of(context)
                        .translate("No_Search_Result_Found")),
                  )
                : RefreshIndicator(
                    onRefresh: _refreshData,
                    child: SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: Column(
                        children: [
                          HeadingText(
                              text: AppLocalizations.of(context)
                                  .translate('puja_categories')),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GridView.builder(
                              shrinkWrap:
                                  true, // Use this to let GridView take only the necessary height
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 8.0,
                                childAspectRatio: 2.0 / 1.9,
                              ),
                              itemCount: provider.searchResultModal.data!
                                  .pujaCategories!.length,
                              itemBuilder: (context, index) {
                                var data3 = provider
                                    .searchResultModal.data!.pujaCategories!;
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
                                                PujaBookingScreen(
                                                  catName: data3[index].title ==
                                                          null
                                                      ? ""
                                                      : data3[index].title!,
                                                  catId: '${data3[index].id}',
                                                )));
                                  },
                                );
                              },
                            ),
                          ),
                          HeadingText(
                              text: AppLocalizations.of(context)
                                  .translate('pujas')),
                          provider.searchResultModal.data == null ||
                                  provider.searchResultModal.data!.pujas!.isEmpty
                              ? Center(child: SizedBox())
                              : ListView.builder(
                                  shrinkWrap:
                                      true, // Let ListView take only the required height
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: provider.searchResultModal.data!
                                      .pujas!.length,
                                  itemBuilder: (context, index) {
                                    var data4 = provider.searchResultModal.data!
                                        .pujas!;

                                    dropdownValues = List.generate(
                                        data4.length, (_) => null);

                                    return Card(
                                      elevation: 2,
                                      color: Colors.white,
                                      margin: const EdgeInsets.all(8),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 5),
                                        color: Colors.white,
                                        child: Row(
                                          children: [
                                            CachedNetworkImage(
                                              height: 100,
                                              width: 95,
                                              imageUrl: Constants.imageBaseUrl +
                                                  data4[index].image!,
                                              fit: BoxFit.cover,
                                              placeholder: (context, url) =>
                                                  const PlaceHolderWidget(),
                                              errorWidget: (context, url, error) =>
                                                  const PlaceHolderWidget(),
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  Text(
                                                    data4[index].title!,
                                                    style: const TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  DropdownButtonFormField<String>(
                                                    value: dropdownValues[index] ??
                                                        "dakshinaPrice",
                                                    decoration: InputDecoration(
                                                      labelText: AppLocalizations
                                                                  .of(context)
                                                              .translate(
                                                                  'select_puja_type') ??
                                                          'Select Puja Type',
                                                      labelStyle: AppTextStyle
                                                          .subtitleStyle
                                                          .copyWith(
                                                        color: AppColors
                                                            .appThemColorColor,
                                                      ),
                                                      contentPadding:
                                                          const EdgeInsets
                                                                  .symmetric(
                                                              horizontal: 10,
                                                              vertical: 10),
                                                      isDense: true,
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            color: AppColors
                                                                .appThemColorColor),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                8),
                                                      ),
                                                      border: OutlineInputBorder(
                                                        borderSide:
                                                            const BorderSide(
                                                                color:
                                                                    Colors.grey),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                8),
                                                      ),
                                                    ),
                                                    items: [
                                                      DropdownMenuItem<String>(
                                                        onTap: () {
                                                          pujaTyep =
                                                              "dakshina_price";
                                                          pujaAmonut =
                                                              "${data4[index].dakshinaPrice}";
                                                          setState(() {});
                                                        },
                                                        value: "dakshinaPrice",
                                                        child: Text(
                                                          "${AppLocalizations.of(context).translate('dakshina')} ₹${data4[index].dakshinaPrice!}",
                                                        ),
                                                      ),
                                                      DropdownMenuItem<String>(
                                                        onTap: () {
                                                          pujaTyep =
                                                              "dakshina_samagri_price";
                                                          pujaAmonut =
                                                              "${data4[index].dakshinaSamagriPrice}";
                                                          setState(() {});
                                                        },
                                                        value:
                                                            "dakshinaSamagriPrice",
                                                        child: Text(
                                                          "${AppLocalizations.of(context).translate('dakshina_samagri')} ₹${data4[index].dakshinaSamagriPrice!}",
                                                        ),
                                                      ),
                                                    ],
                                                    onChanged: (val) {
                                                      dropdownValues[index] =
                                                          val!;
                                                      setState(() {});
                                                    },
                                                  ),
                                                  const SizedBox(height: 10),
                                                  SizedBox(
                                                    height: 30,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceAround,
                                                      children: [
                                                        ElevatedButton(
                                                          onPressed: () {
                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder: (context) =>
                                                                    DetailScreen(
                                                                                                                          isPuja: true,

                                                                  title:
                                                                      data4[index]
                                                                          .title!,
                                                                  api:
                                                                      'puja?slug=${data4[index].slug}',
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                          child: Text(
                                                            AppLocalizations.of(
                                                                        context)
                                                                    .translate(
                                                                        'puja_detail') ??
                                                                'Puja Detail',
                                                            style: AppTextStyle
                                                                .buttonTextStyle,
                                                          ),
                                                          style: ButtonStyle(
                                                            backgroundColor:
                                                                MaterialStateProperty
                                                                    .resolveWith<
                                                                        Color?>(
                                                              (Set<MaterialState>
                                                                  states) {
                                                                return AppColors
                                                                    .appThemColorColor;
                                                              },
                                                            ),
                                                            foregroundColor:
                                                                MaterialStateProperty
                                                                    .resolveWith<
                                                                        Color?>(
                                                              (Set<MaterialState>
                                                                  states) {
                                                                return AppColors
                                                                    .white;
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                        ElevatedButton(
                                                          onPressed: () {
                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder: (context) =>
                                                                    BookPujaDetail(
                                                                  pujaName:
                                                                      data4[index]
                                                                          .title!,
                                                                  pujaPrice:
                                                                      "${pujaAmonut == null ? data4[index].dakshinaPrice : pujaAmonut}",
                                                                  pujaType:
                                                                      pujaTyep ??
                                                                          "dakshina_price",
                                                                  pujaId:
                                                                      '${data4[index].id}',
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                          child: Text(
                                                            AppLocalizations.of(
                                                                        context)
                                                                    .translate(
                                                                        'book_puja') ??
                                                                'Book Puja',
                                                            style: AppTextStyle
                                                                .buttonTextStyle,
                                                          ),
                                                          style: ButtonStyle(
                                                            backgroundColor:
                                                                MaterialStateProperty
                                                                    .resolveWith<
                                                                        Color?>(
                                                              (Set<MaterialState>
                                                                  states) {
                                                                return AppColors
                                                                    .appThemColorColor;
                                                              },
                                                            ),
                                                            foregroundColor:
                                                                MaterialStateProperty
                                                                    .resolveWith<
                                                                        Color?>(
                                                              (Set<MaterialState>
                                                                  states) {
                                                                return AppColors
                                                                    .white;
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    height: 10,
                                                  )
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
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
