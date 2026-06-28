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
import 'package:sjdvs/screens/payment/payment_service.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/widgets/shadow_container.dart';

class HandMadeKundliScreen extends StatefulWidget {
  final argu;

  const HandMadeKundliScreen({Key? key, required this.argu}) : super(key: key);

  @override
  State<HandMadeKundliScreen> createState() => _HandMadeKundliScreenState();
}

class _HandMadeKundliScreenState extends State<HandMadeKundliScreen> {
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _fatherNameFocusNode = FocusNode();
  final FocusNode _contactFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _placeFocusNode = FocusNode();

  final FocusNode _addressFocusNode = FocusNode();

  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _fatherNameController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _placeController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final RazorpayService _razorpayService;

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  final List<Map<String, String>> kundliListEnglish = [
    {"title": "Navamsha Kundali", "amount": "3100"},
    {"title": "Sadvargi Kundali", "amount": "4100"},
    {"title": "Saptvargi Kundali", "amount": "5100"},
    {"title": "Shodashvarg Kundali", "amount": "7100"},
    {"title": "Varshik Fal Masik", "amount": "5100"}
  ];

  final List<Map<String, String>> kundliListHindi = [
    {"title": "नवमांश कुण्डली", "amount": "3100"},
    {"title": "षडवर्गी कुण्डली", "amount": "4100"},
    {"title": "सप्तवर्गी कुण्डली", "amount": "5100"},
    {"title": "षोडसवर्गी कुण्डली", "amount": "7100"},
    {"title": "वार्षिक फल मासिक", "amount": "5100"}
  ];

  String? _selectedKundliType;

  @override
  void initState() {
    super.initState();
    _razorpayService = RazorpayService()..initializeRazorpay(context);
  }

  @override
  void dispose() {
    _razorpayService.clear();
    _nameFocusNode.dispose();
    _contactFocusNode.dispose();
    _emailFocusNode.dispose();
    _fatherNameFocusNode.dispose();
    _placeFocusNode.dispose();
    _dobController.dispose();
    _timeController.dispose();
    _fatherNameController.dispose();
    _nameController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    _placeController.dispose();
    _amountController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2400),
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

  InputDecoration _buildInputDecoration(String labelText) {
    return InputDecoration(
      fillColor: Colors.white,
      isDense: true,
      filled: true,
      labelText: AppLocalizations.of(context).translate(labelText),
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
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
    );
  }

  Future<void> _submitForm(UserProvider apiProvider) async {
    if (!_formKey.currentState!.validate()) return;

    try {
      String? paymentSuccess = await _razorpayService.openCheckout(
        amount: int.parse(_amountController.text.trim()),
      );

      if (paymentSuccess != null) {
        final payloadObj2 = {
          'email': _emailController.text.trim(),
          'name': _nameController.text.trim(),
          'phone': _contactController.text.trim(),
          'father_name': _fatherNameController.text.trim(),
          'amount': _amountController.text.trim(),
          'dob': _dobController.text.trim(),
          'dot': _timeController.text.trim(),
          'dop': _placeController.text.trim(),
          'address': _addressController.text.trim(),
          'kundali_type': _selectedKundliType ?? '',
          'payment_method': 'Razorpay',
          'payment_status': 'Paid',
          'transaction_id': paymentSuccess
        };

        final apiResponse = await showDialog(
          context: context,
          builder: (context) => FutureProgressDialog(
            apiProvider.loginSignup(
                false,
                Constants.baseUrl,
                Constants.handMadeKundali,
                payloadObj2,
                null,
                "upload_photos[]"),
          ),
        );

        if (apiResponse != null) {
          final jsonData = jsonDecode(apiResponse);
          if (jsonData['success']) {
            Future.delayed(Duration(seconds: 1), () {
              Navigator.pushNamedAndRemoveUntil(
                  context, HomeScreen.routeName, (route) => false);
            });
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
      } else {
        Fluttertoast.showToast(
          msg: 'Payment was not successful.',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Error submitting form: $e',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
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
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 15),
                      DropdownButtonFormField<String>(
                        value: _selectedKundliType,
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedKundliType = newValue;
                          });
                        },
                        items: (Localizations.localeOf(context).languageCode ==
                                    'hi'
                                ? kundliListHindi
                                : kundliListEnglish)
                            .map<DropdownMenuItem<String>>((item) {
                          return DropdownMenuItem<String>(
                            onTap: () {
                              setState(() {
                                _amountController.text = "${item['amount']}";
                              });
                            },
                            value: item['title'],
                            child: Text(item['title']! +
                                " - ${AppLocalizations.of(context).translate('rupee_sign')}" +
                                item['amount']!),
                          );
                        }).toList(),
                        decoration: _buildInputDecoration('kundaliType'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('select_kundali_type');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        controller: _nameController,
                        focusNode: _nameFocusNode,
                        decoration: _buildInputDecoration('name'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('please_enter_name');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        controller: _fatherNameController,
                        focusNode: _fatherNameFocusNode,
                        decoration: _buildInputDecoration('father_name'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('please_enter_father_name');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        controller: _contactController,
                        focusNode: _contactFocusNode,
                        decoration: _buildInputDecoration('contact'),
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              value.length < 10) {
                            return AppLocalizations.of(context)
                                .translate('please_enter_valid_contact');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                        decoration: _buildInputDecoration('email'),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              !RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$')
                                  .hasMatch(value)) {
                            return AppLocalizations.of(context)
                                .translate('please_enter_valid_email');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      GestureDetector(
                        onTap: () => _selectDate(context),
                        child: AbsorbPointer(
                          child: TextFormField(
                            controller: _dobController,
                            decoration: _buildInputDecoration('date_of_birth'),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)
                                    .translate('please_enter_date_of_birth');
                              }
                              return null;
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      GestureDetector(
                        onTap: () => _selectTime(context),
                        child: AbsorbPointer(
                          child: TextFormField(
                            controller: _timeController,
                            decoration: _buildInputDecoration('time_of_birth'),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)
                                    .translate('please_enter_time_of_birth');
                              }
                              return null;
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        controller: _placeController,
                        decoration: _buildInputDecoration('date_of_place'),
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('please_enter_date_of_place');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        minLines: 3,
                        maxLines: null,
                        controller: _addressController,
                        focusNode: _addressFocusNode,
                        decoration: _buildInputDecoration('address'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('please_enter_address');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        readOnly: true,
                        controller: _amountController,
                        decoration: _buildInputDecoration('amount'),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              int.tryParse(value) == null ||
                              int.parse(value) <= 0) {
                            return AppLocalizations.of(context)
                                .translate('please_enter_valid_amount');
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          text:
                              AppLocalizations.of(context).translate('submit'),
                          onPressed: () => _submitForm(provider),
                        ),
                      ),

                      SizedBox(height: 45),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ));
  }
}
