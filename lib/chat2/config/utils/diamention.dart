import 'package:get/get.dart';

class Dimensions {
  //h=926.0 w= 428.0  13-pro max
  static double screenHeight = Get.context!.height;
  static double screenWidth = Get.context!.width;

  //icon image size
  static double iconImageWidth = screenWidth / 5.706;
  static double nameImageWidth = screenWidth / 2.85;

  //constant spaces
  static double width3 = screenWidth / 142.66;
  static double width5 = screenWidth / 85.6;
  static double width8 = screenWidth / 53.5;
  static double height5 = screenHeight / 185.2;
  static double height2 = screenHeight / 463;

  //Font size
  static double font2 = screenHeight / 463;
  static double font5 = screenHeight / 185.2;
}