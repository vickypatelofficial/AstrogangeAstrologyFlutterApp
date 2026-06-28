import 'dart:convert';
import 'package:flutter_callkit_incoming/entities/entities.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_home.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/home_page.dart';
import 'package:sjdvs/chat2/features/notifications/admin_notification/notification_admin.dart';

import 'package:sjdvs/chat2/features/home/presentation/pages/pandit_home.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:sjdvs/chat2/features/videocall/pages/video_call_screen.dart';
import 'package:sjdvs/utils/constents.dart' as cons;

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class LocalNotificationService {
  static final uuid = Uuid();

  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Handle notifications permissions
  static Future<void> notficationsPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    var androidImplementation =
        _notificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidImplementation != null) {
      await androidImplementation.requestNotificationsPermission();
    }

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: false,
      criticalAlert: true,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  // Initialize the notification service
  static void initialize(BuildContext context) async {
    initializeCallKitListeners();
    await notficationsPermission();

    const initializationSettingsAndroid =
        AndroidInitializationSettings('@drawable/logo');

    const initializationSettingsIOS = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    var initializationSettings = const InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse details) {
        if (details.payload != null) {
          final data = jsonDecode(details.payload!);
          debugPrint("📲 Notification tapped → $data");

          /// Navigation here based on payload
          switch (data["type"]) {
            case "chat":
              if (cons.Constants.box.read("userType") == "User") {
                Navigator.pushNamed(context, HomePage.routeName);
              } else {
                Navigator.pushNamed(context, AstrologerHomePage.routeName);
              }
              break;

            case "admin_notification":
              Navigator.pushNamed(context, NotificationScreenExa.routeName);
              break;

            case "chat-request":
              Navigator.pushNamed(context, "/astrologerList");
              break;
            case "new_puja_lead":
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => PanditHomePage()),
                (route) => false,
              );
              break;

            default:
              break;
          }
        }
      },
    );
  }

  // Create and display notifications based on message type
  static Future<void> createanddisplaynotification(
      RemoteMessage message) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'astrosane',
      'astrosane',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: false,
      enableVibration: true,
      playSound: true,
      sound: RawResourceAndroidNotificationSound("notification_chat"),
    );

    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    String? type = message.data['type'];
    String title;
    String body;

    if (type == 'call') {
      title = 'Incoming Call';
      body = 'You have an incoming call';
      String callId =
          message.data['uuid'] ?? LocalNotificationService.uuid.v4();
      showCallkitIncoming(callId, message.data);
    } else {
      title = message.notification?.title ?? 'Notification';
      body = message.notification?.body ?? 'You have a new notification';

      await _notificationsPlugin.show(
        message.hashCode,
        title,
        body,
        platformChannelSpecifics,
        payload: jsonEncode(message.data), // 👈 Tap event में यही मिलेगा
      );
    }
  }
}

// Function to show incoming call using CallKit
Future<void> showCallkitIncoming(
    String uuid, Map<String, dynamic>? data) async {
  final params = CallKitParams(
    id: uuid,
    nameCaller: 'AstroSane',
    appName: 'AstroSane',
    handle: '0123456789',
    type: 0,
    duration: 30000,
    textAccept: 'Accept',
    textDecline: 'Decline',
    missedCallNotification: const NotificationParams(
      showNotification: true,
      isShowCallback: false,
      subtitle: 'Missed call',
    ),
    extra: data,
    headers: <String, dynamic>{'apiKey': 'Abc@123!', 'platform': 'flutter'},
    android: const AndroidParams(
      isCustomNotification: true,
      isShowFullLockedScreen: true,
      isShowLogo: false,
      ringtonePath: 'system_ringtone_default',
      actionColor: '#4CAF50',
      textColor: '#ffffff',
    ),
    ios: const IOSParams(
      iconName: 'CallKitLogo',
      handleType: '',
      supportsVideo: true,
      maximumCallGroups: 2,
      maximumCallsPerCallGroup: 1,
      audioSessionMode: 'default',
      audioSessionActive: true,
      audioSessionPreferredSampleRate: 44100.0,
      audioSessionPreferredIOBufferDuration: 0.005,
      supportsDTMF: true,
      supportsHolding: true,
      supportsGrouping: false,
      supportsUngrouping: false,
      ringtonePath: 'system_ringtone_default',
    ),
  );
  await FlutterCallkitIncoming.showCallkitIncoming(params);
}

// Initialize CallKit listeners
void initializeCallKitListeners() {
  FlutterCallkitIncoming.onEvent.listen((event) {
    switch (event!.event) {
      case Event.actionCallAccept:
        Map<String, dynamic> data =
            Map<String, dynamic>.from(event.body['extra'] as Map);
        _onCallAccepted(data);
        break;
      case Event.actionCallDecline:
        _onCallDeclined(event.body);
        break;
      case Event.actionCallEnded:
        _onCallEnded(event.body);
        break;
      case Event.actionCallTimeout:
        Map<String, dynamic> data = event.body['extra'];
        _onCallTimeout(data);
        break;
      default:
        break;
    }
  });
}

// CallKit action handlers
void _onCallAccepted(Map<String, dynamic> body) {
  Get.to(JoinChannelAudio(
    agoraToken: "${body['agora_token']}",
    channelName: '${body['channelName']}',
    isReceiverScreen: true,
    maxDuration: 0,
  ));
}

void _onCallDeclined(Map<String, dynamic> body) async {
  await FlutterCallkitIncoming.endAllCalls();
}

void _onCallEnded(Map<String, dynamic> body) async {
  await FlutterCallkitIncoming.endAllCalls();
}

void _onCallTimeout(Map<String, dynamic> body) async {
  const String apiUrl = '${Constants.baseUrl}missed_call';
  final String callerId = body['caller_id'];
  final String callerName = body['caller_name'];
  final String callerNumber = body['caller_number'];
  final String receiverId = body['receiver_id'];
  final String receiverName = body['receiver_name'];
  final String receiverNumber = body['receiver_number'];

  try {
    await FlutterCallkitIncoming.endAllCalls();
    final http.Response response = await http.post(
      Uri.parse(apiUrl),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${cons.Constants.box.read("access_token")}',
      },
      body: jsonEncode(<String, dynamic>{
        'caller_id': callerId,
        'caller_name': callerName,
        'caller_number': callerNumber,
        'receiver_id': receiverId,
        'receiver_name': receiverName,
        'receiver_number': receiverNumber,
        'type': 'Missed Call',
      }),
    );
    if (response.statusCode == 200) {}
  } catch (e) {
    // Error handling
  }
}
