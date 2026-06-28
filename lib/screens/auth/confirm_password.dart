import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/user_provider.dart';

import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';

class ConfimPasswordScreen extends StatefulWidget {
  final bool isSeller;
  final String email;

  const ConfimPasswordScreen(
      {super.key, required this.email, required this.isSeller});
  @override
  State<ConfimPasswordScreen> createState() => _ConfimPasswordScreenState();
}

class _ConfimPasswordScreenState extends State<ConfimPasswordScreen> {
  FocusNode _passFocusNode = FocusNode();

  TextEditingController _passController = TextEditingController();
  bool _passwordVisible = false;
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _passFocusNode.dispose();

    _passController.dispose();
    super.dispose();
  }

  Future<void> _submitForm(UserProvider apiProvider) async {
    dynamic payloadObj = {
      'password': _passController.text.trim(),
      "email": "${widget.email}"
    };

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(apiProvider.loginSignup(
            true,
            Constants.baseUrl,
            widget.isSeller
                ? Constants.sellerResetPassword
                : Constants.confirmPassword,
            payloadObj,
            null,
            "upload_photos[]")),
      );

      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          Navigator.pushNamedAndRemoveUntil(
              context, LoginPage.routeName, (route) => false);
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
        title: Text(AppLocalizations.of(context).translate('reset_password')),
      ),
      body: Consumer<UserProvider>(builder: (context, provider, _) {
        return SingleChildScrollView(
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
                    AppLocalizations.of(context).translate('reset_password'),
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
                          controller: _passController,
                          focusNode: _passFocusNode,
                          obscureText: !_passwordVisible,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            isDense: true,
                            filled: true,
                            labelText: AppLocalizations.of(context)
                                .translate('new_password'),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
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
                            suffixIcon: IconButton(
                              icon: Icon(
                                _passwordVisible
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: AppColors.appThemColorColor,
                              ),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible = !_passwordVisible;
                                });
                              },
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppLocalizations.of(context)
                                  .translate('please_enter_password');
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                        CustomButton(
                          text:
                              AppLocalizations.of(context).translate('submit'),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              _submitForm(provider);
                            }
                          },
                        ),
                        SizedBox(height: 50),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    ));
  }
}
