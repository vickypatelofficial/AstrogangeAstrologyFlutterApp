import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/create_user_usecase.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/user_signup_response.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/home_screen.dart';

import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  FocusNode _nameFocusNode = FocusNode();
  FocusNode _contactFocusNode = FocusNode();
  FocusNode _addressFocusNode = FocusNode();
  FocusNode _genderFocusNode = FocusNode();
  FocusNode _emailFocusNode = FocusNode();
  FocusNode _passFocusNode = FocusNode();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _contactController = TextEditingController();
  TextEditingController _addressController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();
  bool _passwordVisible = false;
  bool _acceptPolicy = false;
  String _selectedGender = 'male';
  late CreateUserUseCase createUserUseCase;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _contactFocusNode.dispose();
    _addressFocusNode.dispose();
    _genderFocusNode.dispose();
    _emailFocusNode.dispose();
    _passFocusNode.dispose();
    _nameController.dispose();
    _contactController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  Future<void> _submitForm(UserProvider apiProvider) async {
    dynamic payloadObj = {
      'email': _emailController.text.trim(),
      'password': _passController.text.trim(),
      'name': _nameController.text.trim(),
      'phone': _contactController.text.trim(),
      'gender':
          '${_selectedGender == "male" ? "Male" : _selectedGender == "female" ? "Female" : "Transgender"}',
      'address': _addressController.text.trim(),
      'fcm_token': 'sdsas'
    };

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(apiProvider.loginSignup(
            false,
            Constants.baseUrl,
            Constants.register,
            payloadObj,
            null,
            "upload_photos[]")),
      );

      FocusScope.of(context).unfocus();
      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          signUp(_emailController.text.trim(), _passController.text.trim());
          var response = signupResponseFromJson(apiResponse);
          // Constants.box.write("access_token", response.data!.token);
          // Constants.box.write("email", response.data!.email);
          // Constants.box.write("user_id", response.data!.id);
          // Constants.box.write("phone", response.data!.phone);
          // Constants.box.write("my_ballence", response.data!.myBallence);
          // Constants.box.write("name", response.data!.name);
          // Constants.box.write("gender", response.data!.gender);
          // Constants.box.write("firstChat", response.data!.firstChat);
          // Constants.box.write("firstCall", response.data!.firstCall);
          // Constants.box.write("address", response.data!.address);
          // Constants.box.write("image", response.data!.image);
          // Constants.box.write("userType", "User");

          final responseData = response.data?.toJson();

          if (responseData != null) {
            // var data = UserEntity.fromApi(responseData, "User");

            // if (data != false) {
            //   final newUser = UserEntity(
            //       userId: data!.userId,
            //       isOnline: true,
            //       isTyping: false,
            //       userIdFirebase: "${data.userType}",
            //       userMobileNo:
            //          "91${data.userMobileNo}",
            //       userName: data.userName,
            //       userType: data.userType,
            //       firstCall: data.firstCall == null ? 0 : data.firstCall,
            //       firstChat: data.firstChat == null ? 0 : data.firstChat,
            //       profileImage: data.profileImage,
            //       walletBalace: data.walletBalace);
            //   await createUserUseCase.call(newUser);
            //   final box = UserEntityDataSource();
            //   await box.init();
            //   await box.addUserEntity(newUser);}
              Navigator.pushNamedAndRemoveUntil(
                  context, LoginPage.routeName, (route) => false);

              Fluttertoast.showToast(
                msg: jsonData['message'],
                backgroundColor: Colors.green,
                toastLength: Toast.LENGTH_LONG,
              );
            } else {}
          // }
        } else {
          FocusScope.of(context).unfocus();
          Fluttertoast.showToast(
            msg: jsonData['message'],
            backgroundColor: Colors.red,
            toastLength: Toast.LENGTH_LONG,
          );
        }
      }
    } catch (e) {
      FocusScope.of(context).unfocus();
    }
  }

  void signUp(String email, String password) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {}
  }

  @override
  Widget build(BuildContext context) {
    var localization =
        AppLocalizations.of(context); // Get the localization object

    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: AppTextStyle.headingStyle.copyWith(color: Colors.white),
        title: Text(localization.translate('register')), // Translate text
      ),
      body: Consumer<UserProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 10),
                  Text(
                    localization
                        .translate('registration_form'), // Translate text
                    style: AppTextStyle.titleStyle.copyWith(
                      color: AppColors.appThemColorColor,
                    ),
                  ),
                  SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      localization
                          .translate('fill_form_carefully'), // Translate text
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // TextFormField for Name...
                        TextFormField(
                          controller: _nameController,
                          focusNode: _nameFocusNode,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            labelText:
                                AppLocalizations.of(context).translate('name'),
                            fillColor: Colors.white,
                            isDense: true,
                            filled: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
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
                              return localization
                                  .translate('please_enter_name');
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),

                        TextFormField(
                          maxLength: 10,
                          controller: _contactController,
                          focusNode: _contactFocusNode,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            counterText: "",
                            labelText:
                                AppLocalizations.of(context).translate('phone'),
                            fillColor: Colors.white,
                            isDense: true,
                            filled: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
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
                              return localization
                                  .translate('please_enter_contact');
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),

