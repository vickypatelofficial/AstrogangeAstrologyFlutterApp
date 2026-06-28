import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/screens/auth/puja_booking_form.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/other/handmade_kundli.dart';
import 'package:sjdvs/screens/pandit/pandit_registration.dart';

import 'package:sjdvs/screens/product/product_detail_screen.dart';
import 'package:sjdvs/utils/constents.dart' show Constants;

import 'dart:convert';

void handlePopupNavigation(
    BuildContext context, String popupType, String popupLink) {

  String lang =
      "${Constants.box.read("selectedLanguage") == "hi" ? "56" : "33"}"; // 'hi' ya 'en'

  String actualLink = popupLink;
  try {
    final decoded = json.decode(popupLink);
    if (decoded is Map) {
      if (lang == '56' &&
          (decoded['popup_link_hi'] ?? decoded['link_hi']) != null) {
        actualLink = decoded['popup_link_hi'] ?? decoded['link_hi'];
      } else if ((decoded['popup_link_en'] ?? decoded['link_en']) != null) {
        actualLink = decoded['popup_link_en'] ?? decoded['link_en'];
      }
    }
  } catch (_) {
    // Not a JSON, use as is
  }

  switch (popupType) {
    case 'kundli':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const HandMadeKundliScreen(
              argu: {"title": "Hand Made Kundli", "type": "HandMadeKundli"}),
        ),
      );
      break;

    case 'pandit_registration':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const PanditRegistrationForm(),
        ),
      );
      break;
    case 'book_pandit':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const PujaBookingForm(),
        ),
      );
      break;

    case 'puja_booking':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetailScreen(
            isPuja: true,
            title: "Special Puja",
            api: 'puja?slug=$actualLink',
          ),
        ),
      );
      break;

    case 'puja_samagri':
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailScreen(
            title: "Samagri",
            api: "${Constants.products}?slug=$actualLink",
          ),
        ),
      );
      break;

    default:
      debugPrint("Unknown popup type: $popupType");
  }
}
