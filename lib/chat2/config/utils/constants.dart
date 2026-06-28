import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class Constants {
  static const playStoreUrl =
      "https://play.google.com/store/apps/details?id=astrosane.com&li=1";
  static const primaryColor = Colors.deepOrange;
  static const secondaryColor = Colors.deepOrangeAccent;
  static final darkAccent = Color.fromARGB(255, 241, 225, 176);
  static final accentColor = Color.fromARGB(255, 250, 236, 193);
  // static const bg = Color(0xFFF5F5F6);
  static const bg=Color.fromARGB(255, 250, 236, 193);

  static const userDb = "user_db";
  static const String CALL_COLLECTION = "call";

  // dotnet apis
  // static var submitAdmissionaapiUrl =
  //     "https://admission.bvjs.co.in/app/submitadmission";
  // static var feepaymentapiUrl = "https://admission.bvjs.co.in/app/feepayment";
  static var mailcontactusapiUrl = "https://admission.bvjs.co.in/app/contactus";


  //**
  // Calling Api
  // */

  static var callingToken3 =
      'Bearer 207773|eMDXCyGHxMv9lkgvcpbpQ2bAqxZiKaQhBbhJJLy4';
  static var userName = "20240234";
  static var password = "20240234";
//   static var callingToken =
//       'Bearer 207773|eMDXCyGHxMv9lkgvcpbpQ2bAqxZiKaQhBbhJJLy4';
//   static var userName = "20220241";
//   static var password = "20220241";
// //**
// Api related
// */

  static const String rupee = "₹";
  // static const String appToken =
      // "AAAAkQd0VD8:APA91bH_XmBuCT8_0U__Dz0j8VWErBAks1yCPqfiiNMZh05a4cUJX2DhiMXRwpl3JXfa-fKNJBqypXK9HvKEjHv_3bgp5GEL_FpjDt8bvrbKiK86SLp3FSJqHl-p00ch5khtSfLVqQjo";
  static const String gretingMessaeg =
      "WELCOME TO Astro Sane, Please send me your Date of birth, Time of birth and Place of birth along with Your problems. thanks";
  static const String baseUrl = "https://www.astrosane.com/api/";
  static const String loginUrl = "otp_login";
  static const String sendOtpUrl = "send_otp.php";
  static const String verifyOtpUrl = "otp_login";

  static const String updateProfile = "user_update";
  static var loginAstrologerUrl = 'astrologer/otp_login';
  static var loginPanditUrl = 'pandit/otp_login';
  static var chatapi = 'chat_record';
  static var callRecordingApi = 'call_recordings.php';

  //**
  // Astrologer Data Related
  // */
  static const String getSkills = "astrologer/skills";
  static const String getAllAstrologersCategories = "astrologer/categories";
  static const String getAllAstrologerLanguages = "languages";
  static const String getAllAstrologersData = "astrologer";
  static const String getSingleAstrologersData = "astrologer";
  static const String searchAstrologer = "astrologer?search=";
  static const String astrologerStatus = "astrologer/change_status";

  //**
  // Wallet Related
  // */
  static var deductBallenceUrl = 'manage_chat_call';
  static var getCurrentBallence = 'user_data';
  static var updateBallenceUrl = 'wallet_recharge';
  static var getTansactionList = 'astrologer/transaction_list';
  static var getPanditBookingLead = 'pandit/pandit_booking_leads';
  static var getCreditList = 'astrologer/credit_amount_list';
  static var calltimecountUrl = 'call_time_count';
  static var appVersionUrl = 'get_version';

  static var getNotifciationsUrl = 'get_user_notification';
 
  static var getNotificationReadUrl = "user_notification_read";
  static var saveMissedCallUrl = 'missed_call.php';
}
class ConstantData {
  static const callerSound = "assets/sound/caller.mp3";
  static const callDisconnected = "assets/sound/call_disconnected.mp3";
  static const connectionLost = "assets/sound/connectionLost.mp3";
  static const userOffline = "assets/sound/userOffline.mp3";
}