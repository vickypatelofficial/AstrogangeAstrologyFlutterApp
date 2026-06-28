import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool isBackButtonExist;
  final IconData? icon;
  final Function? onActionPressed;
  final Function? onBackPressed;

  const CustomAppBar({
    super.key,
    required this.title,
    this.isBackButtonExist = true,
    this.icon,
    this.onActionPressed,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.appThemColorColor,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 0,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Container(
        height: preferredSize.height,
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.only(left: 5.0),
          child: Row(
            children: [
              isBackButtonExist
                  ? IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 20,
                  color: AppColors.toolbarText,
                ),
                onPressed: () => onBackPressed != null
                    ? onBackPressed!()
                    : Get.back(),
              )
                  : const SizedBox.shrink(),
              const Gap(Dimensions.gapExtraSmall),
              Expanded(
                child: CustomTextRegular(
                    title.toString(),
                  fontSize: Dimensions.fontSizeLarge,
                  color: AppColors.toolbarText,
                  maxLines: 1,
                )
              ),
              icon != null
                  ? IconButton(
                icon: Icon(
                  icon,
                  size: 24,
                  color: AppColors.toolbarText,
                ),
                onPressed: onActionPressed as void Function()?,
              )
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
