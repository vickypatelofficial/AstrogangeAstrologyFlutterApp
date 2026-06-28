import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/seller_provider.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/seller/add_product.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/widgets/placholder.dart';

class SellerProductListScreen extends StatefulWidget {
  const SellerProductListScreen({super.key});

  @override
  State<SellerProductListScreen> createState() =>
      _SellerProductListScreenState();
}

class _SellerProductListScreenState extends State<SellerProductListScreen> {
  Future<void> _deleteproduct(String id, SellerProvider provider) async {
    var apiProvider = Provider.of<UserProvider?>(context, listen: false);
    dynamic payloadObj = {'id': id};

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(apiProvider!.loginSignup(
            true,
            Constants.baseUrl,
            Constants.sellerProductDelete,
            payloadObj,
            null,
            "image")),
      );

      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          provider.fetchProducts2();

          Fluttertoast.showToast(
            msg: jsonData['message'],
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0,
          );
          // Navigator.pop(context, true);
        } else {
          Fluttertoast.showToast(
            msg: jsonData['message'],
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        }
      }
    } catch (e) {}
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SellerProvider>(context, listen: false).fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        centerTitle: false,
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle:
            AppTextStyle.headingStyle.copyWith(color: AppColors.white),
        title: Text(AppLocalizations.of(context).translate('products')),
      ),
      body: Consumer<SellerProvider>(builder: (context, provider, _) {
        if (provider.isLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        } else {
          var data = provider.sellerProductResponse.data;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddProductScreen(),
                          ),
                        );
                        if (result == true) {
                          provider.fetchProducts();
                          provider.fetchDashboard();
                        }
                      },
                      icon: Icon(Icons.add, color: AppColors.white),
                      label: Text(
                        AppLocalizations.of(context).translate('add_new'),
                        style: AppTextStyle.headingStyle
                            .copyWith(color: AppColors.white),
                      ),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.appThemColorColor,
                        side: BorderSide(color: AppColors.white),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              data == null || provider.isLoading
                  ? Container(
                      height: 400,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    )
                  : Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          await provider.fetchProducts2(); // Reload products
                        },
                        child: ListView.builder(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          itemCount: data.length,
                          itemBuilder: (context, index) {
                            
                            List<dynamic> rawList =data[index]
                                .productImages==null?[]: json.decode(data[index]
                                .productImages!); // Now it's a List<dynamic>
                            List<String> imagePaths = rawList
                                .map((e) => e.toString().replaceAll("\\/", "/"))
                                .toList();
                                print("====imagePaths=${imagePaths.length}===");
                            return Card(
                              child: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Stack(
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          child: CachedNetworkImage(
                                            imageUrl: Constants.imageBaseUrl +
                                                "${data[index].image ?? "${imagePaths[0]}"}",
                                            width: 100,
                                            height: 100,
                                            fit: BoxFit.fill,
                                            placeholder: (context, url) =>
                                                SpinKitCircle(
                                              color:
                                                  AppColors.appThemColorColor,
                                              size: 50.0,
                                            ),
                                            errorWidget:
                                                (context, url, error) =>
                                                    PlaceHolderWidget(),
                                          ),
                                        ),
                                        const SizedBox(width: 5.0),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                "${data[index].title ?? ""}",
                                                style: const TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              const SizedBox(height: 8.0),
                                              RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text:
                                                          '${AppLocalizations.of(context).translate('rupee_sign')}${data[index].price ?? ""} ',
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.green),
                                                    ),
                                                    TextSpan(
                                                      text:
                                                          '${AppLocalizations.of(context).translate('rupee_sign')}${data[index].deletedPrice ?? ""}',
                                                      style: const TextStyle(
                                                        fontSize: 15,
                                                        color: Colors.red,
                                                        decoration:
                                                            TextDecoration
                                                                .lineThrough,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Positioned(
                                      right: 0,
                                      bottom: 0,
                                      child: Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.edit,
                                                color: Colors.blue),
                                            onPressed: () {
                                              print(
                                                  "====data[index].categoryId===${data[index].categoryId}==");

                                              print(
                                                  "====data[index].data[index].langId===${data[index].langId}==");
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      AddProductScreen(
                                                    productData: {
                                                      'id': data[index].id,
                                                      'title':
                                                          data[index].title,
                                                      'price':
                                                          data[index].price,
                                                      'deleted_price':
                                                          data[index]
                                                              .deletedPrice,
                                                      'description': data[index]
                                                          .description,
                                                      'meta_title':
                                                          data[index].metaTitle,
                                                      'meta_desc':
                                                          data[index].metaDesc,
                                                      'meta_keyword':
                                                          data[index]
                                                              .metaKeyword,
                                                      'images':
                                                          imagePaths,
                                                      'langId':
                                                          data[index].langId,
                                                      'categoryId': data[index]
                                                          .categoryId,
                                                    },
                                                  ),
                                                ),
                                              ).then((_) {
                                                provider.fetchProducts();
                                              });
                                            },
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.delete,
                                                color: Colors.red),
                                            onPressed: () {
                                              _deleteproduct(
                                                  "${data[index].id}",
                                                  provider);
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
            ],
          );
        }
      }),
    ));
  }

  void _showConfirmationDialog(BuildContext context, String title,
      String content, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(AppLocalizations.of(context).translate('cancel'),
                  style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              onPressed: onConfirm,
              child: Text(AppLocalizations.of(context).translate('confirm')),
            ),
          ],
        );
      },
    );
  }
}
