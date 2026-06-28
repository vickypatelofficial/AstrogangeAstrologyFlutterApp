import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/seller_provider.dart';
import 'package:sjdvs/screens/seller/order_setup_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/models/seller_orders_res.dart' as order2;

class ViewDetailsView extends StatefulWidget {
  final order2.Datum orderDetail;

  const ViewDetailsView({super.key, required this.orderDetail});

  @override
  State<ViewDetailsView> createState() => _ViewDetailsViewState();
}

class _ViewDetailsViewState extends State<ViewDetailsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SellerProvider>(context, listen: false)
          .fetchOrdersDetail("?id=${widget.orderDetail.id}");
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        backgroundColor: AppColors.appThemColorColor,
        elevation: 1.0,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          AppLocalizations.of(context).translate('order_details'),
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Consumer<SellerProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          } else {
            final order = provider.sellerOrderDetailRes.data!.first;
            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildOrderDetailSection(order),
                  _buildUserDetailSection(order),
                  _buildAddressDetailSection(order),
                  _buildActionButton(order, () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OrderSetupScreen(
                          id: order.id!.toString(), // Pass the order ID
                          orderStatus: order.status!, // Pass the order status
                          paymentStatus:
                              order.paymentStatus!, // Pass the payment status
                        ),
                      ),
                    );

                    // Check if the result is true or any other condition
                    if (result == true) {
                      provider
                          .fetchOrdersDetail("?id=${widget.orderDetail.id}");

                          provider.fetchDashboard();
                    }
                  }),
                ],
              ),
            );
          }
        },
      ),
    ));
  }

  Widget _buildOrderDetailSection(order) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).translate('order_details'),
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Divider(thickness: 2),
          SizedBox(height: 10),
          Text(
              '${AppLocalizations.of(context).translate('order_code')}: ${order.orderCode ?? ""}'),
          SizedBox(height: 10),
          Text(
              '${AppLocalizations.of(context).translate('payment_status')}: ${order.paymentStatus ?? ""}'),
          SizedBox(height: 10),
          Text(
              '${AppLocalizations.of(context).translate('order_status')}: ${order.status ?? ""}'),
          SizedBox(height: 10),
          Text(
              '${AppLocalizations.of(context).translate('amount')}: ₹ ${order.orderDetail?.first.amount ?? ""}'),
        ],
      ),
    );
  }

  Widget _buildUserDetailSection(order) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).translate('user_detail'),
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Divider(thickness: 2),
          SizedBox(height: 10),
          Text('${AppLocalizations.of(context).translate('name')}: ${order.userDetail?.name ?? ""}'),
          SizedBox(height: 10),
          Text('${AppLocalizations.of(context).translate('email')}: ${order.userDetail?.email ?? ""}'),
          SizedBox(height: 10),
          Text(
              '${AppLocalizations.of(context).translate('phone')}: ${order.userDetail?.phone ?? ""}'),
        ],
      ),
    );
  }

  Widget _buildAddressDetailSection(order) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).translate('address'),
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Divider(thickness: 2),
          SizedBox(height: 10),
          Text(
              '${AppLocalizations.of(context).translate('address')}: ${order.addressDetail?.address ?? ""}'),
          SizedBox(height: 10),
          Text(
              '${AppLocalizations.of(context).translate('pincode')}: ${order.addressDetail?.pincode ?? ""}'),
          SizedBox(height: 10),
          Text(
              '${AppLocalizations.of(context).translate('phone')}: ${order.addressDetail?.phone ?? ""}'),
        ],
      ),
    );
  }

  Widget _buildActionButton(order, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.appThemColorColor,
        ),
        padding: EdgeInsets.symmetric(horizontal: 100, vertical: 10),
        child: Text(
          AppLocalizations.of(context).translate('order_setup'),
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
