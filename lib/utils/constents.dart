import 'package:get_storage/get_storage.dart';

class Constants {
  static double calculateTimeInSeconds(double cost, double costPerMinute) {
    return (cost / costPerMinute) * 60;
  }

  static var box = GetStorage();
  static var lang =
      Constants.box.read("selectedLanguage") == null ? '33' : '56';

  static const userDb = "user_db";
  static String razorpaykey = "rzp_live_OHioy0zBfx0xRJ";
  static String playStoreUrl =
      "https://play.google.com/store/apps/details?id=astrosane.com";

  static String baseUrl = "https://www.astrosane.com/api/";
  static String imageBaseUrl = "https://www.astrosane.com/storage/app/";
  static String login = "login";
  static String phonelogin = "sendotp";
  static String panditRegister = "pandit/register";
  static var appVersionUrl = 'get_version';

  static String register = "register";
  static String addTocart = "cart";
  static String removeCart = "cart_remove";
  static String cartList = "cart_list";
  static String addAddress = "address";
  static String addressList = "address_list";
  static String orderList = "order_list";
  static String transaction = "transaction";

  static String order = "order";
  static String gallery = "gallery";
  static String chatRecord = "chat_record";
  static String bookPanditJi = "book_pandit";
  static String bookPooja = "puja_booking";
  static String changePassword = "password_update";
  static String forgotPassword = "forget_password";
  static String confirmPassword = "reset_password";
  static String walletRecharge = "wallet_recharge";
  static String home = "home";

  static String page = "page";
  static String pageCategories = "page_categories";
  static String pujaCategories = "puja_categories";
  static String gallaryCategories = "gallery_categories";
  static String festivalCalendar = "festival_calendar";
  static String pujas = "puja";
  static String contact = "contact";
  static String handMadeKundali = "hand_made_kundali";
  static String productCategories = "product_categories";
  static String products = "product";
  static String bhaktiSangrahCategories = "bhakti_sangrah_categories";
  static String bhaktiSangrah = "bhakti_sangrah";
  static String galleryCategories = "gallery_categories";
  static String astrologerLogin = "astrologer/login";
  static String panditLogin = "pandit/otp_login";
  static String astrologers = "astrologer";
  static String businessSettings = "business_setings";
  // seller

  static String sellerLogin = "seller/login";
  static String sellerRegistration = "seller/register";
  static String sellerUpdate = "seller/seller_update";
  static String sellerChangePassword = "seller/password_update";
  static String sellerForgetPassword = "seller/forget_password";
  static String sellerResetPassword = "seller/reset_password";
  static String sellerProducts = "seller/products";
  static String sellerDashboard = "seller/dashboard";
  static String sellerProductManage = "seller/product_manage";
  static String sellerProductDelete = "seller/product_delete";
  static String sellerProductStatusChange = "seller/change_product_status";
  static String sellerOrders = "seller/orders";
  static String userOrders = "order_list";
  static String sellerChangeOrderStatus = "seller/change_order_status";

  static const List<String> supportedLanguages = [
    'English',
    'Hindi',
  ];

  //Jyotisham Astro
  static const String jyotishamAstroUrl =
      'https://api.jyotishamastroapi.com/api';
  static String jyotishamAstroKey =
      '${Constants.box.read("kundliUrl")}'; //Place Your Jyotisham api key
  static const String placeAPiKey = 'AIzaSyDyeoxpIsbJGMpF7rUr3dqANG-o_ErSI-I'; //Place Your Google place api key

  static const int vedicSuccess = 200;
  static const int aggregatescore = 100;
  static const int ashtakootescore = 36;
  static const int dashakootscore = 10;

  //Horoscope
  static const String getHoroscopeDaily =
      '$jyotishamAstroUrl/prediction/daily?';
  static const String getHoroscopeWeekly =
      '$jyotishamAstroUrl/prediction/weekly?';
  static const String getHoroscopeMonthly =
      '$jyotishamAstroUrl/prediction/monthly?';

  //Kundli
  static const String getKundliChart = '$jyotishamAstroUrl/chart_image/';
  static const String getKundliBasicsDetails =
      '$jyotishamAstroUrl/extended_horoscope/extended_kundali?'; //fix spell
  static const String getKundliplanets =
      '$jyotishamAstroUrl/horoscope/planet-details?';
  static const String getKundliAscendant =
      '$jyotishamAstroUrl/horoscope/ascendant-report?';
  static const String getKundliMahadasha =
      '$jyotishamAstroUrl/dasha/current-mahadasha?';
  static const String getKundliSpecificDasha =
      '$jyotishamAstroUrl/dasha/specific-sub-dasha?';
  static const String getKundliMahaDashaFull =
      '$jyotishamAstroUrl/dasha/current-mahadasha-full?';
  static const String getKundliMangalDosh =
      '$jyotishamAstroUrl/dosha/mangal_dosh?';
  static const String getKundliKaalsarpDosh =
      '$jyotishamAstroUrl/dosha/kaalsarp-dosh?';
  static const String getKundliManglikDosh =
      '$jyotishamAstroUrl/dosha/manglik-dosh?';
  static const String getKundliPitraDosh =
      '$jyotishamAstroUrl/dosha/pitra-dosh?';

  //Matching
  static const String getMatchingAshtakoot =
      '$jyotishamAstroUrl/matching/ashtakoot-astro?';
  static const String getMatchingDashakoot =
      '$jyotishamAstroUrl/matching/dashakoot-astro?';
  static const String getMatchingAggregate =
      '$jyotishamAstroUrl/matching/aggregate-match?';
  static const String getMatchingNakshatra =
      '$jyotishamAstroUrl/matching/nakshatra-match?';

  //Love Compatibility
  static const String getWesternMatch =
      '$jyotishamAstroUrl/matching/western-match?';

  //Numerology
  static const String getNumerologyPrediction =
      '$jyotishamAstroUrl/prediction/numerology?';

  //Panchang
  static const String getPanchang = '$jyotishamAstroUrl/panchang/panchang?';

  //ShubhMuhrat
  static const String getShubhMuhratHora =
      '$jyotishamAstroUrl/panchang/hora-muhurta?';
  static const String getShubhMuhratChoghadiya =
      '$jyotishamAstroUrl/panchang/choghadiya-muhurta?';
}
