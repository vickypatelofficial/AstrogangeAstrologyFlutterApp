import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:provider/provider.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/auth/otp_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final bool isSeller;

  const ForgotPasswordScreen({super.key, required this.isSeller});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  FocusNode _emailFocusNode = FocusNode();
  TextEditingController _emailController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailFocusNode.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    var apiProvider = Provider.of<UserProvider?>(context, listen: false);
    dynamic payloadObj = {
      'email': _emailController.text.trim(),
    };

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(apiProvider!.loginSignup(
            false,
            Constants.baseUrl,
            widget.isSeller
                ? Constants.sellerForgetPassword
                : Constants.forgotPassword,
            payloadObj,
            null,
            "upload_photos[]")),
      );

      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => OtpScreen(
                      isSeller: widget.isSeller,
                      email: _emailController.text.trim(),
                      otp: "${jsonData['data']}",
                    )),
          );
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(jsonData['message']),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(jsonData['message']),
            backgroundColor: Colors.red,
          ));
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
        title: Text(AppLocalizations.of(context).translate('forgot_password')),
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.8,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  height: 150,
                  width: 150,
                ),
                SizedBox(height: 10),
                Text(
                  AppLocalizations.of(context).translate('forgot_password'),
                  style: AppTextStyle.titleStyle
                      .copyWith(color: AppColors.appThemColorColor),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          isDense: true,
                          filled: true,
                          labelText: AppLocalizations.of(context)
                              .translate('email_id'),
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          labelStyle: AppTextStyle.subtitleStyle,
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
                                .translate('please_enter_email');
                          }
                          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                              .hasMatch(value)) {
                            return AppLocalizations.of(context)
                                .translate('please_enter_valid_email');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      CustomButton(
                        text: AppLocalizations.of(context).translate('submit'),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _submitForm();
                          }
                        },
                      ),
                      SizedBox(height: 70),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
