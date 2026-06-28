import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/screens/jyotisham_astro/panchang_history_list.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/common_mehtods.dart';
import '../../../../utils/dimensions.dart';
import '../model/data/vedic_data.dart';
import '../searchPlace/search_place_screen.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_elevated_button.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';
import 'matching_tab_screen.dart';

class MatchingSubmitScreen extends StatefulWidget {
  MatchingSubmitScreen({super.key});

  @override
  State<MatchingSubmitScreen> createState() => _MatchingSubmitScreenState();
}

class _MatchingSubmitScreenState extends State<MatchingSubmitScreen> {
  final FocusNode _maleNameFocusNode = FocusNode();

  final FocusNode _maleBirthdateFocusNode = FocusNode();

  final FocusNode _maleBirthTimeFocusNode = FocusNode();

  final FocusNode _maleBirthPlaceFocusNode = FocusNode();

  final FocusNode _femaleNameFocusNode = FocusNode();

  final FocusNode _femaleBirthdateFocusNode = FocusNode();

  final FocusNode _femaleBirthTimeFocusNode = FocusNode();

  final FocusNode _femaleBirthPlaceFocusNode = FocusNode();

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _maleNameController = TextEditingController();

  final TextEditingController _maleBirthDateController =
      TextEditingController();

  final TextEditingController _maleBirthTimeController =
      TextEditingController();

  final TextEditingController _maleBirthPlaceController =
      TextEditingController();

  final TextEditingController _maleLatitude = TextEditingController();

  final TextEditingController _maleLongitude = TextEditingController();

  final TextEditingController _femaleNameController = TextEditingController();

  final TextEditingController _femaleBirthDateController =
      TextEditingController();

  final TextEditingController _femaleBirthTimeController =
      TextEditingController();

  final TextEditingController _femaleBirthPlaceController =
      TextEditingController();

  final TextEditingController _femalelatitude = TextEditingController();

  final TextEditingController _femalelongitude = TextEditingController();

  @override
  void initState() {
    super.initState();
    // _loadKundliMatchData(); // Load data when the widget is initialized
  }

