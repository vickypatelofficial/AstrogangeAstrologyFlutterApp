import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:get/get.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';

import '../../../../utils/app_strings.dart';
import '../../../utils/app_colors.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final Function()? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final BorderRadius? borderRadius;

  const CustomElevatedButton({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final TextStyle textStyle = TextStyle(
        color: textColor ?? AppColors.black1,
        fontSize: 14,
        letterSpacing: 1,
    );

    return SizedBox(
      width: Get.width,
      child: ElevatedButton(
        onPressed: () async {

          bool isConnected = await _isConnectedToInternet();

          if (FocusManager.instance.primaryFocus != null) {
            FocusManager.instance.primaryFocus!.unfocus();
          }

          if (!isConnected) {
            showNoNetworkDialog();
          } else {
            onPressed?. call();
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.black8,
          padding: const EdgeInsets.only(top: 12, bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(8),
          ),
        ),
        child: Text(
          text,
          style: textStyle,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Future<bool> _isConnectedToInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }
  void showNoNetworkDialog() {
    Get.defaultDialog(
      title: AppStrings.noInternet.tr,
      barrierDismissible: false,
      content: Text(AppStrings.noInternetMsg.tr),
      confirm: TextButton(
        onPressed: () {
          Get.back();
        },
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.appThemColorColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.appThemColorColor,
                borderRadius: BorderRadius.circular(5),
              ),
              child: CustomTextRegular("Ok",color: AppColors.toolbarText,)
          ),
        ),
      ),
    );
  }
}
