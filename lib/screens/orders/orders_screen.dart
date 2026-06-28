import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/main.dart';

import 'package:sjdvs/models/order_modal.dart';
import 'package:sjdvs/screens/orders/components/order_tile.dart';
import 'package:sjdvs/screens/orders/order_detail.dart';
import 'package:sjdvs/services/base_client.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  _OrdersScreenState createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  bool isLoading = true;
  OrderModal? orderModel;
  BaseClient baseClient = BaseClient();

  @override
  void initState() {
    super.initState();
    getOrderList();
  }

  Future<void> getOrderList() async {
    final apiResponse =
        await baseClient.get(true, Constants.baseUrl, Constants.orderList);

    print("==getOrderList===${jsonEncode(apiResponse)}====");
    orderModel = orderModalFromJson(apiResponse);
    isLoading = false;
    setState(() {});
  }

  Future<void> _refreshOrders() async {
    setState(() {
      isLoading = true;
    });
    await getOrderList();
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: AppTextStyle.headingStyle.copyWith(color: Colors.white),
        title: Text(AppLocalizations.of(context).translate('my_orders')),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : orderModel!.data!.isEmpty
              ? Center(
                  child: Text(AppLocalizations.of(context)
                      .translate('no_orders_message')),
                )
              : RefreshIndicator(
                  onRefresh: _refreshOrders, // Added Refresh functionality
                  child: SingleChildScrollView(
                    physics:
                        AlwaysScrollableScrollPhysics(), // Ensures it scrolls even if content is less
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: orderModel!.data!.length,
                        itemBuilder: (_, i) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OrderDetailPage(
                                      orderId: "${orderModel!.data![i].id}"),
                                ),
                              );
                            },
                            child: OrderTile(
                              productTitle:
                                  orderModel!.data![i].orderCode.toString(),
                              expectedDeleveryDate:
                                  orderModel!.data![i].createdAt!,
                              status:
                                  orderModel!.data![i].paymentStatus.toString(),
                              orderAmount: "",
                              orderNote: "",
                              paymentStatus:
                                  orderModel!.data![i].paymentStatus.toString(),
                              paymentType:
                                  orderModel!.data![i].paymentMethod.toString(),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
    ));
  }
}
