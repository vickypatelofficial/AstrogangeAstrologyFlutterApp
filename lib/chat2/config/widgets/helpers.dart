import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:intl/intl.dart';

import 'package:sjdvs/chat2/config/services/firebase_chat_core.dart';

import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;

Widget addVerticalSpace(double height) {
  return SizedBox(
    height: height,
  );
}

Widget addHorizontalSpace(double width) {
  return SizedBox(width: width);
}

bool validateMobile(String value) {
  String pattern = r'(^(?:[+0]9)?[0-9]{10,20}$)';
  RegExp regExp = RegExp(pattern);
  if (value.isEmpty) {
    return false;
  } else if (!regExp.hasMatch(value)) {
    return false;
  }
  return true;
}

Widget buttonLoading() {
  return SizedBox(
    width: 200,
    height: 200,
    child: const Center(
      child: CircularProgressIndicator.adaptive(
        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
      ),
    ),
  );
}

launchURL(String url, {bool? inApp}) async {
  Uri uri = Uri.parse("");

  if (url.startsWith("https://") ||
      url.startsWith("http://") ||
      url.startsWith("tel:") ||
      url.startsWith("sms:") ||
      url.startsWith("wa:") ||
      url.startsWith("tg:") ||
      url.startsWith("mailto:") ||
      url.startsWith("whatsapp")) {
    uri = Uri.parse(url);
  } else {
    uri = Uri.parse("https://$url");
  }
  if (await canLaunchUrl(uri)) {
    if (inApp == null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(uri,
          mode: LaunchMode.inAppWebView, webOnlyWindowName: "Digrowfa");
    }
  } else {}
}

bool isTimeBetween(String startTime, String endTime) {
  // Parse input time strings to DateTime objects
  DateTime start = DateFormat.jm().parse(startTime);
  DateTime end = DateFormat.jm().parse(endTime);
  // Get the current time as a DateTime object
  DateTime now = DateTime.now();
  // Set the date of start and end times to be the same as current date
  DateTime startDateTime =
      DateTime(now.year, now.month, now.day, start.hour, start.minute);
  DateTime endDateTime =
      DateTime(now.year, now.month, now.day, end.hour, end.minute);
  // Check if the current time is between start and end times
  if (now.isAfter(startDateTime) && now.isBefore(endDateTime)) {
    return true; // current time is between start and end times
  } else {
    return false; // current time is not between start and end times
  }
}

Future<types.User> getFirestoreUser(
    {AstrologerEntity? astrologer, UserEntity? userData}) {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  if (astrologer != null) {
    DocumentSnapshot<Map<String, dynamic>> snapshot;
    return firestore
        .collection("users")
        .doc(astrologer.phone)
        .get()
        .then((documentSnapshot) async {
      snapshot = documentSnapshot;

      if (!snapshot.exists) {
        await FirebaseChatCore.instance
            .createUserInFirestore(
          types.User(
            firstName: astrologer.name,
            id: astrologer.phone!,
            imageUrl: astrologer.image,
          ),
        )
            .then((value) async {
          await firestore
              .collection("users")
              .doc(astrologer.phone)
              .get()
              .then((documentSnapshot) {
            snapshot = documentSnapshot;
          });
        });
      }
      final data = snapshot.data()!;

      data['createdAt'] = data['createdAt']?.millisecondsSinceEpoch;
      data['id'] = documentSnapshot.id;
      data['lastSeen'] = data['lastSeen']?.millisecondsSinceEpoch;
      data['updatedAt'] = data['updatedAt']?.millisecondsSinceEpoch;
      return types.User.fromJson(data);
    });
  } else {
    DocumentSnapshot<Map<String, dynamic>> snapshot;
    return firestore
        .collection("users")
        .doc(userData!.userMobileNo)
        .get()
        .then((documentSnapshot) async {
      snapshot = documentSnapshot;

      if (!snapshot.exists) {
        await FirebaseChatCore.instance
            .createUserInFirestore(
          types.User(
            firstName: userData.userName,
            id: userData.userMobileNo!,
            imageUrl: userData.profileImage,
          ),
        )
            .then((value) async {
          await firestore
              .collection("users")
              .doc(userData.userMobileNo)
              .get()
              .then((documentSnapshot) {
            snapshot = documentSnapshot;
          });
        });
      }
      final data = snapshot.data()!;
      data['createdAt'] = data['createdAt']?.millisecondsSinceEpoch;
      data['id'] = documentSnapshot.id;
      data['lastSeen'] = data['lastSeen']?.millisecondsSinceEpoch;
      data['updatedAt'] = data['updatedAt']?.millisecondsSinceEpoch;
      return types.User.fromJson(data);
    });
  }
}

Future<String?> getUserToken(String userId) async {
  try {
    // Reference to the user's document in the 'users' collection
    DocumentSnapshot<Map<String, dynamic>> userSnapshot =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();

    // Check if the document exists
    if (userSnapshot.exists) {
      // Get the 'metadata' field map
      Map<String, dynamic>? metadata = userSnapshot.data()?['metadata'];

      // Check if 'metadata' field exists
      if (metadata != null) {
        // Get the '_token' field from 'metadata'
        String? token = metadata['device_token'];

        return token;
      } else {
        return null; // Metadata field doesn't exist
      }
    } else {
      return null; // User document doesn't exist
    }
  } catch (e) {
    return null;
  }
}

String transformMilliSeconds(int milliseconds) {
  int hundreds = (milliseconds / 10).truncate();
  int seconds = (hundreds / 100).truncate();
  int minutes = (seconds / 60).truncate();
  int hours = (minutes / 60).truncate();
  String hoursStr = (hours % 60).toString().padLeft(2, '0');
  String minutesStr = (minutes % 60).toString().padLeft(2, '0');
  String secondsStr = (seconds % 60).toString().padLeft(2, '0');
  return "$hoursStr:$minutesStr:$secondsStr";
}

String getFileSizeString({required int bytes, int decimals = 0}) {
  const suffixes = ["b", "kb", "mb", "gb", "tb"];
  if (bytes == 0) return '0${suffixes[0]}';
  var i = (log(bytes) / log(1024)).floor();
  return ((bytes / pow(1024, i)).toStringAsFixed(decimals)) + suffixes[i];
}
