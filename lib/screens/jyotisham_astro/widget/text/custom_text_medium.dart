import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import '../../../../../utils/dimensions.dart';

class CustomTextMedium extends StatelessWidget {
  String text;
  int? maxLines;
  TextAlign? textAlign;
  double? fontSize;
  Color? color;

  CustomTextMedium(this.text, {this.maxLines, this.textAlign, this.fontSize,this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize ?? Dimensions.fontSizeDefault,
        color: color ?? Colors.black,
        fontWeight: FontWeight.w600
      ),
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.left,
    );
  }
}
