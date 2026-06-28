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
import '../controller/kundli_controller.dart';
import '../model/data/vedic_data.dart';
import '../searchPlace/search_place_screen.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_elevated_button.dart';
import '../widget/text/custom_text_regular.dart';
import 'kundli_tab_screen.dart';

class KundliSubmitScreen extends StatefulWidget {
  KundliSubmitScreen({super.key});

  @override
  State<KundliSubmitScreen> createState() => _KundliSubmitScreenState();
}

class _KundliSubmitScreenState extends State<KundliSubmitScreen> {
  final _formKey = GlobalKey<FormState>();

  final FocusNode _nameFocusNode = FocusNode();

  final FocusNode _birthPlaceFocusNode = FocusNode();

  final FocusNode _birthDateFocusNode = FocusNode();

  final FocusNode _birthTimeFocusNode = FocusNode();

  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _birthDateController = TextEditingController();

  final TextEditingController _birthTimeController = TextEditingController();

  final TextEditingController _birthPlaceController = TextEditingController();

  final TextEditingController _kundliLatitude = TextEditingController();

  final TextEditingController _kundliLongitude = TextEditingController();

//update
  final KundliController controller = Get.put(KundliController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // var kundliDataJson = Constants.box.read('kundliData');
    // if (kundliDataJson != null) {
    //   KundliData data = KundliData.fromJson(
    //       kundliDataJson); // Convert JSON to KundliData object
    //   _nameController.text = data.name; // Pre-fill the name field
    //   _birthDateController.text = data.dob; // Pre-fill the birth date
    //   _birthTimeController.text =
    //       "${CommonMethods.convert24To12(data.tob)}"; // Pre-fill the birth time
    //   _birthPlaceController.text = data.place; // Pre-fill the birth place
    //   _kundliLatitude.text = data.latitude; // Pre-fill the latitude
    //   _kundliLongitude.text = data.longitude; // Pre-fill the longitude
    // }
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
      child: Scaffold(
      appBar: CustomAppBar(
          title: AppLocalizations.of(context).translate('dashKundali')),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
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
                      controller: _nameController,
                      focusNode: _nameFocusNode,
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
                          _birthPlaceFocusNode.requestFocus(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppLocalizations.of(context)
                              .translate('formError');
                        } else if (!RegExp(r'^[a-zA-Z0-9 ]*$')
                            .hasMatch(value)) {
                          return AppLocalizations.of(context)
                              .translate('specialCharacterError');
                        }
                        return null;
                      },
                    ),
                    const Gap(Dimensions.gapLarge),
                    CustomTextRegular(AppLocalizations.of(context)
                        .translate('dateOfBirth')),
                    const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                    GestureDetector(
                      onTap: () async {
                        CommonMethods().showDatePickerDialog(
                            context, _birthDateController);
                      },
                      child: TextFormField(
                        controller: _birthDateController,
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
                            _birthTimeFocusNode.requestFocus(),
                        focusNode: _birthDateFocusNode,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('formError');
                          }
                          return null;
                        },
                      ),
                    ),
                    const Gap(Dimensions.gapLarge),
                    CustomTextRegular(AppLocalizations.of(context)
                        .translate('timeOfBirth')),
                    const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                    GestureDetector(
                      onTap: () async {
                        CommonMethods().showTimerPickerDialog(
                            context, _birthTimeController);
                      },
                      child: TextFormField(
                        controller: _birthTimeController,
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
                            _birthPlaceFocusNode.requestFocus(),
                        focusNode: _birthTimeFocusNode,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)
                                .translate('formError');
                          }
                          return null;
                        },
                      ),
                    ),
                    const Gap(Dimensions.gapLarge),
                    CustomTextRegular(AppLocalizations.of(context)
                        .translate('placeOfBirth')),
                    const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                    GestureDetector(
                        onTap: () async {
                          String? placeApiKey = Constants.placeAPiKey;
                          var result = await Get.to(
                              SearchPlaceScreen(placeApiKey.toString()));
                          if (result != null) {
                            _birthPlaceController.text =
                                result['name'].toString();
                            _kundliLatitude.text =
                                result['latitude'].toString();
                            _kundliLongitude.text =
                                result['longitude'].toString();
                          }
                        },
                        child: TextFormField(
                          controller: _birthPlaceController,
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
                          focusNode: _birthPlaceFocusNode,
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
              const Gap(Dimensions.gapExtraExtraLarge),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeDefault),
                child: CustomElevatedButton(
                  text: 'Create Kundli',
                  backgroundColor: AppColors.appThemColorColor,
                  textColor: AppColors.toolbarText,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      KundliData data = KundliData(
                          _nameController.text.toString(),
                          _birthDateController.text.toString(),
                          CommonMethods().convertTimeInputVedic(
                              _birthTimeController.text.toString()),
                          '5.5',
                          _kundliLatitude.text.toString(),
                          _kundliLongitude.text.toString(),
                          _birthPlaceController.text.toString(),
                          'en');
                      KundliData data2 = KundliData(
                          _nameController.text.toString(),
                          _birthDateController.text.toString(),
                          _birthTimeController.text.toString(),
                          '5.5',
                          _kundliLatitude.text.toString(),
                          _kundliLongitude.text.toString(),
                          _birthPlaceController.text.toString(),
                          'en');
    
                     
    
                      // Constants.box.write('kundliData',
                      //     data.toJson()); // Assuming data has a toJson() method
    
                
                      bool isLoggedIn =
                          Constants.box.read('access_token') != null &&
                              Constants.box.read('access_token') != "";
                    
    
                      if (isLoggedIn) {
                     
    
                        CommonMethods.sendData(
                            "${AppLocalizations.of(context).translate('dashKundali')}",
                            "${jsonEncode(data2.toJson())}");
    
                        // If logged in, navigate to the KundliTabScreen
                        Get.off(KundliTabScreen(), arguments: data);
                      } else {
                        // If not logged in, navigate to the login screen first
                        Get.to(
                            LoginPage()); // Assuming you have a LoginScreen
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
                          ? 'Kundli'
                          : Constants.box.read("selectedLanguage") == 'hi'
                              ? "कुंडली"
                              : 'Kundli')
            ],
          ),
        ),
      ),
    ),
        );
  }
}
