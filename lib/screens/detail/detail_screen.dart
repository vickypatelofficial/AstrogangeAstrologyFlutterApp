import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sjdvs/main.dart';

import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/poja/book_puja.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/placholder.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;

class DetailScreen extends StatefulWidget {
  final String title;
  final String api;
  final bool isPuja;

  const DetailScreen({
    Key? key,
    required this.title,
    required this.api,
    required this.isPuja,
  }) : super(key: key);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  var dropdownValues;
  var pujaTyep;
  var pujaAmonut;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).fetchDetail(widget.api);
    });
  }

  Future<File> _downloadImage(String url, String filename) async {
    final response = await http.get(Uri.parse(url));
    final documentDirectory = await getTemporaryDirectory();
    final file = File('${documentDirectory.path}/$filename');
    file.writeAsBytesSync(response.bodyBytes);
    return file;
  }

  Future<void> _shareProduct(BuildContext context) async {
    var data = Provider.of<ApiProvider>(context, listen: false)
        .detailDataResponse
        .data;

    if (data != null) {
      String slug = data.slug ?? "";
      String productLink = "https://astrosane.com/puja-detail/$slug";

      String? imageUrl = Constants.imageBaseUrl +
          "${data.image2 == null ? data.image! : data.image2!}"; // product image
      if (imageUrl != null && imageUrl.isNotEmpty) {
        int timestamp = DateTime.now().millisecondsSinceEpoch;
        File imageFile =
            await _downloadImage(imageUrl, 'puja_$timestamp.jpg');

        Share.shareFiles(
          [imageFile.path],
          text: "Check out this Puja: $productLink",
        );
      } else {
        Share.share("Check out this Puja: $productLink");
      }
    } else {
      Fluttertoast.showToast(msg: "Puja data not loaded yet");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ApiProvider>(
      builder: (context, provider, _) {
        var data = provider.detailDataResponse.data;

        if (data == null || provider.isLoading) {
          return const CustomSafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            body: SizedBox(
              width: double.infinity,
              height: double.maxFinite,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ));
        } else {
          return CustomSafeArea(
        child: Scaffold(
              appBar: AppBar(
                title: Text('${data.title}'),
                iconTheme: const IconThemeData(color: AppColors.white),
                backgroundColor: AppColors.appThemColorColor,
                titleTextStyle:
                    AppTextStyle.headingStyle.copyWith(color: AppColors.white),
                actions: [
                  if (widget.isPuja)
                    IconButton(
                      onPressed: () async {
                        await _shareProduct(context);
                      },
                      icon: const Icon(Icons.share),
                    ),
                ],
              ),
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CachedNetworkImage(
                        imageUrl: Constants.imageBaseUrl +
                            "${data.image2 == null ? data.image! : data.image2!}",
                        width: double.infinity,
                        // height: 280,
                        fit: BoxFit.fill,
                        placeholder: (context, url) => const SpinKitCircle(
                          color: AppColors.appThemColorColor,
                          size: 50.0,
                        ),
                        errorWidget: (context, url, error) =>
                            const PlaceHolderWidget(),
                      ),
                    ),
                    if (widget.isPuja)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 20),
                        child: DropdownButtonFormField<String>(
                          value: dropdownValues ?? "dakshina_price",
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)
                                    .translate('select_puja_type') ??
                                'Select Puja Type',
                            labelStyle: AppTextStyle.subtitleStyle
                                .copyWith(color: AppColors.appThemColorColor),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            isDense: true,
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  color: AppColors.appThemColorColor),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.grey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          items: [
                            DropdownMenuItem<String>(
                              onTap: () {
                                pujaTyep = "dakshina_price";
                                pujaAmonut = "${data.dakshinaPrice}";
                                setState(() {});
                              },
                              value: "dakshina_price",
                              child: Text(
                                "${AppLocalizations.of(context).translate('dakshina')} ₹${data.dakshinaPrice!}",
                              ),
                            ),
                            DropdownMenuItem<String>(
                              onTap: () {
                                pujaTyep = "dakshina_samagri_price";
                                pujaAmonut = "${data.dakshinaSamagriPrice}";
                                setState(() {});
                              },
                              value: "dakshina_samagri_price",
                              child: Text(
                                "${AppLocalizations.of(context).translate('dakshina_samagri')} ₹${data.dakshinaSamagriPrice!}",
                              ),
                            ),
                          ],
                          onChanged: (val) {
                            dropdownValues = val!;
                            setState(() {});
                          },
                        ),
                      ),
                    if (widget.isPuja)
                      Center(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookPujaDetail(
                                  pujaName: data.title!,
                                  pujaPrice:
                                      "${pujaAmonut == null ? data.dakshinaPrice : pujaAmonut}",
                                  pujaType: pujaTyep ?? "dakshina_price",
                                  pujaId: '${data.id}',
                                ),
                              ),
                            );
                          },
                          style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.resolveWith<Color?>(
                              (Set<MaterialState> states) {
                                return AppColors.appThemColorColor;
                              },
                            ),
                            foregroundColor:
                                MaterialStateProperty.resolveWith<Color?>(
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
                      ),
                    Html(
                      data: data.description,
                    ),
                  ],
                ),
              )));
        }
      },
    );
  }
}
