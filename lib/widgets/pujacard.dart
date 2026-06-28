import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/placholder.dart';

class PujaCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  String pujaTypeVal;
  final String pujaAmount;
  final List<String> pujaTypes;
  final Function() onDetailPressed;
  final Function() onBookPressed;
  final void Function(String?)? onCahnged;

  PujaCard({
    required this.imageUrl,
    required this.title,
    required this.pujaTypes,
    required this.onDetailPressed,
    required this.onBookPressed,
    required this.onCahnged,
    required this.pujaTypeVal,
    required this.pujaAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      margin: EdgeInsets.all(8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5),
        color: Colors.white,
        child: Row(
          children: [
            CachedNetworkImage(
              height: 100,
              width: 100,
              imageUrl: Constants.imageBaseUrl + imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => SpinKitCircle(
                color: AppColors.appThemColorColor,
                size: 50.0,
              ),
              errorWidget: (context, url, error) => PlaceHolderWidget(),
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  DropdownButtonFormField<String>(
                    value: pujaTypeVal,
                    decoration: InputDecoration(
                        labelText: "Select Puja Type",
                        labelStyle: AppTextStyle.subtitleStyle
                            .copyWith(color: AppColors.appThemColorColor),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        isDense: true,
                        focusedBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: AppColors.appThemColorColor),
                            borderRadius: BorderRadius.circular(8)),
                        border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8))),
                    items: pujaTypes.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (val) {
                      pujaTypeVal = val!;
                    },
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 30,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: onDetailPressed,
                          child: Text(
                            'Puja Detail',
                            style: AppTextStyle.buttonTextStyle,
                          ),
                          style: ButtonStyle(backgroundColor:
                              MaterialStateProperty.resolveWith<Color?>(
                                  (Set<MaterialState> states) {
                            return AppColors.appThemColorColor;
                          }), foregroundColor:
                              MaterialStateProperty.resolveWith<Color?>(
                                  (Set<MaterialState> states) {
                            return AppColors.white;
                          })),
                        ),
                        ElevatedButton(
                          onPressed: onBookPressed,
                          child: Text(
                            'Book Puja',
                            style: AppTextStyle.buttonTextStyle,
                          ),
                          style: ButtonStyle(backgroundColor:
                              MaterialStateProperty.resolveWith<Color?>(
                                  (Set<MaterialState> states) {
                            return AppColors.appThemColorColor;
                          }), foregroundColor:
                              MaterialStateProperty.resolveWith<Color?>(
                                  (Set<MaterialState> states) {
                            return AppColors.white;
                          })),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
