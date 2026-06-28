import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/order_detail_response.dart';
import 'package:sjdvs/utils/constents.dart';

import '../../services/base_client.dart';

class OrderDetailPage extends StatefulWidget {
  final String orderId;

  const OrderDetailPage({super.key, required this.orderId});

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  bool isLoading = true;
  OrderDetailResponse? orderModel;
  BaseClient baseClient = BaseClient();

  @override
  void initState() {
    super.initState();
    getOrderList();
  }

  Future<void> getOrderList() async {
    final response = await baseClient.get(
        true, Constants.baseUrl, Constants.orderList + "?id=${widget.orderId}");

    print("==getOrderList===${response}===");

    final decoded = jsonDecode(response); // ✅ parse JSON string to Map
    orderModel = OrderDetailResponse.fromJson(decoded);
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
    appBar: AppBar(
      title: const Text('Order Details'),
      backgroundColor: Colors.deepOrange,
    ),
    body: isLoading
        ? const Center(
            child: CircularProgressIndicator(),
          )
        : orderModel?.data == null || orderModel!.data!.orderDetail!.isEmpty
            ? Center(
                child: Text(AppLocalizations.of(context)
                    .translate('no_orders_message')),
              )
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                         /// Order Info
                        _buildSectionTitle("Order Info"),
                        _buildInfoRow("Order Code",  orderModel!.data!.orderCode ?? ''),
                        _buildInfoRow("Status",  orderModel!.data!.status ?? ''),
                        _buildInfoRow(
                            "Payment Method",  orderModel!.data!.paymentMethod ?? ''),
                        _buildInfoRow(
                            "Payment Status",  orderModel!.data!.paymentStatus ?? ''),
                        _buildInfoRow(
                            "Transaction ID",  orderModel!.data!.transactionId ?? 'N/A'),
                        const SizedBox(height: 16),

                        /// Buyer Info
                        _buildSectionTitle("Buyer Info"),
                        _buildInfoRow(
                            "Name",  orderModel!.data!.address?.name ?? 'Not available'),
                        _buildInfoRow(
                            "Phone",  orderModel!.data!.address?.phone ?? 'Not available'),
                        _buildInfoRow(
                            "Address",  orderModel!.data!.address?.address ?? 'Not available'),
                        _buildInfoRow(
                            "Pincode",  orderModel!.data!.address?.pincode ?? 'Not available'),

                        const SizedBox(height: 20),
                     

                        /// Product Info
                        ...List.generate( orderModel!.data!.orderDetail?.length ?? 0, (index) {
                          final orderDetail =  orderModel!.data!.orderDetail![index];
                          final product = orderDetail.product;
                          if (product == null) return const SizedBox();

                          return Card(
                            margin: const EdgeInsets.only(bottom: 20),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 4,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildSectionTitle("Product Info"),
                                  if (product.image != null)
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        '${Constants.imageBaseUrl}${product.image}',
                                        height: 200,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  const SizedBox(height: 16),
                                  _buildInfoRow("Title", product.title ?? ''),
                                  _buildInfoRow("Price", "₹${product.price}"),
                                  _buildInfoRow("Deleted Price",
                                      "₹${product.deletedPrice}"),
                                  _buildInfoRow("Quantity",
                                      "${orderDetail.quantity ?? 0}"),
                                  const SizedBox(height: 16),
                                  _buildSectionTitle("Description"),
                                  Html(data: product.description ?? ''),
                                ],
                              ),
                            ),
                          );
                        }),
                      ]
                    
                  ),
                ),
              ),
  ));
}


  /// Helper Widgets
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.deepOrange,
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text("$label:")),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  String _removeHtmlTags(String htmlText) {
    final RegExp exp = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: true);
    return htmlText.replaceAll(exp, '');
  }
}
