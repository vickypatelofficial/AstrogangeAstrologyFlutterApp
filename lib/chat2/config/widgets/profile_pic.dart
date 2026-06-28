import 'package:cached_network_image/cached_network_image.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';


class ProfilePic extends StatelessWidget {
  final bool? isME;
  final String url;

  const ProfilePic({
    Key? key,
    this.isME,
    required this.url,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Container(
      height: MediaQuery.of(context).size.height * 24,
      width: MediaQuery.of(context).size.width * 24,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: Colors.white,
          shape: isME == true ? BoxShape.rectangle : BoxShape.circle,
          borderRadius: isME == true
              ? SmoothBorderRadius(
                  cornerRadius: MediaQuery.of(context).size.height * 10, cornerSmoothing: 1)
              : null),
      child: AspectRatio(
        aspectRatio: 1,
        child: CachedNetworkImage(
          imageUrl: url,
          color: Colors.white,
          fit: BoxFit.cover,
          fadeInDuration: const Duration(milliseconds: 600),
          fadeOutDuration: const Duration(milliseconds: 600),
          imageBuilder: (context, imageProvider) => Container(
            width: MediaQuery.of(context).size.width,
            height:MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              shape: isME == true ? BoxShape.rectangle : BoxShape.circle,
              image: DecorationImage(image: imageProvider, fit: BoxFit.contain),
            ),
          ),
          errorWidget: (context, url, error) => FittedBox(
              fit: BoxFit.contain,
              child: Image.asset("assets/images/avatar.jpg")),
        ),
      ),
    ));
  }
}
