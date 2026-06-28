import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:sjdvs/utils/constents.dart';
import 'dart:async';

class RazorpayService {
  late Razorpay _razorpay;
  late BuildContext _context;
  Completer<String?> _paymentCompleter = Completer<String?>();

  void initializeRazorpay(BuildContext context) {
    _razorpay = Razorpay();
    _context = context;

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    // Fluttertoast.showToast(msg: "Payment Successful: ${response.paymentId}");
    _paymentCompleter.complete(response.paymentId);
    _razorpay.clear();
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Fluttertoast.showToast(msg: "Payment Error: ${response.message}");
    _paymentCompleter.complete(null);
    _razorpay.clear();
  }

  void clear() {
    _razorpay.clear();
  }

  Future<String?> openCheckout({
    required int amount,
  }) async {
    _paymentCompleter = Completer<String?>(); // Reset the completer before each payment attempt

    try {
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
      _razorpay.open(options);
      return await _paymentCompleter.future;
    } catch (e) {
      Fluttertoast.showToast(msg: "Error in Razorpay payment: $e");
      return null;
    }
  }
}
