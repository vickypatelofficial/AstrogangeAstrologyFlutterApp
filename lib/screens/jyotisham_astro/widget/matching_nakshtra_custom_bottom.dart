import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';

import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../model/menu_model.dart';

class CustomBottomSheet extends StatelessWidget {
  final List<MenuModel> horoscopeListCo;
  final Function(int) onItemSelected;

  const CustomBottomSheet({super.key, required this.horoscopeListCo, required this.onItemSelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 0,
          mainAxisSpacing: 0,
        ),
        itemCount: horoscopeListCo.length,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              horoscopeListCo[index].number;
              onItemSelected(index);
              Navigator.pop(context);
            },
            child: Padding(
              padding: const EdgeInsets.only(left:Dimensions.paddingSizeDefault,right:Dimensions.paddingSizeDefault,top:Dimensions.paddingSizeExtraSmall),
              child: Column(
                children: [
                  const Gap(Dimensions.gapLarge),
                  Container(
                    height: 70,
                    width: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.appThemColorColor,width: 0.5),
                    ),
                    child: Center(
                      child: Image.asset(horoscopeListCo[index].image,height: 35,width: 35,),
                    ),
                  ),
                  const Gap(Dimensions.gapExtraSmall),
                  Expanded(child: CustomTextRegular(horoscopeListCo[index].title,))
                ],
              )
            ),
          );
        },
      ),
    );
  }
}
