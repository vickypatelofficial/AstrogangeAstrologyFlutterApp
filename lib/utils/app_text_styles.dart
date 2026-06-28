
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/constents.dart';


class AppTextStyle {
   static  TextStyle cardtitleStyle = TextStyle(
    fontSize: Constants.box.read("selectedLanguage")=="hi"?16:13,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  );
   static TextStyle cardtitleStyle2 = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?16: 13,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  );
   static TextStyle cardtitleStyle3 = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?16: 13,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  );
  static TextStyle titleStyle = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?27: 24,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static TextStyle subtitleStyle = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?22: 18,
    fontWeight: FontWeight.normal,
    color: Colors.grey,
  );

  static TextStyle headingStyle = TextStyle(
    fontSize: Constants.box.read("selectedLanguage")=="hi"?21:17,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static TextStyle subheadingStyle = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?20: 17,
    fontWeight: FontWeight.normal,
    color: Colors.black,
  );
    static TextStyle drawerStyle = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?18: 15,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );

  static TextStyle bodyTextStyle = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?14: 12,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static TextStyle buttonTextStyle = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?16: 13,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static TextStyle errorTextStyle = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?20: 17,
    fontWeight: FontWeight.normal,
    color: Colors.red,
  );

  static TextStyle linkTextStyle = TextStyle(
    fontSize:Constants.box.read("selectedLanguage")=="hi"?20: 17,
    fontWeight: FontWeight.normal,
    color: Colors.blue,
    decoration: TextDecoration.underline,
  );

  // Add more text styles as needed
}
