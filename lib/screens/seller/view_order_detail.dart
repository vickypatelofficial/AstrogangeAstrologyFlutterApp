import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/order_detail_modal.dart';
import 'package:sjdvs/providers/seller_provider.dart';
import 'package:sjdvs/screens/seller/order_setup_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/models/orders_list_modal.dart' as list;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:http/http.dart' as http;
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class ViewOrderDetailsView extends StatefulWidget {
  final list.Datum orderDetail;

  const ViewOrderDetailsView({super.key, required this.orderDetail});

  @override
  State<ViewOrderDetailsView> createState() => _ViewOrderDetailsViewState();
}

class _ViewOrderDetailsViewState extends State<ViewOrderDetailsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SellerProvider>(context, listen: false)
          .fetchUserOrdersDetail("?id=${widget.orderDetail.id}");
    });
  }

  Future<bool> changeOrderStatus({
    required String orderId,
    required String status,
    required String userNote,
  }) async {
    try {
      var headers = {'Authorization': 'Bearer ${Constants.box.read("access_token")}'};

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('${Constants.baseUrl}change_order_status'),
      );

      request.fields.addAll({
        'id': orderId,
        'status': status,
        'user_note': userNote,
      });

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var res = await response.stream.bytesToString();
        print(res);
        return true;
      } else {
        print(response.reasonPhrase);
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        backgroundColor: AppColors.appThemColorColor,
        elevation: 1.0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          AppLocalizations.of(context).translate('order_details'),
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Consumer<SellerProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else {
            final order = provider.orderDetailModel.data!;
            print("===order==$order");
            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildOrderDetailSection(order),
                  _buildUserDetailSection(order),
                  _buildAddressDetailSection(order),
                  // _buildActionButton(order, () async {
                  //   final result = await Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //       builder: (context) => OrderSetupScreen(
                  //         id: order.id?.toString() ?? "",
                  //         orderStatus: order.status ?? "",
                  //         paymentStatus: order.paymentStatus ?? "",
                  //       ),
                  //     ),
                  //   );

                  //   // if (result == true) {
                  //   //   provider.fetchOrdersDetail("?id=${widget.orderDetail.id}");
                  //   //   provider.fetchDashboard();
                  //   // }
                  // }),

                  if (order.status == "Pending")
                    ElevatedButton(
                      onPressed: () {
                        showChangeStatusDialog(context,
                            orderId: "${order.id}", provider: provider);
                      },
                      child: const Text("Change Status"),
                    ),
                ],
              ),
            );
          }
        },
      ),
    ));
  }

Future<void> showChangeStatusDialog(
  BuildContext context, {
  required String orderId,
  required SellerProvider provider,
}) async {
  final TextEditingController noteController = TextEditingController();

  final List<String> statuses = [
    "cancelled",
    "returned",
  ];

  String? selectedStatus;

  await showDialog(
    context: context,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text(
            AppLocalizations.of(context).translate("change_order_status"),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🔽 Dropdown
              DropdownButtonFormField<String>(
                value: selectedStatus,
                items: statuses
                    .map((status) => DropdownMenuItem(
                          value: status,
                          child: Text(
                            AppLocalizations.of(context).translate(status),
                            style: const TextStyle(fontSize: 14),
                          ),
                        ))
                    .toList(),
                onChanged: (val) => setState(() => selectedStatus = val),
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText:
                      AppLocalizations.of(context).translate("select_status"),
                ),
              ),
              const SizedBox(height: 12),
              // 📝 Reason field
              TextField(
                controller: noteController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: AppLocalizations.of(context)
                      .translate("reason_optional"),
                ),
                style: const TextStyle(fontSize: 14),
                maxLines: 2,
              ),
            ],
          ),
          actions: [
            TextButton(
              child: Text(
                AppLocalizations.of(context).translate("cancel"),
                style: const TextStyle(fontSize: 14),
              ),
              onPressed: () => Navigator.pop(ctx),
            ),
            ElevatedButton(
              child: Text(
                AppLocalizations.of(context).translate("confirm"),
                style: const TextStyle(fontSize: 14),
              ),
              onPressed: selectedStatus == null
                  ? null
                  : () async {
                      Navigator.pop(ctx); // close dialog

                      // 🔥 Show loading spinner
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) => const Center(
                          child: CircularProgressIndicator(),
                        ),
                      );

                      final success = await changeOrderStatus(
                        orderId: orderId,
                        status: selectedStatus!,
                        userNote: noteController.text.trim(),
                      );

                      Navigator.pop(context); // close loading
                      provider.fetchUserOrdersDetail("?id=$orderId");

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            success
                                ? AppLocalizations.of(context)
                                    .translate("order_status_updated")
                                : AppLocalizations.of(context)
                                    .translate("order_status_failed"),
                          ),
                        ),
                      );
                    },
            ),
          ],
        ),
      );
    },
  );
}


  Widget _buildOrderDetailSection(Data order) {
    return _sectionContainer(
      title: AppLocalizations.of(context).translate('order_details'),
      children: [
        _detailText('order_code', order.orderCode),
        _detailText('payment_status', order.paymentStatus),
        _detailText('order_status', order.status),
        _detailText('amount', "₹ ${order.orderDetail?.first.amount ?? 0}"),
      ],
    );
  }

  Widget _buildUserDetailSection(Data order) {
    final address = order.address;
    return _sectionContainer(
      title: AppLocalizations.of(context).translate('user_detail'),
      children: [
        _detailText('name', address?.name),
        _detailText('phone', address?.phone),
      ],
    );
  }

  Widget _buildAddressDetailSection(Data order) {
    final address = order.address;
    return _sectionContainer(
      title: AppLocalizations.of(context).translate('address'),
      children: [
        _detailText('address', address?.address),
        _detailText('pincode', address?.pincode),
        _detailText('phone', address?.phone),
      ],
    );
  }

  Widget _buildActionButton(Data order, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.appThemColorColor,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 10),
        child: Text(
          AppLocalizations.of(context).translate('order_setup'),
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }

  // 🔹 Reusable container for sections
  Widget _sectionContainer(
      {required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Divider(thickness: 2),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }

  // 🔹 Reusable text widget
  Widget _detailText(String key, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        '${AppLocalizations.of(context).translate(key)}: ${value ?? "N/A"}',
      ),
    );
  }
}
