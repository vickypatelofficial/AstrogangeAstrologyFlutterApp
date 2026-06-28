import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/register_response.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/auth/forgot_password_screen.dart';
import 'package:sjdvs/screens/seller/seller_dashboard.dart';
import 'package:sjdvs/screens/seller/seller_registration.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class SellerLoginPage extends StatefulWidget {
  static const String routeName = "seller_login_page";

  const SellerLoginPage({super.key});

  @override
  State<SellerLoginPage> createState() => _SellerLoginPageState();
}

class _SellerLoginPageState extends State<SellerLoginPage> {
  ValueNotifier<int> userType = ValueNotifier(0);

  final TextEditingController fullname = TextEditingController();

  FocusNode _emailFocusNode = FocusNode();
  FocusNode _passFocusNode = FocusNode();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();
  bool _passwordVisible = false;
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailFocusNode.dispose();
    _passFocusNode.dispose();
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    var apiProvider = Provider.of<UserProvider?>(context, listen: false);
    dynamic payloadObj = {
      'email': _emailController.text.trim(),
      'password': _passController.text.trim()
    };

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(apiProvider!.loginSignup(
            false,
            Constants.baseUrl,
            Constants.sellerLogin,
            payloadObj,
            null,
            "upload_photos[]")),
      );

      if (apiResponse != null) {
        RegisterResponse response = registerResponseFromJson(apiResponse);

        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          Constants.box.write("userType", "Seller");
          Constants.box.write("access_token", response.data!.token);
          Constants.box.write("email", response.data!.email);
          Constants.box.write("user_id", response.data!.id);
          Constants.box.write("phone", response.data!.phone);
          Constants.box.write("name", response.data!.name);
          Constants.box.write("store_name", response.data!.storeName);
          Constants.box.write("store_address", response.data!.storeAddress);
          Constants.box.write("gst_number", response.data!.gstNumber);
          Constants.box.write("store_logo", response.data!.storeLogo);
          Constants.box.write("store_banner", response.data!.storeBanner);
          Navigator.pushNamedAndRemoveUntil(
              context, SellerDashboardScreen.routeName, (route) => false);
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
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle:
              AppTextStyle.headingStyle.copyWith(color: Colors.white),
          title: Text(AppLocalizations.of(context).translate('login')),
        ),
        body: SafeArea(
            child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Form(
              key: _formKey,
              child: Column(children: [
                SizedBox(height: 20),
                Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: 130,
                    width: 130,
                  ),
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    AppLocalizations.of(context).translate('seller_login'),
                    style: AppTextStyle.titleStyle
                        .copyWith(color: AppColors.appThemColorColor),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  AppLocalizations.of(context).translate('login_instruction'),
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
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                        autofillHints: [AutofillHints.email],
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)
                              .translate('email_id'),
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
                                .translate('email_empty_error');
                          }
                          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                              .hasMatch(value)) {
                            return AppLocalizations.of(context)
                                .translate('email_invalid_error');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: _passController,
                        focusNode: _passFocusNode,
                        autofillHints: [AutofillHints.password],
                        obscureText: !_passwordVisible,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          isDense: true,
                          filled: true,
                          labelText: AppLocalizations.of(context)
                              .translate('password'),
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
                                .translate('password_empty_error');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      CustomButton(
                        text: AppLocalizations.of(context).translate('login'),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _submitForm();
                          }
                        },
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppLocalizations.of(context)
                                .translate('forgot_password'),
                            style: TextStyle(
                                color: AppColors.appThemColorColor,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 5),
                          InkWell(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => ForgotPasswordScreen(
                                    isSeller: true,
                                  ),
                                ),
                              );
                            },
                            child: Text(
                              AppLocalizations.of(context)
                                  .translate('click_here'),
                              style: TextStyle(
                                  color: AppColors.appThemColorColor,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppLocalizations.of(context)
                                .translate('no_account'),
                          ),
                          SizedBox(width: 5),
                          InkWell(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => SellerSignupScreen(
                                    isUpdate: false,
                                  ),
                                ),
                              );
                            },
                            child: Text(
                              AppLocalizations.of(context)
                                  .translate('sign_up_here'),
                              style: TextStyle(
                                  color: AppColors.appThemColorColor,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ))));
  }
}
