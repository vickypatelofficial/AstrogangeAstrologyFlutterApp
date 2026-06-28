// ignore_for_file: use_build_context_synchronously

import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';

import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:uuid/uuid.dart';

import 'package:sjdvs/utils/constents.dart' as cons;

String generateUUID() {
  var uuid = Uuid();
  return uuid.v4(); // Generate a v4 (random) UUID
}

class AstrologerProfileWidget2 extends StatefulWidget {
  final AstrologerEntity data;
  const AstrologerProfileWidget2({
    super.key,
    required this.data,
  });

  @override
  State<AstrologerProfileWidget2> createState() =>
      _AstrologerProfileWidget2State();
}

class _AstrologerProfileWidget2State extends State<AstrologerProfileWidget2> {
  final userBox = UserEntityDataSource();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bool astrologerAvailable =
        widget.data.isOnline != null && widget.data.isOnline == 1;
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: Constants.darkAccent),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black12.withOpacity(0.01),
                blurRadius: 6,
                spreadRadius: 4)
          ],
          borderRadius: SmoothBorderRadius(
              cornerRadius: Dimensions.height5 * 4, cornerSmoothing: 1)),
      padding: EdgeInsets.symmetric(
          horizontal: Dimensions.width8 * 2, vertical: Dimensions.height5 * 3),
      margin: EdgeInsets.symmetric(
          horizontal: Dimensions.width3 * 6, vertical: Dimensions.height5 * 2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                constraints: const BoxConstraints(maxHeight: 100),
                height: Dimensions.height5 * 20,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                            border: Border.all(
                                strokeAlign: BorderSide.strokeAlignOutside,
                                color: Constants.darkAccent),
                            borderRadius: SmoothBorderRadius(
                                cornerRadius: Dimensions.height5 * 3,
                                cornerSmoothing: 1)),
                        child: CachedNetworkImage(
                          imageUrl: cons.Constants.imageBaseUrl +
                              widget.data.image.toString(),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -Dimensions.height2 * 6.5,
                      left: -Dimensions.width5,
                      child: Material(
                        elevation: 0,
                        color: Colors.white,
                        borderRadius: SmoothBorderRadius(
                            cornerRadius: Dimensions.height5 * 2),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Text(
                            "${widget.data.rating ?? ""} 🌟",
                            style: CustomStyles.mediumBodyTextStyle,
                          ),
                        ),
                      ),
                    ),
                    if (astrologerAvailable)
                      Positioned(
                        bottom: -Dimensions.height2 * 6.5,
                        right: -Dimensions.width5,
                        child: Material(
                          elevation: 0,
                          color: Colors.white,
                          borderRadius: SmoothBorderRadius(
                              cornerRadius: Dimensions.height5 * 20),
                          child: const Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Icon(
                                Icons.circle,
                                color: Colors.blue,
                              )),
                        ),
                      )
                  ],
                ),
              ),
              addHorizontalSpace(18),
              SizedBox(
                width: Dimensions.width8 * 28,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.data.name.toString(),
                      style: CustomStyles.buttonTextStyle
                          .copyWith(color: Constants.secondaryColor),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    addVerticalSpace(4),
                    Text(
                      "Experience- ${widget.data.experience} years+",
                      style: CustomStyles.smallbuttonTextStyle,
                    ),
                    addVerticalSpace(2),
                    Text(
                      "Skills- ${widget.data.skills!.map((e) => e).toString().replaceAll("(", "").replaceAll(")", "")}",
                      style: CustomStyles.regularBodyTextStyle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              )
            ],
          ),
          addVerticalSpace(20),
          SizedBox(
              height: 40,
              child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: widget.data.languages!.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, i) {
                    return Container(
                      margin: EdgeInsets.only(right: Dimensions.width5 * 2),
                      padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.width8 * 2,
                          vertical: Dimensions.height5 * 2),
                      decoration: BoxDecoration(
                          color: Colors.blue[100],
                          borderRadius: SmoothBorderRadius(
                              cornerRadius: Dimensions.height5 * 4,
                              cornerSmoothing: 1)),
                      child: Center(
                        child: Text(
                          widget.data.languages![i],
                          style: CustomStyles.mediumBodyTextStyle,
                        ),
                      ),
                    );
                  })),
          addVerticalSpace(20),
          cons.Constants.box.read("userType") == "Astrologer"|| cons.Constants.box.read("userType") == "Seller"
              ? SizedBox()
              : GradientButton(
                colors: [
                  Colors.green[500]!,
                  Colors.green[500]!,
                ],
                onPressed: () async {
                  Navigator.pushNamed(context, LoginPage.routeName);
                },
                child: Text(
                  "Login",
                  style: TextStyle(
                      color:
                          astrologerAvailable ? Colors.white : Colors.grey),
                ),
              )
        ],
      ),
    );
  }
}
