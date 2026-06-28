import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:sjdvs/utils/app_colors.dart';

import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/placholder.dart';
import 'package:sjdvs/widgets/shadow_container.dart';

class CommonCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback? onPressed;

  const CommonCard({
    Key? key,
    required this.imagePath,
    required this.title,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: ShadowContainer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: onPressed,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7.0),
                child: CachedNetworkImage(
                  imageUrl: Constants.imageBaseUrl + imagePath,
                  width: 85,
                  height: 65,
                  fit: BoxFit.fill,
               
                  errorWidget: (context, url, error) => PlaceHolderWidget(),
                ),
              ),
            ),
            SizedBox(height: 5,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                title,
                style: AppTextStyle.cardtitleStyle3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CommonCard2 extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback? onPressed;

  const CommonCard2({
    Key? key,
    required this.imagePath,
    required this.title,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: ShadowContainer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: onPressed,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7.0),
                child: CachedNetworkImage(
                  imageUrl: Constants.imageBaseUrl + imagePath,
                  width: 85,
                  height: 65,
                  fit: BoxFit.cover,
                   placeholder: (context, url) => SpinKitCircle(
                        color: AppColors.appThemColorColor,
                        size: 50.0,
                      ),
                  errorWidget: (context, url, error) => PlaceHolderWidget(),
                ),
              ),
            ),
            SizedBox(height: 3,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                title,
                style: AppTextStyle.cardtitleStyle,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
