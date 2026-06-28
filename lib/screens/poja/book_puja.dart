import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/main.dart';

import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/address/add_addrees_2_screen.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/buildrowtext.dart';
import 'package:sjdvs/widgets/custom_btn.dart';

class BookPujaDetail extends StatefulWidget {
  final String pujaName;
  final String pujaPrice;
  final String pujaType;
  final String pujaId;
  const BookPujaDetail(
      {Key? key,
      required this.pujaName,
      required this.pujaPrice,
      required this.pujaType,
      required this.pujaId});

  @override
  State<BookPujaDetail> createState() => _BookPujaDetailState();
}

class _BookPujaDetailState extends State<BookPujaDetail> {
  TextEditingController _dobController = TextEditingController();
  TextEditingController _timeController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  // Function to show Date Picker dialog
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

  // Function to show Time Picker dialog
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
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          title: Text("${widget.pujaName}"),
          // iconTheme: IconThemeData(color: AppColors.white),
          // backgroundColor: AppColors.appThemColorColor,
          // titleTextStyle:
          //     AppTextStyle.headingStyle.copyWith(color: AppColors.white),
        ),
        body: Consumer<UserProvider>(builder: (context, provider, _) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo.png', // Replace with your image path
                    width: 200,
                    height: 200, // Adjust image height as needed
                    fit: BoxFit.fill,
                  ),

                  BoldSubtitleRow(
                    title: AppLocalizations.of(context).translate('pujaName'),
                    subtitle: "${widget.pujaName}",
                  ),
                  BoldSubtitleRow(
                    title: AppLocalizations.of(context)!.translate('amount'),
                    subtitle: '\u20B9 ${widget.pujaPrice}',
                    textColor: Colors.green,
                  ),
                  SizedBox(
                    height: 10,
                  ),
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
                      labelText:
                          AppLocalizations.of(context).translate('dateOfPuja'),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.grey,
                        ),
                      ),
                      labelStyle: AppTextStyle.subtitleStyle,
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
                  ),
                  SizedBox(height: 15),
                  // Time of Puja field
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
                      labelText:
                          AppLocalizations.of(context)!.translate('timeOfPuja'),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      labelStyle: AppTextStyle.subtitleStyle,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.grey,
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
                  ),
                  SizedBox(height: 25),

                  SizedBox(
                      width: double.infinity,
                      child: CustomButton(
                          text:
                              AppLocalizations.of(context).translate('payNow'),
                          onPressed: () async {
                            if (_dobController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    AppLocalizations.of(context)
                                            .translate('select_date') ??
                                        'Please Select Date',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else if (_timeController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    AppLocalizations.of(context)
                                            .translate('select_time') ??
                                        'Please select time',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              if (Constants.box.read("access_token") == null) {
                                Navigator.pushNamedAndRemoveUntil(context,
                                    LoginPage.routeName, (route) => false);
                              } else {
                                 Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => Address2Form(
                                              amonut: '${widget.pujaPrice}',
                                              id: '${widget.pujaId}',
                                              price: '${widget.pujaType}',
                                              date:
                                                  '${_dobController.text.trim()}',
                                              time:
                                                  '${_timeController.text.trim()}',
                                            )));
                             
                              }
                            }
                          }))
                ],
              ),
            ),
          );
        })));
  }
}
