import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_home.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_list.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/home_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/pandit_home.dart';
import 'package:sjdvs/chat2/features/notification/local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/chat2/features/notifications/admin_notification/notification_admin.dart';
import 'package:sjdvs/utils/constents.dart';

class NotificationHandler {
  @pragma('vm:entry-point')
  static Future<void> backgroundHandler(RemoteMessage message) async {
    if (message.data['type'] == 'call') {
      LocalNotificationService.createanddisplaynotification(message);
    }
  }

  static notificationHn({required BuildContext context}) async {
    LocalNotificationService.initialize(context);
    FirebaseMessaging.onBackgroundMessage(backgroundHandler);
    

    // Foreground → सिर्फ notification show करना
    FirebaseMessaging.onMessage.listen((message) {
      debugPrint("🔔 Foreground onMessage: ${message.data}");
      if (message.notification != null) {
        LocalNotificationService.createanddisplaynotification(message);
        // _handleNavigation(context, message.data);
      }
    });

    // Background (app खुला है लेकिन minimized)
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      debugPrint("📲 Background tap: ${message.data}");
      _handleNavigation(context, message.data);
    });

    // Terminated (app बंद था और notification tap किया)
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      debugPrint("🚀 Terminated tap: ${initialMessage.data}");
      _handleNavigation(context, initialMessage.data);
    }
  }

  static void _handleNavigation(
      BuildContext context, Map<String, dynamic> data) {
    switch (data["type"]){
      case "chat":
        if (Constants.box.read("userType") == "User") {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
            (route) => false,
          );
        } else {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const AstrologerHomePage()),
            (route) => false,
          );
        }
        break;

      case "admin_notification":
        Navigator.pushNamed(context, NotificationScreenExa.routeName);
        break;

      case "chat-request":
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => AstrologerList()),
          (route) => false,
        );
        break;

       case "new_puja_lead":
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const PanditHomePage()),
          (route) => false,
        );
        break;

      default:
        break;
    }
  }
}
