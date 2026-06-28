import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';

import '../../../../utils/app_strings.dart';
import '../../../../utils/dimensions.dart';
import '../../../../utils/images.dart';
import '../../../main.dart';

class EmptyScreen extends StatelessWidget {
  const EmptyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(Images.emptyScreen,height: 150,width: 150),
          CustomTextRegular(
            AppLocalizations.of(context).translate('noRecordFound'),
            fontSize: Dimensions.fontSizeLarge,
          ),
        ],
      ),
    );
  }
}
