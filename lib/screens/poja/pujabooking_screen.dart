import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/poja/book_puja.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/placholder.dart';

class PujaBookingScreen extends StatefulWidget {
  final String catId;
  final String catName;
  const PujaBookingScreen(
      {super.key, required this.catId, required this.catName});

  @override
  State<PujaBookingScreen> createState() => _PujaBookingScreenState();
}

class _PujaBookingScreenState extends State<PujaBookingScreen> {
  late List<String?> dropdownValues;
  var pujaTyep;
  var pujaAmonut;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchPujas();
    });
  }

  /// **Function to fetch pujas**
  Future<void> _fetchPujas() async {
    await Provider.of<ApiProvider>(context, listen: false)
        .fetchPages(Constants.pujas + "?category_id=${widget.catId}");
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: Text(widget.catName),
        iconTheme: const IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle:
            AppTextStyle.headingStyle.copyWith(color: AppColors.white),
      ),
      body: Consumer<ApiProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (provider.pagesListModal.data == null ||
              provider.pagesListModal.data!.isEmpty) {
            return Center(
              child:
                  Text(AppLocalizations.of(context).translate("No_Data_Found")),
            );
          } else {
            var data = provider.pagesListModal.data;
            dropdownValues = List.generate(data!.length, (_) => null);

            return RefreshIndicator(
              onRefresh: _fetchPujas, // **Pull to Refresh Function**
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    color: Colors.white,
                    margin: const EdgeInsets.all(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      color: Colors.white,
                      child: Row(
                        children: [
                          CachedNetworkImage(
                            height: 100,
                            width: 95,
                            imageUrl:
                                Constants.imageBaseUrl + data[index].image!,
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                const PlaceHolderWidget(),
                            errorWidget: (context, url, error) =>
                                const PlaceHolderWidget(),
                          ),
                          const SizedBox(width: 2),
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 10),
                                Text(
                                  data[index].title!,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 10),
                                DropdownButtonFormField<String>(
                                  value: dropdownValues[index] ??
                                      "dakshina_price_$index",
                                  decoration: InputDecoration(
                                    labelText: AppLocalizations.of(context)
                                            .translate('select_puja_type') ??
                                        'Select Puja Type',
                                    labelStyle: AppTextStyle.subtitleStyle
                                        .copyWith(
                                            color: AppColors.appThemColorColor),
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    isDense: true,
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: AppColors.appThemColorColor),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide:
                                          const BorderSide(color: Colors.grey),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  items: [
                                    DropdownMenuItem<String>(
                                      onTap: () {
                                        pujaTyep = "dakshina_price";
                                        pujaAmonut =
                                            "${data[index].dakshinaPrice}";
                                        setState(() {});
                                      },
                                      value: "dakshina_price_$index",
                                      child: Text(
                                        "${AppLocalizations.of(context).translate('dakshina')} ₹${data[index].dakshinaPrice!}",
                                      ),
                                    ),
                                    DropdownMenuItem<String>(
                                      onTap: () {
                                        pujaTyep = "dakshina_samagri_price";
                                        pujaAmonut =
                                            "${data[index].dakshinaSamagriPrice}";
                                        setState(() {});
                                      },
                                      value: "dakshina_samagri_price_$index",
                                      child: Text(
                                        "${AppLocalizations.of(context).translate('dakshina_samagri')} ₹${data[index].dakshinaSamagriPrice!}",
                                      ),
                                    ),
                                  ],
                                  onChanged: (val) {
                                    dropdownValues[index] = val!;
                                    setState(() {});
                                  },
                                ),
                                const SizedBox(height: 10),
                                SizedBox(
                                  height: 30,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  DetailScreen(
                                                    isPuja: true,
                                                title: data[index].title!,
                                                api:
                                                    'puja?slug=${data[index].slug}',
                                              ),
                                            ),
                                          );
                                        },
                                        style: ButtonStyle(
                                          backgroundColor: MaterialStateProperty
                                              .resolveWith<Color?>(
                                            (Set<MaterialState> states) {
                                              return AppColors
                                                  .appThemColorColor;
                                            },
                                          ),
                                          foregroundColor: MaterialStateProperty
                                              .resolveWith<Color?>(
                                            (Set<MaterialState> states) {
                                              return AppColors.white;
                                            },
                                          ),
                                        ),
                                        child: Text(
                                          AppLocalizations.of(context)
                                                  .translate('puja_detail') ??
                                              'Puja Detail',
                                          style: AppTextStyle.buttonTextStyle,
                                        ),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  BookPujaDetail(
                                                pujaName: data[index].title!,
                                                pujaPrice:
                                                    "${pujaAmonut == null ? data[index].dakshinaPrice : pujaAmonut}",
                                                pujaType: pujaTyep ??
                                                    "dakshina_price",
                                                pujaId: '${data[index].id}',
                                              ),
                                            ),
                                          );
                                        },
                                        style: ButtonStyle(
                                          backgroundColor: MaterialStateProperty
                                              .resolveWith<Color?>(
                                            (Set<MaterialState> states) {
                                              return AppColors
                                                  .appThemColorColor;
                                            },
                                          ),
                                          foregroundColor: MaterialStateProperty
                                              .resolveWith<Color?>(
                                            (Set<MaterialState> states) {
                                              return AppColors.white;
                                            },
                                          ),
                                        ),
                                        child: Text(
                                          AppLocalizations.of(context)
                                                  .translate('book_puja') ??
                                              'Book Puja',
                                          style: AppTextStyle.buttonTextStyle,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10)
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }
        },
      ),
    ));
  }
}
