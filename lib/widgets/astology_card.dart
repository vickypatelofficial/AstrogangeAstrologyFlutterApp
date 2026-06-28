import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/placholder.dart';
import 'package:sjdvs/widgets/shadow_container.dart';

class AstrologyCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback? onPressed;
  final VoidCallbackAction? viewAppbtn;

  const AstrologyCard({
    Key? key,
    required this.imagePath,
    required this.title,
    this.onPressed,
    this.viewAppbtn,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onPressed,
      child: ShadowContainer(
          child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
         ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: CachedNetworkImage(
              imageUrl: Constants.imageBaseUrl + imagePath,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
             
              errorWidget: (context, url, error) =>
                   PlaceHolderWidget(),
            ),
          ),
          SizedBox(width: 8,),
          Expanded(
            child: Text(
              title,
              style: AppTextStyle.cardtitleStyle,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      )),
    );
    
   


  }
}
