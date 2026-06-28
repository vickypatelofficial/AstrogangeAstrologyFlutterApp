import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_medium.dart';

import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../model/home_menu_model.dart';

class FreeServiceWidget extends StatelessWidget {
  HomeMenuModel item;
  FreeServiceWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(right: 5.0,top: 1,left: 2),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            padding: const EdgeInsets.all(1.0),
            decoration: BoxDecoration(
              // border: Border.all(color: AppColors.grey,),
              borderRadius: BorderRadius.circular(10),
              color: AppColors.white,
              boxShadow: const [
                BoxShadow(
                    offset: Offset(0, 1),
                    blurRadius: 1,
                    color: Colors.grey
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  item.image,
                  height: 50,
                  width: 50,
                ),

                SizedBox(
                  width: 100,
                  child: CustomTextMedium(
                    item.title,
                    textAlign: TextAlign.center,
                    color: AppColors.colorPrimaryVariant,
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
