// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import 'package:sjdvs/main.dart';

import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';

class PayPuja extends StatefulWidget {
  final String Amount;
  final String id;
  final String price;
  final String date;
  final String time;

  const PayPuja({
    Key? key,
    required this.Amount,
    required this.id,
    required this.price,
    required this.date,
    required this.time,
  }) : super(key: key);

  @override
  _PayPujaState createState() => _PayPujaState();
}

class _PayPujaState extends State<PayPuja> {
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

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    _saveTransactionId(response.paymentId!);
  }

  void _handlePaymentError(PaymentFailureResponse response) {}

  void _handleExternalWallet(ExternalWalletResponse response) {}

  void _saveTransactionId(
    String transactionId,
  ) async {
    print("===kkkk==puja_book_successfully=====");
    // var amount = int.tryParse(widget.Amount) ?? 0;
    try {
      var response = await http
          .post(Uri.parse(Constants.baseUrl + Constants.bookPooja), headers: {
        'Authorization': 'Bearer ${Constants.box.read("access_token")}',
      }, body: {
        'transaction_id': transactionId,
        "puja_id": "${widget.id}",
        "price_type": "${widget.price}",
        'date': widget.date,
        'time': widget.time,
        'payment_status': 'Paid',
        'payment_method': 'Razorpay'
      });

      print("======${response.body}===");
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['success']) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)
                  .translate('puja_book_successfully')),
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
      'key': Constants.razorpaykey,
      'amount': amount * 100, // Amount in paise
      'name': 'Astro Sane',
      'description': 'Pay for Astrosane',
      'prefill': {
        'contact': '${Constants.box.read("phone")}',
        'email': 'astrosanevns@gmail.com'
      },
      'external': {
        'wallets': ['paytm']
      }
    };
    try {
      _razorpay.open(options);
    } catch (e) {
      print("===$e====eroir===");
    }
  }

  @override
  Widget build(BuildContext context) {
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
