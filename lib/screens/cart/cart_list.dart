import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/cart_modal.dart';

import 'package:sjdvs/screens/address/add_address_screen.dart';
import 'package:sjdvs/services/base_client.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/widgets/placholder.dart';

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({Key? key}) : super(key: key);

  @override
  _ShoppingCartScreenState createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  ScrollController mainScrollController = ScrollController();

  List<int> counter = [];
  bool isLoading = true;
  BaseClient baseClient = BaseClient();
  CartModal? cartModel;
  int totalAmount = 0;

  int _quantity = 1;
  Future<void> _refresh() async {
    getCartItems();
  }

  getCartItems() async {
    setState(() {});
    var response =
        await baseClient.get(true, Constants.baseUrl, Constants.cartList);

    cartModel = cartModalFromJson(response);
    for (var i = 0; i < cartModel!.data!.length; i++) {
      counter.add(cartModel!.data![i].quantity!);
    }

    totalAmount = calculateTotalAmount(cartModel!.data!);

    isLoading = false;
    setState(() {});
  }

  void incrementCounter(index, String id) async {
    setState(() {
      counter[index]++;
    });
    var data = {
      "product_id": id,
      "quantity": counter[index],
    };

    final apiResponse = await showDialog(
      context: context,
      builder: (context) => FutureProgressDialog(baseClient.post(
        true,
        Constants.baseUrl,
        Constants.addTocart,
        data,
      )),
    );

    getCartItems();
  }

  void decreaseCounter(index, String id) async {
    if (counter[index] != 1) {
      setState(() {
        counter[index]--;
      });

      var data = {"product_id": id, "quantity": counter[index]};
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(baseClient.post(
          true,
          Constants.baseUrl,
          Constants.addTocart,
          data,
        )),
      );

      getCartItems();
    }
  }

  int calculateTotalAmount(List<Datum> cartItems) {
    int totalAmount = 0;
    for (var item in cartItems) {
      totalAmount += item.amount! * item.quantity!;
    }
    return totalAmount;
  }

  @override
  void initState() {
    getCartItems();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle:
              AppTextStyle.headingStyle.copyWith(color: Colors.white),
          title: Text(AppLocalizations.of(context).translate('cart')),
        ),
        body: (isLoading)
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : cartModel!.data!.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Container(
                        height: MediaQuery.of(context).size.height / 2 + 68,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(15)),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/images/sentiment_dissatisfied.svg',
                                height: 150,
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                AppLocalizations.of(context)
                                        .translate('empty_cart') ??
                                    'Your cart is empty!',
                                style: AppTextStyle.bodyTextStyle.copyWith(
                                  color: AppColors.grey,
                                  fontSize: 20,
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              SizedBox(
                                width: double.infinity,
                                child: Text(
                                  AppLocalizations.of(context).translate(
                                          'add_products_to_purchase') ??
                                      'Make your basket happy and add products to purchase.',
                                  textAlign: TextAlign.center,
                                  style: AppTextStyle.bodyTextStyle.copyWith(
                                    color: AppColors.grey,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : SafeArea(
                    child: RefreshIndicator(
                      onRefresh: _refresh, // Trigger refresh
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: cartModel?.data?.length ?? 0,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 2),
                            child: InkWell(
                              onTap: () {
                                // Handle product tap
                              },
                              child: Container(
                                margin: const EdgeInsets.only(top: 10),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black12),
                                  borderRadius: BorderRadius.circular(10),
                                  color: AppColors.white,
                                ),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          top: 7, bottom: 9, left: 10),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: CachedNetworkImage(
                                          imageUrl: Constants.imageBaseUrl +
                                              cartModel!.data![index].image!,
                                          width: 120,
                                          height: 120,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              PlaceHolderWidget(),
                                          errorWidget: (context, url, error) =>
                                              PlaceHolderWidget(),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: SizedBox(
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width -
                                                      165,
                                                  child: Text(
                                                    cartModel!
                                                        .data![index].title!,
                                                    maxLines: 2,
                                                    style: AppTextStyle
                                                        .bodyTextStyle
                                                        .copyWith(
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              IconButton(
                                                onPressed: () async {
                                                  final apiResponse =
                                                      await showDialog(
                                                    context: context,
                                                    builder: (context) =>
                                                        FutureProgressDialog(
                                                      baseClient.get(
                                                        true,
                                                        Constants.baseUrl,
                                                        Constants.removeCart +
                                                            "?id=${cartModel!.data![index].id!.toString()}",
                                                      ),
                                                    ),
                                                  );
                                                  getCartItems();
                                                },
                                                icon: Icon(
                                                  Icons.delete,
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            "₹ " +
                                                cartModel!.data![index].amount
                                                    .toString(),
                                            style: AppTextStyle.subtitleStyle
                                                .copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.primaryColor,
                                            ),
                                          ),
                                          SizedBox(
                                            height: 40,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Text(
                                                  '${AppLocalizations.of(context).translate('qty')}: ',
                                                  style: TextStyle(
                                                    fontSize: 12.0,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Container(
                                                  color: AppColors
                                                      .appThemColorColor,
                                                  child: Row(
                                                    children: [
                                                      IconButton(
                                                        icon: Icon(
                                                          Icons.remove,
                                                          color:
                                                              AppColors.white,
                                                        ),
                                                        onPressed: () {
                                                          decreaseCounter(index,
                                                              "${cartModel!.data![index].productId!}");
                                                        },
                                                      ),
                                                      Container(
                                                        padding:
                                                            EdgeInsets.zero,
                                                        width: 35,
                                                        height: 35,
                                                        color: AppColors.white,
                                                        child: Center(
                                                          child: Text(
                                                            '${counter[index]}',
                                                            style: TextStyle(
                                                                fontSize: 18.0),
                                                          ),
                                                        ),
                                                      ),
                                                      IconButton(
                                                        icon: Icon(
                                                          Icons.add,
                                                          color:
                                                              AppColors.white,
                                                        ),
                                                        onPressed: () {
                                                          incrementCounter(
                                                              index,
                                                              "${cartModel!.data![index].productId!}");
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
        bottomNavigationBar: (isLoading)
            ? SafeArea(
              child: const Center(
                  child: CircularProgressIndicator(),
                ),
            )
            : cartModel!.data!.isEmpty
                ? SafeArea(child: SizedBox())
                : SafeArea(
                  child:  SizedBox(
                    height: 60,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                            child: Container(
                          color: Colors.white,

                          child: Center(
                            child: Text(
                              "${AppLocalizations.of(context).translate('rupee_sign')}" +
                                  "${totalAmount}",
                              style: AppTextStyle.headingStyle,
                            ),
                          ),
                        )),
                        Expanded(
                            child: CustomButton(
                                btnColor: Colors.green,
                                text: AppLocalizations.of(context)
                                    .translate('add_address'),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => AddressForm(
                                              amonut: "${totalAmount}",
                                            )),
                                  );
                                })),
                      ],
                    ),
                  ))));
  }
}