  // Method to load data from local storage
  void _loadKundliMatchData() {
    final jsonData = Constants.box.read('kundliMatchData');

    if (jsonData != null) {
      // Convert the JSON map into a KundliMatchData object
      KundliMatchData data =
          KundliMatchData.fromJson(Map<String, dynamic>.from(jsonData));

      // Populate the form fields with data
      _maleNameController.text = data.boyName ?? '';
      _maleBirthDateController.text = data.boyDob ?? '';

      _maleBirthTimeController.text =
          CommonMethods.convert24To12(data.boyTob ?? '');
      _maleLatitude.text = data.boyLat ?? '';
      _maleLongitude.text = data.boyLong ?? '';
      _maleBirthPlaceController.text = data.boyPlace ?? '';
      _femaleNameController.text = data.girlName ?? '';
      _femaleBirthDateController.text = data.girlDob ?? '';
      _femaleBirthTimeController.text =
          CommonMethods.convert24To12(data.girlTob ?? '');
      _femalelatitude.text = data.girlLat ?? '';
      _femalelongitude.text = data.girlLong ?? '';
      _femaleBirthPlaceController.text = data.girlPlace ?? '';
    } else {
      print('No KundliMatchData found in storage.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
      child: Scaffold(
      appBar: CustomAppBar(
          title: AppLocalizations.of(context).translate('matchMatching')),
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            // Male Details Section
            Padding(
              padding: const EdgeInsets.only(
                  top: Dimensions.paddingSizeDefault,
                  left: Dimensions.paddingSizeDefault),
              child: CustomTextMedium(
                AppLocalizations.of(context).translate('maleDetails'),
                textAlign: TextAlign.start,
                fontSize: Dimensions.fontSizeFifteen,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeDefault),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(Dimensions.gapExtraLarge),
                  CustomTextRegular(
                      AppLocalizations.of(context).translate('name')),
                  const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                  TextFormField(
                    controller: _maleNameController,
                    focusNode: _maleNameFocusNode,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(0.0),
                      filled: true,
                      fillColor: AppColors.colorPrimaryLight,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide.none,
                      ),
                      hintText: 'Enter your name here',
                      hintStyle: const TextStyle(
                        fontSize: Dimensions.fontSizeDefault,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.5,
                        color: AppColors.black1,
                      ),
                      prefixIcon: const Icon(
                        Icons.person,
                        color: AppColors.colorPrimaryDark,
                        size: 20,
                      ),
                    ),
                    onFieldSubmitted: (_) =>
                        _maleBirthdateFocusNode.requestFocus(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const Gap(Dimensions.gapLarge),
                  CustomTextRegular(
                      AppLocalizations.of(context).translate('dateOfBirth')),
                  const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                  GestureDetector(
                      onTap: () async {
                        CommonMethods().showDatePickerDialog(
                            context, _maleBirthDateController);
                      },
                      child: TextFormField(
                        controller: _maleBirthDateController,
                        style: const TextStyle(
                            color: AppColors.black1,
                            fontSize: Dimensions.fontSizeDefault),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(left: 8.0),
                          filled: true,
                          fillColor: AppColors.colorPrimaryLight,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: BorderSide.none,
                          ),
                          hintText: 'Select date',
                          hintStyle: const TextStyle(
                              fontSize: Dimensions.fontSizeDefault,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.5,
                              color: AppColors.black1),
                          enabled: false,
                          prefixIcon: const Icon(
                            CupertinoIcons.calendar,
                            color: AppColors.colorPrimaryDark,
                            size: 20,
                          ),
                        ),
                        onFieldSubmitted: (_) =>
                            _maleBirthTimeFocusNode.requestFocus(),
                        focusNode: _maleBirthdateFocusNode,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('formError');
                          }
                          return null;
                        },
                      )),
                  const Gap(Dimensions.gapLarge),
                  CustomTextRegular(
                      AppLocalizations.of(context).translate('timeOfBirth')),
                  const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                  GestureDetector(
                      onTap: () async {
                        CommonMethods().showTimerPickerDialog(
                            context, _maleBirthTimeController);
                      },
                      child: TextFormField(
                        controller: _maleBirthTimeController,
                        style: const TextStyle(
                            color: AppColors.black1,
                            fontSize: Dimensions.fontSizeDefault),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(left: 8.0),
                          filled: true,
                          fillColor: AppColors.colorPrimaryLight,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: BorderSide.none,
                          ),
                          hintText: 'Select time',
                          hintStyle: const TextStyle(
                              fontSize: Dimensions.fontSizeDefault,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.5,
                              color: AppColors.black1),
                          enabled: false,
                          prefixIcon: const Icon(
                            CupertinoIcons.clock_fill,
                            color: AppColors.colorPrimaryDark,
                            size: 20,
                          ),
                        ),
                        onFieldSubmitted: (_) =>
                            _maleBirthPlaceFocusNode.requestFocus(),
                        focusNode: _maleBirthTimeFocusNode,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('formError');
                          }
                          return null;
                        },
                      )),
                  const Gap(Dimensions.gapLarge),
                  CustomTextRegular(
                      AppLocalizations.of(context).translate('placeOfBirth')),
                  const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                  GestureDetector(
                      onTap: () async {
                        String? placeApiKey = Constants.placeAPiKey;
                        var result = await Get.to(
                            SearchPlaceScreen(placeApiKey.toString()));
                        if (result != null) {
                          _maleBirthPlaceController.text =
                              result['name'].toString();
                          _maleLatitude.text = result['latitude'].toString();
                          _maleLongitude.text =
                              result['longitude'].toString();
                        }
                      },
                      child: TextFormField(
                        controller: _maleBirthPlaceController,
                        style: const TextStyle(
                            color: AppColors.black1,
                            fontSize: Dimensions.fontSizeDefault),
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.all(0.0),
                            filled: true,
                            fillColor: AppColors.colorPrimaryLight,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: BorderSide.none,
                            ),
                            hintText: 'Select birth place',
                            hintStyle: const TextStyle(
                                fontSize: Dimensions.fontSizeDefault,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.5,
                                color: AppColors.black1),
                            prefixIcon: const Icon(
                              CupertinoIcons.building_2_fill,
                              color: AppColors.colorPrimaryDark,
                              size: 20,
                            ),
                            enabled: false),
                        focusNode: _maleBirthPlaceFocusNode,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('formError');
                          }
                          return null;
                        },
                      )),
                ],
              ),
            ),
    
            // Female Details Section
            Padding(
              padding: const EdgeInsets.only(
                  top: Dimensions.paddingSizeDefault,
                  left: Dimensions.paddingSizeDefault),
              child: CustomTextMedium(
                AppLocalizations.of(context).translate('femaleDetails'),
                textAlign: TextAlign.start,
                fontSize: Dimensions.fontSizeFifteen,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeDefault),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(Dimensions.gapExtraLarge),
                  CustomTextRegular(
                      AppLocalizations.of(context).translate('name')),
                  const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                  TextFormField(
                    controller: _femaleNameController,
                    focusNode: _femaleNameFocusNode,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(0.0),
                      filled: true,
                      fillColor: AppColors.colorPrimaryLight,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide.none,
                      ),
                      hintText: 'Enter your name here',
                      hintStyle: const TextStyle(
                        fontSize: Dimensions.fontSizeDefault,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.5,
                        color: AppColors.black1,
                      ),
                      prefixIcon: const Icon(
                        Icons.person,
                        color: AppColors.colorPrimaryDark,
                        size: 20,
                      ),
                    ),
                    onFieldSubmitted: (_) =>
                        _femaleBirthdateFocusNode.requestFocus(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const Gap(Dimensions.gapLarge),
                  CustomTextRegular(
                      AppLocalizations.of(context).translate('dateOfBirth')),
                  const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                  GestureDetector(
                      onTap: () async {
                        CommonMethods().showDatePickerDialog(
                            context, _femaleBirthDateController);
                      },
                      child: TextFormField(
                        controller: _femaleBirthDateController,
                        style: const TextStyle(
                            color: AppColors.black1,
                            fontSize: Dimensions.fontSizeDefault),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(left: 8.0),
                          filled: true,
                          fillColor: AppColors.colorPrimaryLight,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: BorderSide.none,
                          ),
                          hintText: 'Select date',
                          hintStyle: const TextStyle(
                              fontSize: Dimensions.fontSizeDefault,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.5,
                              color: AppColors.black1),
                          enabled: false,
                          prefixIcon: const Icon(
                            CupertinoIcons.calendar,
                            color: AppColors.colorPrimaryDark,
                            size: 20,
                          ),
                        ),
                        onFieldSubmitted: (_) =>
                            _femaleBirthTimeFocusNode.requestFocus(),
                        focusNode: _femaleBirthdateFocusNode,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('formError');
                          }
                          return null;
                        },
                      )),
                  const Gap(Dimensions.gapLarge),
                  CustomTextRegular(
                      AppLocalizations.of(context).translate('timeOfBirth')),
                  const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                  GestureDetector(
                      onTap: () async {
                        CommonMethods().showTimerPickerDialog(
                            context, _femaleBirthTimeController);
                      },
                      child: TextFormField(
                        controller: _femaleBirthTimeController,
                        style: const TextStyle(
                            color: AppColors.black1,
                            fontSize: Dimensions.fontSizeDefault),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(left: 8.0),
                          filled: true,
                          fillColor: AppColors.colorPrimaryLight,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: BorderSide.none,
                          ),
                          hintText: 'Select time',
                          hintStyle: const TextStyle(
                              fontSize: Dimensions.fontSizeDefault,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.5,
                              color: AppColors.black1),
                          enabled: false,
                          prefixIcon: const Icon(
                            CupertinoIcons.clock_fill,
                            color: AppColors.colorPrimaryDark,
                            size: 20,
                          ),
                        ),
                        onFieldSubmitted: (_) =>
                            _femaleBirthPlaceFocusNode.requestFocus(),
                        focusNode: _femaleBirthTimeFocusNode,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('formError');
                          }
                          return null;
                        },
                      )),
                  const Gap(Dimensions.gapLarge),
                  CustomTextRegular(
                      AppLocalizations.of(context).translate('placeOfBirth')),
                  const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                  GestureDetector(
                      onTap: () async {
                        String? placeApiKey = Constants.placeAPiKey;
                        var result = await Get.to(
                            SearchPlaceScreen(placeApiKey.toString()));
                        if (result != null) {
                          _femaleBirthPlaceController.text =
                              result['name'].toString();
                          _femalelatitude.text =
                              result['latitude'].toString();
                          _femalelongitude.text =
                              result['longitude'].toString();
                        }
                      },
                      child: TextFormField(
                        controller: _femaleBirthPlaceController,
                        style: const TextStyle(
                            color: AppColors.black1,
                            fontSize: Dimensions.fontSizeDefault),
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.all(0.0),
                            filled: true,
                            fillColor: AppColors.colorPrimaryLight,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: BorderSide.none,
                            ),
                            hintText: 'Select birth place',
                            hintStyle: const TextStyle(
                                fontSize: Dimensions.fontSizeDefault,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.5,
                                color: AppColors.black1),
                            prefixIcon: const Icon(
                              CupertinoIcons.building_2_fill,
                              color: AppColors.colorPrimaryDark,
                              size: 20,
                            ),
                            enabled: false),
                        focusNode: _femaleBirthPlaceFocusNode,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('formError');
                          }
                          return null;
                        },
                      )),
                  const Gap(Dimensions.gapExtraLarge),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeDefault),
              child: CustomElevatedButton(
                text: 'Create Matching Kundli',
                backgroundColor: AppColors.appThemColorColor,
                textColor: AppColors.toolbarText,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    KundliMatchData data = KundliMatchData(
                      boyName: _maleNameController.text,
                      boyDob: _maleBirthDateController.text,
                      boyTob: CommonMethods().convertTimeInputVedic(
                          _maleBirthTimeController.text),
                      boyTz:
                          '5.5', // Time zone can be changed based on your requirements
                      boyLat: _maleLatitude.text,
                      boyLong: _maleLongitude.text,
                      boyPlace: _maleBirthPlaceController.text,
                      girlName: _femaleNameController.text,
                      girlDob: _femaleBirthDateController.text,
                      girlTob: CommonMethods().convertTimeInputVedic(
                          _femaleBirthTimeController.text),
                      girlTz: '5.5', // Same for the girl
                      girlLat: _femalelatitude.text,
                      girlLong: _femalelongitude.text,
                      girlPlace: _femaleBirthPlaceController.text,
                      language: 'en',
                    );
    
                    KundliMatchData data2 = KundliMatchData(
                      boyName: _maleNameController.text,
                      boyDob: _maleBirthDateController.text,
                      boyTob: _maleBirthTimeController.text,
                      boyTz:
                          '5.5', // Time zone can be changed based on your requirements
                      boyLat: _maleLatitude.text,
                      boyLong: _maleLongitude.text,
                      boyPlace: _maleBirthPlaceController.text,
                      girlName: _femaleNameController.text,
                      girlDob: _femaleBirthDateController.text,
                      girlTob: _femaleBirthTimeController.text,
                      girlTz: '5.5', // Same for the girl
                      girlLat: _femalelatitude.text,
                      girlLong: _femalelongitude.text,
                      girlPlace: _femaleBirthPlaceController.text,
                      language: 'en',
                    );
    
                    // Constants.box.write('kundliMatchData', data.toJson());
                    bool isLoggedIn =
                        Constants.box.read('access_token') != null &&
                            Constants.box.read('access_token') != "";
    
                    if (isLoggedIn) {
                      CommonMethods.sendData(
                          "${AppLocalizations.of(context).translate('matchMatching')}",
                          "${jsonEncode(data2.toJson())}");
                      Get.off(MatchingTabScreen(), arguments: data);
                    } else {
                      // If not logged in, navigate to the login screen first
                      Get.to(LoginPage());
                    }
                  }
                },
              ),
            ),
    
               Constants.box.read("access_token") == null
                  ? SizedBox()
                  : Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Text(
                        "Search History",
                        style: AppTextStyle.headingStyle,
                      ),
                    ),
              Constants.box.read("access_token") == null
                  ? SizedBox()
                  : PanchangHoraScreen(
                      apiName: Constants.box.read("selectedLanguage") == null
                          ? 'Match Matching'
                          : Constants.box.read("selectedLanguage") == 'hi'
                              ? "कुंडली मिलान"
                              : 'Match Matching'),
             Gap(Dimensions.gapExtraLarge),
          ],
        ),
      ),
    ),
        );
  }
}
