import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/utils/constents.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/common_mehtods.dart';
import '../../../../utils/dimensions.dart';
import '../controller/numerology_controller.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_elevated_button.dart';
import '../widget/text/custom_text_regular.dart';
import 'numerology_detail_screen.dart';

class NumerologySubmitScreen extends StatelessWidget {
  NumerologySubmitScreen({super.key}) {
    // Load the saved form data when the screen initializes
    // controller.nameController.text =
    //     Constants.box.read('numerologyData')?['name'] ?? '';
    // controller.dobController.text =
    //     Constants.box.read('numerologyData')?['dob'] ?? '';
  }

  final _formKey = GlobalKey<FormState>();
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _birthDataFocusNode = FocusNode();
  final NumerologyController controller = Get.put(NumerologyController());

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
      child: Scaffold(
      appBar: CustomAppBar(
          title: AppLocalizations.of(context).translate('numerology')),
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
                  const Gap(Dimensions.gapExtraLarge),
                  CustomTextRegular(
                      AppLocalizations.of(context).translate('name')),
                  const SizedBox(height: Dimensions.sizedBoxExtraSmall),
                  TextFormField(
                    controller: controller.nameController,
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
                        _birthDataFocusNode.requestFocus(),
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
                          context, controller.dobController);
                    },
                    child: TextFormField(
                      controller: controller.dobController,
                      style: const TextStyle(
                        color: AppColors.black1,
                        fontSize: Dimensions.fontSizeDefault,
                      ),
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
                          color: AppColors.black1,
                        ),
                        enabled: false,
                        prefixIcon: const Icon(
                          CupertinoIcons.calendar,
                          color: AppColors.colorPrimaryDark,
                          size: 20,
                        ),
                      ),
                      onFieldSubmitted: (_) => _nameFocusNode.requestFocus(),
                      focusNode: _birthDataFocusNode,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppLocalizations.of(context)
                              .translate('formError');
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ),
            const Gap(Dimensions.gapExtraExtraLarge),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeDefault),
              child: CustomElevatedButton(
                text: AppLocalizations.of(context).translate('submit'),
                backgroundColor: AppColors.appThemColorColor,
                textColor: AppColors.toolbarText,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Save the data in local storage
                    // Constants.box.write('numerologyData', {
                    //   'name': controller.nameController.text.toString(),
                    //   'dob': controller.dobController.text.toString()
                    // });
                    var data = {
                      'name': controller.nameController.text.toString(),
                      'dob': controller.dobController.text.toString()
                    };
    
                    // Check if the user is logged in
                    bool isLoggedIn =
                        Constants.box.read('access_token') != null &&
                            Constants.box.read('access_token') != "";
    
                    if (isLoggedIn) {
                      CommonMethods.sendData(
                          "${AppLocalizations.of(context).translate('numerology')}",
                          "${jsonEncode(data)}");
                      // If logged in, navigate to the numerology details screen
                      Get.to(NumerologyDetailScreen(), arguments: {
                        'name': controller.nameController.text.toString(),
                        'dob': controller.dobController.text.toString()
                      });
                    } else {
                      // If not logged in, navigate to the login screen first
                      Get.to(LoginPage());
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    ),
        );
  }
}
