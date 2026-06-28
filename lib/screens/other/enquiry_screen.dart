import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/screens/payment/payment_service.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/widgets/shadow_container.dart';

class EnquiryForm extends StatefulWidget {
  final argu;
  const EnquiryForm({Key? key, required this.argu});

  @override
  State<EnquiryForm> createState() => _EnquiryFormState();
}

class _EnquiryFormState extends State<EnquiryForm> {
  FocusNode _nameFocusNode = FocusNode();
  FocusNode _messageFocusNode = FocusNode();
  FocusNode _contactFocusNode = FocusNode();
  FocusNode _emailFocusNode = FocusNode();

  TextEditingController _messageController = TextEditingController();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _contactController = TextEditingController();
  TextEditingController _emailController = TextEditingController();

  TextEditingController _amonutController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  RazorpayService _razorpayService = RazorpayService();
  @override
  void initState() {
    _razorpayService.initializeRazorpay(context);
    super.initState();
  }

  @override
  void dispose() {
    _razorpayService.clear();
    _nameFocusNode.dispose();
    _contactFocusNode.dispose();
    _emailFocusNode.dispose();
    _messageFocusNode.dispose();
    _nameController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    _amonutController.dispose();

    super.dispose();
  }
Future<void> _submitForm(UserProvider apiProvider) async {
  try {
    // ✅ Pehle keyboard ko close kar do
    FocusScope.of(context).unfocus();

    String? paymentSuccess = await _razorpayService.openCheckout(
      amount: int.parse(_amonutController.text.trim()),
    );

    if (paymentSuccess != null) {
      dynamic payloadObj2 = {
        'email': _emailController.text.trim(),
        'name': _nameController.text.trim(),
        'phone': _contactController.text.trim(),
        'message': _messageController.text.trim(),
        'type': "donation",
        'payment_method': 'Razorpay',
        'payment_status': 'Paid',
        'transaction_id': '$paymentSuccess',
        'amount': _amonutController.text.trim()
      };

      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(
          apiProvider.loginSignup(
              false,
              Constants.baseUrl,
              Constants.contact,
              payloadObj2,
              null,
              "upload_photos[]"),
        ),
      );

      // ✅ API Response ke baad keyboard dismiss karna
      FocusScope.of(context).unfocus();

      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          Future.delayed(Duration(seconds: 1), () {
            Navigator.pushNamedAndRemoveUntil(
                context, HomeScreen.routeName, (route) => false);
          });
          Fluttertoast.showToast(
            msg: jsonData['message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.SNACKBAR,
            timeInSecForIosWeb: 2,
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );
        } else {
          Fluttertoast.showToast(
            msg: jsonData['message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.SNACKBAR,
            timeInSecForIosWeb: 2,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      }
    } else {
      Fluttertoast.showToast(
        msg: "Payment was not successful.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.SNACKBAR,
        timeInSecForIosWeb: 2,
        backgroundColor: const Color.fromRGBO(244, 67, 54, 1),
        textColor: Colors.white,
      );
    }
  } catch (e) {
    Fluttertoast.showToast(
      msg: "Error submitting form: $e",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.SNACKBAR,
      timeInSecForIosWeb: 2,
      backgroundColor: const Color.fromRGBO(244, 67, 54, 1),
      textColor: Colors.white,
    );
  }
}

  Future<void> _submitForm2(UserProvider apiProvider) async {
    dynamic payloadObj = {
      'email': _emailController.text.trim(),
      'name': _nameController.text.trim(),
      'phone': _contactController.text.trim(),
      'message': _messageController.text.trim(),
      'type': 'contact'
    };

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(apiProvider.loginSignup(
            false,
            Constants.baseUrl,
            Constants.contact,
            payloadObj,
            null,
            "upload_photos[]")),
      );

      FocusScope.of(context).unfocus();
      print("=====apiResponse=====$apiResponse======");

      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          Future.delayed(Duration(milliseconds: 800), () {
            Navigator.pushNamedAndRemoveUntil(
                context, HomeScreen.routeName, (route) => false);
          });
          Fluttertoast.showToast(
            msg: jsonData['message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.SNACKBAR,
            timeInSecForIosWeb: 2,
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );
        } else {
          Fluttertoast.showToast(
            msg: jsonData['message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.SNACKBAR,
            timeInSecForIosWeb: 2,
            backgroundColor: Colors.red,
            textColor: Colors.white,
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
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: AppTextStyle.headingStyle.copyWith(color: Colors.white),
        title: Text("${widget.argu['title']}"),
      ),
      body: Consumer<UserProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(10),
            child: Form(
              key: _formKey,
              child: ShadowContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          widget.argu['title'] == "Donation"
                              ? SizedBox(height: 0)
                              : Center(
                                  child: Text(
                                    AppLocalizations.of(context)
                                        .translate('enquiry'),
                                    style: AppTextStyle.headingStyle,
                                  ),
                                ),
                          SizedBox(height: 20),
                          TextFormField(
                            controller: _nameController,
                            focusNode: _nameFocusNode,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              isDense: true,
                              filled: true,
                              labelText: AppLocalizations.of(context)
                                  .translate('name'),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 15),
                              labelStyle: AppTextStyle.subtitleStyle,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 1,
                                  color: AppColors.grey,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)
                                    .translate('enter_name');
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
                          TextFormField(
                            controller: _emailController,
                            focusNode: _emailFocusNode,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              isDense: true,
                              filled: true,
                              labelText: AppLocalizations.of(context)
                                  .translate('email'),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 15),
                              labelStyle: AppTextStyle.subtitleStyle,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 1,
                                  color: AppColors.grey,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)
                                    .translate('enter_email');
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
                          TextFormField(
                            controller: _contactController,
                            focusNode: _contactFocusNode,
                            keyboardType: TextInputType.phone,
                            maxLength: 10,
                            decoration: InputDecoration(
                              counterText: "",
                              isDense: true,
                              fillColor: Colors.white,
                              filled: true,
                              labelText: AppLocalizations.of(context)
                                  .translate('contact_number'),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 15),
                              labelStyle: AppTextStyle.subtitleStyle,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 1,
                                  color: AppColors.grey,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)
                                    .translate('enter_contact');
                              }
                              return null;
                            },
                          ),
                          widget.argu['title'] == "Donation"
                              ? SizedBox(height: 15)
                              : SizedBox(height: 0),
                          widget.argu['title'] == "Donation"
                              ? TextFormField(
                                  controller: _amonutController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    counterText: "",
                                    isDense: true,
                                    fillColor: Colors.white,
                                    filled: true,
                                    labelText: AppLocalizations.of(context)
                                        .translate('amount'),
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 15),
                                    labelStyle: AppTextStyle.subtitleStyle,
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                        width: 1,
                                        color: AppColors.grey,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                        width: 2,
                                        color: AppColors.appThemColorColor,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                        width: 2,
                                        color: AppColors.appThemColorColor,
                                      ),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                        width: 2,
                                        color: AppColors.appThemColorColor,
                                      ),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return AppLocalizations.of(context)
                                          .translate('enter_amount');
                                    }
                                    return null;
                                  },
                                )
                              : SizedBox(
                                  height: 0,
                                ),
                          SizedBox(height: 15),
                          TextFormField(
                            controller: _messageController,
                            focusNode: _messageFocusNode,
                            keyboardType: TextInputType.text,
                            minLines: 3,
                            maxLines: null,
                            decoration: InputDecoration(
                              isDense: true,
                              fillColor: Colors.white,
                              filled: true,
                              labelText: AppLocalizations.of(context)
                                  .translate('message'),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 15),
                              labelStyle: AppTextStyle.subtitleStyle,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 1,
                                  color: AppColors.grey,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)
                                    .translate('enter_message');
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
                          SizedBox(height: 15),
                          CustomButton(
                            text: AppLocalizations.of(context)
                                .translate('submit'),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                widget.argu['type'] == "Donation"
                                    ? _submitForm(provider)
                                    : _submitForm2(provider);
                              }
                            },
                          ),
                          SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ));
  }
}
