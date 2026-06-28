import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sjdvs/screens/jyotisham_astro/panchang/panchang_detail_screen.dart';
import 'package:sjdvs/utils/constents.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/common_mehtods.dart';
import '../../../../utils/dimensions.dart';
import '../model/data/vedic_data.dart';
import '../searchPlace/search_place_screen.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_elevated_button.dart';
import '../widget/text/custom_text_regular.dart';

class PanchangSubmitScreen extends StatelessWidget {
  PanchangSubmitScreen({super.key});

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


  @override
  Widget build(BuildContext context) {
    _birthDateController.text = CommonMethods().getCurrentDate();
    _birthTimeController.text = CommonMethods().getCurrentTime();
    return SafeArea(
      child:CustomSafeArea(
        child: Scaffold(
        appBar: CustomAppBar(title: AppLocalizations.of(context).translate('panchang')),
        body: Form(
          key: _formKey,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeDefault),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // const Gap(Dimensions.gapExtraLarge),
                    // CustomTextRegular(AppStrings.name.tr),
                    // const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                    // TextFormField(
                    //   controller: _nameController,
                    //   focusNode: _nameFocusNode,
                    //   decoration: InputDecoration(
                    //
                    //     contentPadding: const EdgeInsets.all(0.0),
                    //     filled: true,
                    //     fillColor: AppColors.colorPrimaryLight,
                    //     border: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(8.0),
                    //       borderSide: BorderSide.none,
                    //     ),
                    //     hintText: 'Enter your name here',
                    //     hintStyle: const TextStyle(
                    //       fontSize: Dimensions.fontSizeDefault,
                    //       fontWeight: FontWeight.w400,
                    //       letterSpacing: 0.5,
                    //       color: AppColors.black1,
                    //     ),
                    //     prefixIcon: const Icon(
                    //       Icons.person,
                    //       color: AppColors.colorPrimaryDark,
                    //       size: 20,
                    //     ),
                    //   ),
                    //   onFieldSubmitted: (_) => _birthPlaceFocusNode.requestFocus(),
                    //   validator: (value) {
                    //     if (value == null || value.isEmpty) {
                    //       return AppStrings.formError.tr;
                    //     } else if (!RegExp(r'^[a-zA-Z0-9 ]*$').hasMatch(value)) {
                    //       return AppStrings.specialCharacterError.tr;
                    //     }
                    //     return null;
                    //   },
                    // ),


                    // const Gap(Dimensions.gapLarge),
                    // CustomTextRegular(AppStrings.dateOfBirth.tr),
                    // const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                    // GestureDetector(
                    //   onTap: () async {
                    //     CommonMethods().showDatePickerDialog(context,_birthDateController);
                    //   },
                    //   child: TextFormField(
                    //     controller: _birthDateController,
                    //     style: const TextStyle(
                    //         color: AppColors.black1,
                    //         fontSize: Dimensions.fontSizeDefault),
                    //     decoration: InputDecoration(
                    //       contentPadding:
                    //       const EdgeInsets.only(left: 8.0),
                    //       filled: true,
                    //       fillColor:
                    //       AppColors.colorPrimaryLight,
                    //       border: OutlineInputBorder(
                    //         borderRadius:
                    //         BorderRadius.circular(8.0),
                    //         borderSide: BorderSide.none,
                    //       ),
                    //       hintText: 'Select date',
                    //       hintStyle: const TextStyle(
                    //           fontSize:
                    //           Dimensions.fontSizeDefault,
                    //           fontWeight: FontWeight.w400,
                    //           letterSpacing: 0.5,
                    //           color: AppColors.black1),
                    //       enabled: false,
                    //       prefixIcon: const Icon(
                    //         CupertinoIcons.calendar,
                    //         color:
                    //         AppColors.colorPrimaryDark,
                    //         size: 20,
                    //       ),
                    //     ),
                    //     onFieldSubmitted: (_) => _birthTimeFocusNode.requestFocus(),
                    //     focusNode: _birthDateFocusNode,
                    //     validator: (value) {
                    //       if (value == null || value.isEmpty) {
                    //         return AppStrings.formError.tr;
                    //       }
                    //       return null;
                    //     },
                    //   ),
                    // ),

                    // const Gap(Dimensions.gapLarge),
                    // CustomTextRegular(AppStrings.timeOfBirth.tr),
                    // const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                    // GestureDetector(
                    //   onTap: () async {
                    //     CommonMethods().showTimerPickerDialog(context,_birthTimeController);
                    //   },
                    //   child: TextFormField(
                    //     controller: _birthTimeController,
                    //     style: const TextStyle(
                    //         color: AppColors.black1,
                    //         fontSize: Dimensions.fontSizeDefault),
                    //     decoration: InputDecoration(
                    //       contentPadding:
                    //       const EdgeInsets.only(left: 8.0),
                    //       filled: true,
                    //       fillColor:
                    //       AppColors.colorPrimaryLight,
                    //       border: OutlineInputBorder(
                    //         borderRadius:
                    //         BorderRadius.circular(8.0),
                    //         borderSide: BorderSide.none,
                    //       ),
                    //       hintText: 'Select time',
                    //       hintStyle: const TextStyle(
                    //           fontSize:
                    //           Dimensions.fontSizeDefault,
                    //           fontWeight: FontWeight.w400,
                    //           letterSpacing: 0.5,
                    //           color: AppColors.black1),
                    //       enabled: false,
                    //       prefixIcon: const Icon(
                    //         CupertinoIcons.clock_fill,
                    //         color:
                    //         AppColors.colorPrimaryDark,
                    //         size: 20,
                    //       ),
                    //     ),
                    //     onFieldSubmitted: (_) => _birthPlaceFocusNode.requestFocus(),
                    //     focusNode: _birthTimeFocusNode,
                    //     validator: (value) {
                    //       if (value == null || value.isEmpty) {
                    //         return AppStrings.formError.tr;
                    //       }
                    //       return null;
                    //     },
                    //
                    //   ),
                    //
                    //
                    //
                    // ),

                    const Gap(Dimensions.gapExtraLarge),
                    CustomTextRegular("Location"),
                    const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                    GestureDetector(
                        onTap: () async {
                          String? placeApiKey = Constants.placeAPiKey;
                          var result = await Get.to(SearchPlaceScreen(placeApiKey.toString()));
                          if (result != null) {
                            _birthPlaceController.text =
                                result['name'].toString();
                            _kundliLatitude.text = result['latitude'].toString();
                            _kundliLongitude.text = result['longitude'].toString();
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
                              hintText: 'Select location',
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
                              return AppLocalizations.of(context).translate('formError');
                            }
                            return null;
                          },
                        )



                    ),
                  ],
                ),
              ),
              const Gap(Dimensions.gapExtraExtraLarge),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeDefault),
                child: CustomElevatedButton(
                  text: 'Create Panchang',
                  backgroundColor: AppColors.appThemColorColor,
                  textColor: AppColors.toolbarText,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      KundliData data = KundliData(
                          _nameController.text.toString(),
                          _birthDateController.text.toString(),
                          _birthTimeController.text.toString(),
                          '5.5',
                          _kundliLatitude.text.toString(),
                          _kundliLongitude.text.toString(),
                          _birthPlaceController.text.toString(),
                          'en');
                      Get.off(PanchangDetailScreen(), arguments: data);

                    }

                  },
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
