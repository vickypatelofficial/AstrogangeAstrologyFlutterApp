// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:http/http.dart' as http;
import 'package:razorpay_flutter/razorpay_flutter.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';

class OrderPlacePayment2 extends StatefulWidget {
  final String Amount;
  final String productId;
  final String quantity; // Change the type to a function
  const OrderPlacePayment2({
    Key? key,
    required this.Amount,
    required this.productId,
    required this.quantity,
  }) : super(key: key);

  @override
  _OrderPlacePayment2State createState() => _OrderPlacePayment2State();
}

class _OrderPlacePayment2State extends State<OrderPlacePayment2> {
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();
    _initializeRazorpay();
    _startPayment();
  }

  @override
  void dispose() {
    _razorpay.clear();

    super.dispose();
  }

  void _initializeRazorpay() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    _saveTransactionId(response.paymentId!);
  }

  void _handlePaymentError(PaymentFailureResponse response) {}

  void _handleExternalWallet(ExternalWalletResponse response) {}

  void _saveTransactionId(
    String transactionId,
  ) async {
    var amount = int.tryParse(widget.Amount) ?? 0;
    try {
      var response = await http
          .post(Uri.parse(Constants.baseUrl + Constants.order), headers: {
        'Authorization': 'Bearer ${Constants.box.read("access_token")}',
      }, body: {
        'transaction_id': transactionId,
        'payment_method': 'razorpay',
        'payment_status': "paid",
        'product_id': '${widget.productId}',
        'quantity': '${widget.quantity}',
      });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['success']) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)
                  .translate('order_placed_successfully')),
            ),
          );
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen()),
            (route) => false,
          );
        }
      } else {}
    } catch (e) {}
  }

  void _startPayment() {
    var amount = int.tryParse(widget.Amount) ?? 0;
    if (amount <= 0) {
      // Show error message for invalid amount
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text(AppLocalizations.of(context).translate('enterValidAmount')),
        ),
      );
      return;
    }

    var options = {
      'key': '${Constants.razorpaykey}',
      'amount': amount * 100, // Amount in paise
      'name': 'Astro Sane',
      'description': 'Pay for Astrosane',
      'prefill': {
        'contact': '${Constants.box.read("phone")}',
        'email': '${Constants.box.read("email")}'
      },
      'external': {
        'wallets': ['paytm']
      }
    };
    try {
      _razorpay.open(options);
    } catch (e) {}
  }

  @override
  Widget build(BuildContext context) {
    // _saveTransactionId("879898");

    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).translate("Make_Payment")),
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle:
            AppTextStyle.headingStyle.copyWith(color: AppColors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [],
        ),
      ),
    ));
  }
}
