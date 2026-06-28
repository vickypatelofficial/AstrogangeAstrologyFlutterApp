import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/widgets/shadow_container.dart';

class PujaBookingForm extends StatefulWidget {
  const PujaBookingForm({Key? key}) : super(key: key);

  @override
  State<PujaBookingForm> createState() => _PujaBookingFormState();
}

class _PujaBookingFormState extends State<PujaBookingForm> {
  FocusNode _nameFocusNode = FocusNode();
  FocusNode _pujaTypeFocusNode = FocusNode();
  FocusNode _contactFocusNode = FocusNode();
  FocusNode _locationFocusNode = FocusNode();
  FocusNode _genderFocusNode = FocusNode();
  FocusNode _emailFocusNode = FocusNode();
  FocusNode _passFocusNode = FocusNode();
  FocusNode _pincodeFocusNode = FocusNode();

  TextEditingController _pujaTypeController = TextEditingController();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _contactController = TextEditingController();
  TextEditingController _locationController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();
  TextEditingController _pincodeController = TextEditingController();

  bool _acceptPolicy = false;
  String? _selectedPujaMode = "Offline Puja";

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController _dobController = TextEditingController();
  TextEditingController _timeController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2050),
    );
    if (pickedDate != null && pickedDate != _selectedDate) {
      setState(() {
        _selectedDate = pickedDate;
        _dobController.text = DateFormat('yyyy-MM-dd').format(pickedDate);
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (pickedTime != null && pickedTime != _selectedTime) {
      setState(() {
        _selectedTime = pickedTime;
        _timeController.text = _selectedTime.format(context);
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _contactFocusNode.dispose();
    _locationFocusNode.dispose();
    _genderFocusNode.dispose();
    _emailFocusNode.dispose();
    _passFocusNode.dispose();
    _nameController.dispose();
    _contactController.dispose();
    _locationController.dispose();
    _emailController.dispose();
    _passController.dispose();
    _pujaTypeFocusNode.dispose();
    _pincodeController.dispose();
    _pincodeFocusNode.dispose();
    super.dispose();
  }

  Future<void> _submitForm(UserProvider apiProvider) async {
    dynamic payloadObj = {
      'email': _emailController.text.trim(),
      'name': _nameController.text.trim(),
      'phone': _contactController.text.trim(),
      'location': _locationController.text.trim(),
      'pincode': _pincodeController.text.trim(),
      'puja_type': _pujaTypeController.text.trim(),
      'puja_mode': _selectedPujaMode,
      'is_puja_samagri': _acceptPolicy ? 'Yes' : 'No',
      'date': _dobController.text.trim(),
      'time': _timeController.text.trim()
    };

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(apiProvider.loginSignup(
            false,
            Constants.baseUrl,
            Constants.bookPanditJi,
            payloadObj,
            null,
            "upload_photos[]")),
      );

      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']){
          Navigator.pushNamedAndRemoveUntil(
              context, HomeScreen.routeName, (route) => false);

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
    } catch (e) {
      print(e.toString());
    }
  }

  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: CustomSafeArea(
      child: Scaffold(
        backgroundColor: Color.fromARGB(255, 250, 236, 193),
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle:
              AppTextStyle.headingStyle.copyWith(color: Colors.white),
          title: Text(
              AppLocalizations.of(context).translate('book_pandit_ji') ?? ''),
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
                            TextFormField(
                              controller: _nameController,
                              focusNode: _nameFocusNode,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                isDense: true,
                                filled: true,
                                labelText: AppLocalizations.of(context)!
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
                                  return AppLocalizations.of(context)!
                                          .translate('name_empty_error') ??
                                      '';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),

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
                            SizedBox(height: 15),
                            TextFormField(
                              controller: _locationController,
                              focusNode: _locationFocusNode,
                              keyboardType: TextInputType.streetAddress,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                isDense: true,
                                filled: true,
                                labelText: AppLocalizations.of(context)!
                                        .translate('location') ??
                                    '',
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
                                  return AppLocalizations.of(context)!
                                          .translate('location_empty_error') ??
                                      '';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),
                            TextFormField(
                              controller: _pujaTypeController,
                              focusNode: _pujaTypeFocusNode,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                isDense: true,
                                filled: true,
                                labelText: AppLocalizations.of(context)
                                    .translate('puja_type'),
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
                                  return AppLocalizations.of(context)!
                                          .translate('puja_type_empty_error') ??
                                      '';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),
                            DropdownButtonFormField<String>(
                              value: _selectedPujaMode,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                isDense: true,
                                filled: true,
                                labelText: AppLocalizations.of(context)!
                                        .translate('puja_mode') ??
                                    '',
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
                              items: [
                                AppLocalizations.of(context)
                                    .translate('offline_puja'),
                                AppLocalizations.of(context)
                                    .translate('online_video_call_puja'),
                              ]
                                  .map((gender) => DropdownMenuItem<String>(
                                        value: gender,
                                        child: Text(gender),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                setState(() {
                                  _selectedPujaMode = value!;
                                });
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppLocalizations.of(context)!
                                          .translate('puja_mode_empty_error') ??
                                      '';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 10),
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
                                  AppLocalizations.of(context)!
                                          .translate('with_puja_samagiri') ??
                                      '',
                                  style: TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            TextFormField(
                              controller: _contactController,
                              focusNode: _contactFocusNode,
                              keyboardType: TextInputType.phone,
                              maxLength: 10,
                              decoration: InputDecoration(
                                isDense: true,
                                fillColor: Colors.white,
                                filled: true,
                                labelText: AppLocalizations.of(context)!
                                        .translate('contact_number') ??
                                    '',
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 15),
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
                                  return AppLocalizations.of(context)!
                                          .translate(
                                              'contact_number_empty_error') ??
                                      '';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),
                            TextFormField(
                              onTap: () {
                                _selectDate(context);
                              },
                              controller: _dobController,
                              readOnly: true,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                isDense: true,
                                filled: true,
                                labelText: AppLocalizations.of(context)!
                                        .translate('date_of_puja') ??
                                    '',
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 15),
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
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    _selectDate(context);
                                  },
                                  child: Icon(Icons.calendar_today,
                                      color: AppColors.appThemColorColor),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  // Provide localized error message
                                  return AppLocalizations.of(context)!
                                          .translate('date_required') ??
                                      'Please select a date.';
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 15),

                            TextFormField(
                              onTap: () {
                                _selectTime(context);
                              },
                              controller: _timeController,
                              readOnly: true,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                isDense: true,
                                filled: true,
                                labelText: AppLocalizations.of(context)!
                                        .translate('time_of_puja') ??
                                    '',
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 15),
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
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    _selectTime(context);
                                  },
                                  child: Icon(Icons.access_time,
                                      color: AppColors.appThemColorColor),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  // Provide localized error message
                                  return AppLocalizations.of(context)
                                          .translate('time_required') ??
                                      'Please select a time.';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),
                            SizedBox(height: 15),
                            TextFormField(
                              controller: _pincodeController,
                              focusNode: _pincodeFocusNode,
                              keyboardType: TextInputType.number,
                              maxLength: 6,
                              decoration: InputDecoration(
                                counterText: "",
                                fillColor: Colors.white,
                                isDense: true,
                                filled: true,
                                labelText: "Pincode",
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 15),
                                labelStyle: AppTextStyle.subtitleStyle,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      width: 1, color: AppColors.grey),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      width: 2,
                                      color: AppColors.appThemColorColor),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      width: 2,
                                      color: AppColors.appThemColorColor),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      width: 2,
                                      color: AppColors.appThemColorColor),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter pincode";
                                }
                                if (value.length != 6) {
                                  return "Enter valid 6 digit pincode";
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 15),
                            CustomButton(
                              isLoading: isLoading,
                              text: AppLocalizations.of(context)!
                                      .translate('send_inquiry') ??
                                  '',
                              onPressed:
                              
                               isLoading ? (){}: () async {
                                if (_formKey.currentState!.validate()) {
                                  if (mounted) {
                                    setState(() {
                                      isLoading = true;
                                    });
                                  }

                                  await _submitForm(provider);
                                  if (mounted) {
                                    setState(() {
                                      isLoading = false;
                                    });
                                  }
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
      ),
    ));
  }
}
