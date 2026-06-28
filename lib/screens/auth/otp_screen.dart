import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/screens/auth/confirm_password.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/widgets/custom_btn.dart';

class OtpScreen extends StatefulWidget {
  final bool isSeller;
  final String email;
  final String otp;

  const OtpScreen(
      {super.key,
      required this.email,
      required this.otp,
      required this.isSeller});
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  FocusNode _otpFocusNode = FocusNode();
  TextEditingController otpController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _otpFocusNode.dispose();
    otpController.dispose();
    super.dispose();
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
        title: Text(AppLocalizations.of(context).translate('OTP')),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 120,
              width: 120,
            ),
            SizedBox(height: 10),
            Text(
              AppLocalizations.of(context).translate('OTP'),
              style: AppTextStyle.titleStyle
                  .copyWith(color: AppColors.appThemColorColor),
            ),
            SizedBox(height: 4),
            Text(
              AppLocalizations.of(context).translate('otp_sent_message'),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: otpController,
                    focusNode: _otpFocusNode,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      isDense: true,
                      filled: true,
                      labelText: AppLocalizations.of(context).translate('OTP'),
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
                            .translate('please_enter_otp');
                      }

                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  CustomButton(
                    text: AppLocalizations.of(context).translate('submit'),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Form is valid, perform login action here
                        String email = otpController.text.trim();
                        if (email == "${widget.otp}") {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("OTP Matched"),
                              backgroundColor: Colors.green,
                            ),
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ConfimPasswordScreen(
                                      isSeller: widget.isSeller,
                                      email: '${widget.email}',
                                    )),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text("Please enter valid otp"),
                            backgroundColor: Colors.red,
                          ));
                        }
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
    ));
  }
}
