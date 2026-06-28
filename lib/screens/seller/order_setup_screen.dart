import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/constents.dart';

class OrderSetupScreen extends StatefulWidget {
  final String id;
  final String orderStatus;
  final String paymentStatus;

  const OrderSetupScreen({
    super.key,
    required this.id,
    required this.orderStatus,
    required this.paymentStatus,
  });

  @override
  State<OrderSetupScreen> createState() => _OrderSetupScreenState();
}

class _OrderSetupScreenState extends State<OrderSetupScreen> {
  // Variables to hold selected values for dropdowns
  String? _selectedOrderStatus;
  String? _selectedPaymentStatus;

  // Options for the first dropdown (Order Status)
  final List<String> _orderStatusOptions = [
    'Pending',
    'Confirm',
    'Cancelled',
    'Delivered',
    'Returned'
  ];

  // Options for the second dropdown (Payment Status)
  final List<String> _paymentStatusOptions = ['Paid', 'Unpaid'];

  @override
  void initState() {
    super.initState();
    // Set initial dropdown values based on the arguments passed to the widget
    _selectedOrderStatus = widget.orderStatus;
    _selectedPaymentStatus = widget.paymentStatus;
  }

  Future<void> _submitForm() async {
    var apiProvider = Provider.of<UserProvider?>(context, listen: false);
    dynamic payloadObj = {
      'id': widget.id,
      'status': _selectedOrderStatus,
      'payment_status': _selectedPaymentStatus
    };

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(apiProvider!.loginSignup(
            true,
            Constants.baseUrl,
            Constants.sellerChangeOrderStatus,
            payloadObj,
            null,
            "upload_photos[]")),
      );

      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          Fluttertoast.showToast(
            msg: jsonData['message'],
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0,
          );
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
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            icon: Icon(Icons.arrow_back)),
        backgroundColor: AppColors.appThemColorColor,
        elevation: 1.0,
        iconTheme: const IconThemeData(color: Colors.white),
        actionsIconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          AppLocalizations.of(context).translate('order_setup'),
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // First Dropdown (Order Status)
            Text(
              AppLocalizations.of(context).translate('order_status'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedOrderStatus,
              items: _orderStatusOptions.map((String status) {
                return DropdownMenuItem<String>(
                  value: status,
                  child: Text(status),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedOrderStatus = newValue;
                });
                // Automatically submit the form when the value is changed
                _submitForm();
              },
              decoration: const InputDecoration(
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 10),
              ),
              hint: Text(AppLocalizations.of(context)
                  .translate('select_order_status')),
            ),
            const SizedBox(height: 20),

            // Second Dropdown (Payment Status)
            Text(
              AppLocalizations.of(context).translate('payment_status'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedPaymentStatus,
              items: _paymentStatusOptions.map((String status) {
                return DropdownMenuItem<String>(
                  value: status,
                  child: Text(status),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedPaymentStatus = newValue;
                });
                // Automatically submit the form when the value is changed
                _submitForm();
              },
              decoration: const InputDecoration(
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 10),
              ),
              hint: Text(AppLocalizations.of(context)
                  .translate('select_payment_status')),
            ),
          ],
        ),
      ),
    ));
  }
}