// TextFormField for Address...
                        TextFormField(
                          controller: _addressController,
                          focusNode: _addressFocusNode,
                          keyboardType: TextInputType.streetAddress,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)
                                .translate('address'),
                            fillColor: Colors.white,
                            isDense: true,
                            filled: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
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
                              return localization
                                  .translate('please_enter_address');
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),

// DropdownButtonFormField for Gender...
                        DropdownButtonFormField<String>(
                          value: _selectedGender,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)
                                .translate('gender'),
                            fillColor: Colors.white,
                            isDense: true,
                            filled: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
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
                          items: [
                            for (String gender in [
                              'male',
                              'female',
                              'transgender'
                            ])
                              DropdownMenuItem<String>(
                                value: gender,
                                child: Text(localization.translate(gender)),
                              ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _selectedGender = value!;
                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return localization
                                  .translate('please_select_gender');
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: 10),

// TextFormField for Email ID...
                        TextFormField(
                          controller: _emailController,
                          focusNode: _emailFocusNode,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)
                                .translate('email_id'),
                            fillColor: Colors.white,
                            isDense: true,
                            filled: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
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
                              return localization
                                  .translate('please_enter_email');
                            }
                            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                .hasMatch(value)) {
                              return localization
                                  .translate('please_enter_valid_email');
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),

// TextFormField for Password...
                        TextFormField(
                          controller: _passController,
                          focusNode: _passFocusNode,
                          obscureText: !_passwordVisible,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)
                                .translate('password'),
                            fillColor: Colors.white,
                            isDense: true,
                            filled: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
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
                              return localization
                                  .translate('please_enter_password');
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),

// Checkbox for accepting terms and conditions...
                        Row(
                          children: [
                            Checkbox(
                              value: _acceptPolicy,
                              onChanged: (value) {
                                setState(() {
                                  _acceptPolicy = value!;
                                });
                              },
                              activeColor: AppColors.appThemColorColor,
                            ),
                            Text(
                              localization.translate('accept_terms_conditions'),
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),

                        CustomButton(
                          text: localization.translate('submit'),
                          onPressed: () {
                            dynamic payloadObj = {
                              'email': _emailController.text.trim(),
                              'password': _passController.text.trim(),
                              'name': _nameController.text.trim(),
                              'phone': _contactController.text.trim(),
                              'gender': '$_selectedGender',
                              'address': _addressController.text.trim(),
                              'fcm_token': 'sdsas'
                            };

                            if (_formKey.currentState!.validate()) {
                              FocusScope.of(context).unfocus();

                              _submitForm(provider);
                            }
                          },
                        ),
                        SizedBox(height: 10),

// Row for already have an account and login redirection...
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                localization.translate('already_have_account'),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => LoginPage()),
                                );
                              },
                              child: Text(
                                localization.translate('login_here'),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.appThemColorColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ));
  }
}
