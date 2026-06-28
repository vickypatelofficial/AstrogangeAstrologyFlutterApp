import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';

import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';

class CustomTableRow extends StatelessWidget {
  final String title;
  final String boy;
  final String girl;
  final Color? color;

  const CustomTableRow(
      {super.key, required this.title,
      required this.boy,
      required this.girl,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Table(
      children: [
        TableRow(
          decoration: BoxDecoration(
            color: color,
          ),
          children: [
            TableCell(
              child: Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left: Dimensions.paddingSizeDefault),
                child: CustomTextRegular(
                  title,
                ),
              ),
            ),

            TableCell(
              child: Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left: Dimensions.paddingSizeExtraLarge,right: Dimensions.paddingSizeDefault), // Adjust the padding as needed
                child: CustomTextRegular(boy),
              ),
            ),
            TableCell(
              child: Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left: Dimensions.paddingSizeExtraLarge,right: Dimensions.paddingSizeDefault),// Adjust the padding as needed
                child: CustomTextRegular(girl),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
class CustomTableRowRadius extends StatelessWidget {
   final String title;
   final String boy;
   final String girl;
   final Color? color;

  const CustomTableRowRadius(
      {super.key, required this.title,
        required this.boy,
        required this.girl,
        this.color});

  @override
  Widget build(BuildContext context) {
    return Table(
      children: [
        TableRow(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),

            ),
              color: color ?? AppColors.colorPrimaryVariant,
          ),
          children: [
            TableCell(
              child: Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left: Dimensions.paddingSizeDefault),
                child: CustomTextRegular(
                  title,color: AppColors.toolbarText
                ),
              ),
            ),

            TableCell(
              child: Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left:Dimensions.paddingSizeExtraLarge,right: Dimensions.paddingSizeDefault),// Adjust the padding as needed
                child: CustomTextRegular(boy ,color: AppColors.toolbarText,),
              ),
            ),
            TableCell(
              child: Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left: Dimensions.paddingSizeExtraLarge,right: Dimensions.paddingSizeDefault), // Adjust the padding as needed
                child: CustomTextRegular(girl,color: AppColors.toolbarText),
              ),
            ),

          ],
        ),
      ],
    );
  }
}
class CustomTableRowBottum extends StatelessWidget {
  // final List<String> values;

  final String title;
  final String boy;
  final String girl;
  final Color? color;

  const CustomTableRowBottum(
      {super.key, required this.title,
        required this.boy,
        required this.girl,
        required this.color});

  @override
  Widget build(BuildContext context) {
    return Table(
      children: [
        TableRow(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),

            ),
            color: color,
          ),
          children: [
            TableCell(
              child: Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left: Dimensions.paddingSizeDefault),
                child: CustomTextRegular(
                  title,
                ),
              ),
            ),

            TableCell(
              child: Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left: Dimensions.paddingSizeExtraLarge,right: Dimensions.paddingSizeDefault), // Adjust the padding as needed
                child: CustomTextRegular(boy),
              ),
            ),
            TableCell(
              child: Padding(
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall,bottom: Dimensions.paddingSizeSmall,left: Dimensions.paddingSizeExtraLarge,right: Dimensions.paddingSizeDefault), // Adjust the padding as needed
                child: CustomTextRegular(girl),
              ),
            ),
          ],
        ),
      ],
    );
  }
}