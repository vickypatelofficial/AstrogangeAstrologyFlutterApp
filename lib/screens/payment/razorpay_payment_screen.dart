import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:sjdvs/main.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';

class RazorpayPaymentScreen extends StatefulWidget {
  final Function(String) updateBalance; // Change the type to a function

  RazorpayPaymentScreen({required this.updateBalance});

  @override
  _RazorpayPaymentScreenState createState() => _RazorpayPaymentScreenState();
}

class _RazorpayPaymentScreenState extends State<RazorpayPaymentScreen> {
  late Razorpay _razorpay;
  bool _paymentSuccess = false;
  TextEditingController _amountController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _initializeRazorpay();
  }

  @override
  void dispose() {
    _razorpay.clear();
    _amountController.dispose();
    super.dispose();
  }

  void _initializeRazorpay() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    setState(() {
      _paymentSuccess = true;
    });

    _saveTransactionId(response.paymentId!);
  }

  void _handlePaymentError(PaymentFailureResponse response) {}

  void _handleExternalWallet(ExternalWalletResponse response) {}

  void _saveTransactionId(String transactionId) async {
    var amount = int.tryParse(_amountController.text) ?? 0;
    try {
      var response = await http.post(
        Uri.parse(Constants.baseUrl + Constants.walletRecharge),
        headers: {
          'Authorization': 'Bearer ${Constants.box.read("access_token")}',
        },
        body: {
          'transaction_id': transactionId,
          'user_id': '${Constants.box.read("user_id")}',
          'amount': "${amount}",
          'payment_type': 'credit',
        },
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['success']) {
          Constants.box.write("my_ballence", data['data']['my_ballence']);

          setState(() {});
          Future.delayed(Duration(seconds: 2), () {
            widget.updateBalance("${data['data']['my_ballence']}");
            // Pop the current screen
            Navigator.of(context).pop();
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content:
                  Text(AppLocalizations.of(context).translate('balanceAdded')),
            ),
          );
        }
      } else {}
    } catch (e) {}
  }

  void _startPayment() {
    var amount = int.tryParse(_amountController.text) ?? 0;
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
    } catch (e) {}
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).translate('addBalance')),
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle:
            AppTextStyle.headingStyle.copyWith(color: AppColors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              Image.asset(
                'assets/images/logo.png',
                height: 150,
                width: 150,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context).translate('amount'),
                  fillColor: Colors.white,
                  isDense: true,
                  filled: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  labelStyle: AppTextStyle.subtitleStyle,
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 2,
                      color: AppColors.appThemColorColor,
                    ),
                  ),
                  errorBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 2,
                      color: AppColors.appThemColorColor,
                    ),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 2,
                      color: AppColors.appThemColorColor,
                    ),
                  ),
                  focusedErrorBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      width: 2,
                      color: AppColors.appThemColorColor,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppLocalizations.of(context)
                        .translate('enterAmount');
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _paymentSuccess
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          _startPayment();
                        }
                      },
                child: Text(_paymentSuccess
                    ? AppLocalizations.of(context).translate('paymentSuccess')
                    : AppLocalizations.of(context).translate('payNow')),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
