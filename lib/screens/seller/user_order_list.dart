import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';

import 'package:sjdvs/providers/seller_provider.dart';

import 'package:sjdvs/screens/seller/view_order_detail.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class UserOrdersScreen extends StatefulWidget {
  final String api;
  final String status;
  const UserOrdersScreen({super.key, required this.status, required this.api});

  @override
  State<UserOrdersScreen> createState() => __UserOrdersScreenStateState();
}

class __UserOrdersScreenStateState extends State<UserOrdersScreen> {
  late int initialIndex;

  @override
  void initState() {
    super.initState();
    initialIndex = _getInitialIndex(widget.status);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SellerProvider>(context, listen: false)
          .fetchUserOrders(widget.api);
    });
  }

  // Determine the initial tab index based on the status
  int _getInitialIndex(String status) {
    switch (status) {
      case "Pending":
        return 1;
      case "Confirm":
        return 2;
      case "Cancelled":
        return 3;
      case "Delivered":
        return 4;
      case "Returned":
        return 5;
      case "All":
      default:
        return 0;
    }
  }

  Future<void> _refreshOrders() async {
    await Provider.of<SellerProvider>(context, listen: false)
        .fetchOrders(widget.api);
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle:
            AppTextStyle.headingStyle.copyWith(color: AppColors.white),
        title: Text(AppLocalizations.of(context).translate('orders')),
      ),
      body: Consumer<SellerProvider>(builder: (context, provider, _) {
        if (provider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        return SafeArea(
          child: DefaultTabController(
            length: 6,
            initialIndex: initialIndex,
            child: Column(
              children: <Widget>[
                ButtonsTabBar(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  backgroundColor: Colors.red,
                  unselectedBackgroundColor: Colors.grey[300],
                  unselectedLabelStyle: const TextStyle(color: Colors.black),
                  labelStyle: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                  tabs: [
                    Tab(text: AppLocalizations.of(context).translate('all')),
                    Tab(
                        text:
                            AppLocalizations.of(context).translate('pending')),
                    Tab(
                        text:
                            AppLocalizations.of(context).translate('confirm')),
                    Tab(
                        text: AppLocalizations.of(context)
                            .translate('cancelled')),
                    Tab(
                        text: AppLocalizations.of(context)
                            .translate('delivered')),
                    Tab(
                        text:
                            AppLocalizations.of(context).translate('returned')),
                  ],
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _refreshOrders,
                    child: TabBarView(
                      children: <Widget>[
                        buildOrderList(provider, "All"),
                        buildOrderList(provider, "Pending"),
                        buildOrderList(provider, "Confirm"),
                        buildOrderList(provider, "Cancelled"),
                        buildOrderList(provider, "Delivered"),
                        buildOrderList(provider, "Returned"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    ));
  }

  Widget buildOrderList(SellerProvider provider, String status) {
    var filteredOrders = provider.userOrdersResponse.data?.where((order) {
          return status == "All" || order.status == status;
        }).toList() ??
        [];

    if (filteredOrders.isEmpty) {
      return Center(
          child:
              Text(AppLocalizations.of(context).translate('no_orders_found')));
    }

    return ListView.builder(
      padding: EdgeInsets.all(10),
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        var order = filteredOrders[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                              AppLocalizations.of(context)
                                  .translate('order_code'),
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(width: 8),
                          Text(order.orderCode ?? "",
                              style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        "${AppLocalizations.of(context).translate('order_date')} ${order.createdAt == null ? "" : DateFormat('dd MMM yyyy hh:mm a').format(DateTime.parse(order.createdAt.toString()))}",
                      ),
                      SizedBox(height: 10),
                      Text(
                          "${AppLocalizations.of(context).translate('order_status')} ${order.status}"),
                      SizedBox(height: 10),
                      Text(
                        "${AppLocalizations.of(context).translate('payment_method')} ${(order.paymentMethod == 'COD' ? AppLocalizations.of(context).translate('payment_method_cod') : order.paymentMethod)}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Text(
                    '₹ ${order.orderDetail!.first.amount}',
                    style: TextStyle(
                        fontSize: 20, color: AppColors.appThemColorColor),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  color: AppColors.appThemColorColor,
                  borderRadius: BorderRadius.circular(5)),
              child: TextButton(
                child: Text(
                    AppLocalizations.of(context).translate('view_details'),
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                onPressed: () async {
                  // jahan se aap push kar rahe ho
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ViewOrderDetailsView(orderDetail: order),
                    ),
                  ).then((value) {
                    // yaha aapka API call
                    provider.fetchUserOrders(widget.api);
                  });
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
