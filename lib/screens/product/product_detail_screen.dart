import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/address/add_address_3_screen.dart';
import 'package:sjdvs/screens/cart/cart_list.dart';
import 'package:sjdvs/services/base_client.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/widgets/placholder.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;

class ProductDetailScreen extends StatefulWidget {
  final String title;
  final String api;

  const ProductDetailScreen({Key? key, required this.title, required this.api});
  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  BaseClient baseClient = BaseClient();
  final CarouselSliderController _controller = CarouselSliderController();

  int _quantity = 1;

  void _incrementQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _decrementQuantity() {
    setState(() {
      if (_quantity > 1) {
        _quantity--;
      }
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
    print("Share product called");
    var data = Provider.of<ApiProvider>(context, listen: false)
        .detailDataResponse
        .data;

    if (data != null) {
      String slug = data.slug ?? "";
      String productLink = "https://astrosane.com/product-detail/$slug";
      print("Product link: $productLink");

      String? imageUrl = "${Constants.imageBaseUrl}${data.image2 == null ? data.image??'' : data.image2!}"; // product image
      print("Image URL: $imageUrl");

      if (imageUrl.isNotEmpty &&( data.image!=null || data.image2 !=null)) {
        int timestamp = DateTime.now().millisecondsSinceEpoch;
        print("Downloading image at $imageUrl with filename product_$timestamp.jpg");
        File imageFile =
            await _downloadImage(imageUrl, 'product_$timestamp.jpg');
        print("Image downloaded to: ${imageFile.path}");

        // ignore: deprecated_member_use
        Share.shareFiles(
          [imageFile.path],
          text: "Check out this Product: $productLink",
        );
        print("Shared with image");
      } else {
        Share.share("Check out this Product: $productLink");
        print("Shared without image");
      }
    } else {
      print("Product data not loaded yet");
      Fluttertoast.showToast(msg: "Product data not loaded yet");
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).fetchDetail(widget.api);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ApiProvider>(builder: (context, provider, _) {
      var data = provider.detailDataResponse.data;

      if (data == null || provider.isLoading) {
        return const CustomSafeArea(
        child: Scaffold(
          body: SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Center(
            child: const CircularProgressIndicator(),
                    ),
          ),
        ));
      } else {
        var images =
            data.productImages == null ? [] : jsonDecode(data.productImages!);
        return CustomSafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              iconTheme: const IconThemeData(color: Colors.white),
              backgroundColor: AppColors.appThemColorColor,
              titleTextStyle:
                  AppTextStyle.headingStyle.copyWith(color: Colors.white),
              title: Text(data.title!),
              actions: [
                IconButton(
                  onPressed: () async {
                    await _shareProduct(context);
                  },
                  icon: const Icon(Icons.share),
                ),
                IconButton(
                    onPressed: () {
                      if (Constants.box.read("access_token") == null) {
                        Navigator.pushNamedAndRemoveUntil(
                            context, LoginPage.routeName, (route) => false);
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ShoppingCartScreen()),
                        );
                      }
                    },
                    icon: const Icon(Icons.shopping_cart_checkout))
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Title
                   Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      '${data.title == null ? "" : data.title}',
                      style: const TextStyle(
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  data.productImages != null && data.productImages!.isNotEmpty
                        ? CarouselSlider.builder(
                          carouselController: _controller,
                          itemCount: images!.length,
                          itemBuilder: (context, index, realIndex) {
                            double height = MediaQuery.of(context).size.width * 0.95;
                            double width = MediaQuery.of(context).size.width * 0.9;
                          String imageUrl =
                            Constants.imageBaseUrl + images[index];

                          debugPrint("===imageUrl==$imageUrl===");
                          debugPrint("========");

                          return Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: GestureDetector(
                              child: ClipRRect(
                              // borderRadius: BorderRadius.circular(20),
                              child: SizedBox(
                                height: 100, // Set your desired height here
                                child: CachedNetworkImage(
                                imageUrl: imageUrl,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  width: MediaQuery.of(context).size.width * 0.95,
                                  height: 100, // Match the height here
                                  decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.red),
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                  const Icon(Icons.error,
                                    color: Colors.red),
                                ),
                              ),
                              ),
                            ),
                          );
                          },
                          options: CarouselOptions(
                          height: MediaQuery.of(context).size.width * 0.9, // Set the height for the carousel
                          aspectRatio: 16 / 7,
                          viewportFraction: 1,
                          autoPlay: true,
                          enlargeCenterPage: true,
                          onPageChanged: (index, reason) {
                            setState(() {});
                          },
                          ),
                        )
                      : Padding(
                        padding: EdgeInsets.all(16),
                        child: CachedNetworkImage(
                            imageUrl: Constants.imageBaseUrl +
                                "${data.image1 == null ? data.image == null ? "" : data.image! : data.image1 == null ? "" : data.image1!}",
                            placeholder: (context, url) =>
                                const PlaceHolderWidget(),
                            errorWidget: (context, url, error) =>
                                const PlaceHolderWidget(),
                          ),
                      ),

                  const SizedBox(height: 16.0),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                     Text(
                      '${AppLocalizations.of(context).translate('rupee_sign')}${data.price == null ? "" : data.price}',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${AppLocalizations.of(context).translate('rupee_sign')}${AppLocalizations.of(context).translate('mrp')}: ${data.deletedPrice == null ? "" : data.deletedPrice}',
                          style: const TextStyle(
                            fontSize: 18.0,
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              '${AppLocalizations.of(context).translate('qty')}: ',
                              style: const TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Container(
                              color: AppColors.appThemColorColor,
                              child: Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.remove,
                                      color: AppColors.white,
                                    ),
                                    onPressed: _decrementQuantity,
                                  ),
                                  Container(
                                    padding: EdgeInsets.zero,
                                    width: 40,
                                    height: 40,
                                    color: AppColors.white,
                                    child: Center(
                                      child: Text(
                                        '$_quantity',
                                        style: const TextStyle(
                                          fontSize: 18.0,
                                        ),
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.add,
                                      color: AppColors.white,
                                    ),
                                    onPressed: _incrementQuantity,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16.0),
                    
                    // Description
                    Text(
                      '${AppLocalizations.of(context).translate('productDescription')}',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Html(
                      data: data.description == null ? "" : data.description,
                    ),
                      ],
                    ),
                  ),

                 
                ],
              ),
            ),
            bottomNavigationBar:
                Consumer<ApiProvider>(builder: (context, provider, _) {
              var data3 = provider.detailDataResponse.data;
              return  SafeArea(child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                      child: CustomButton(
                          btnColor: Colors.green,
                          text:
                              AppLocalizations.of(context).translate('buyNow'),
                          onPressed: () async {
                            if (Constants.box.read("access_token") == null) {
                              Navigator.pushNamedAndRemoveUntil(context,
                                  LoginPage.routeName, (route) => false);
                            } else {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => AddressForm3(
                                          amonut:
                                              "${int.parse(data3!.price == null ? "0" : data3!.price!) * _quantity}",
                                          productId: '${data3.id}',
                                          quantity: '$_quantity',
                                        )),
                              );
                            }
                          })),
                  Expanded(
                      child: CustomButton(
                          btnColor: AppColors.appThemColorColor,
                          text: AppLocalizations.of(context)
                              .translate('addToCart'),
                          onPressed: () async {
                            if (Constants.box.read("access_token") == null) {
                              Navigator.pushNamedAndRemoveUntil(context,
                                  LoginPage.routeName, (route) => false);
                            } else {
                              var data = {
                                "product_id": data3!.id,
                                "quantity": _quantity,
                                "seller_id": 0
                              };
                              final apiResponse = await showDialog(
                                context: context,
                                builder: (context) =>
                                    FutureProgressDialog(baseClient.post(
                                  true,
                                  Constants.baseUrl,
                                  Constants.addTocart,
                                  data,
                                )),
                              );

                              if (apiResponse != null) {
                                Fluttertoast.showToast(
                                  msg: AppLocalizations.of(context)
                                      .translate('item_added_to_cart'),
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.SNACKBAR,
                                  timeInSecForIosWeb: 2,
                                  backgroundColor: Colors.green,
                                  textColor: Colors.white,
                                );
                                provider.fetchDetail(widget.api);
                              }
                            }
                          })),
                ],
              ));
            })));
      }
    });
  }
}
