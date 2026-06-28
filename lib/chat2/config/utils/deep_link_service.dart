import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/screens/auth/puja_booking_form.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/other/handmade_kundli.dart';
import 'package:sjdvs/screens/pandit/pandit_registration.dart';
import 'package:sjdvs/screens/product/product_detail_screen.dart';
import 'package:sjdvs/utils/constents.dart';

class AppLinkService {
  final GlobalKey<NavigatorState> navigatorKey;
  StreamSubscription<Uri?>? _subscription;

  AppLinkService({required this.navigatorKey});

  Future<void> init() async {
    // Handle cold start links
    try {
      final initialUri = await AppLinks().getInitialLink();
      debugPrint("==initialUri=====$initialUri==");
      if (initialUri != null) _handleDeepLink(initialUri);
    } catch (e) {
      debugPrint("Failed to get initial app link: $e");
    }

    // Handle stream for links while app is running
    _subscription = AppLinks().uriLinkStream.listen((uri) {
      if (uri != null) _handleDeepLink(uri);
    }, onError: (err) {
      debugPrint("AppLinkService error: $err");
    });
  }

  void dispose() {
    _subscription?.cancel();
  }

  void _handleDeepLink(Uri uri) {
    final params = uri.queryParameters;
    final segments = uri.pathSegments;
    debugPrint("Deep link received: $uri");
    debugPrint("Segments: $segments");

    if (segments.isNotEmpty) {
      final path = segments[0];
      final slug = segments.length > 1 ? segments[1] : "";

      if (navigatorKey.currentState == null) return;

      // ✅ Show back button & go back to Home on press
      switch (path) {
        case 'product-detail':
          navigatorKey.currentState?.pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => ProductDetailScreen(
                title: params['title'] ?? 'Product',
                api: "${Constants.products}?slug=$slug",
              ),
            ),
            (route) => route.isFirst, // keep Home at bottom
          );
          break;

        case 'puja-detail':
          navigatorKey.currentState?.pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => DetailScreen(
                isPuja: true,
                title: 'Puja',
                api: 'puja?slug=$slug',
              ),
            ),
            (route) => route.isFirst,
          );
          break;

        case 'kundli':
          navigatorKey.currentState?.pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const HandMadeKundliScreen(
                argu: {
                  "title": "Hand Made Kundli",
                  "type": "HandMadeKundli",
                },
              ),
            ),
            (route) => route.isFirst,
          );
          break;

        case 'pandit_registration':
          navigatorKey.currentState?.pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const PanditRegistrationForm(),
            ),
            (route) => route.isFirst,
          );
          break;

        case 'book_pandit':
          navigatorKey.currentState?.pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const PujaBookingForm(),
            ),
            (route) => route.isFirst,
          );
          break;

        default:
          debugPrint("Unknown deep link path: $path");
      }
    }
  }
}
