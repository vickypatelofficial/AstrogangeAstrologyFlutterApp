import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';
import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_home.dart';

import 'package:sjdvs/providers/language_provider.dart';
import 'package:sjdvs/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final box = Hive.box<UserEntity>(Constants.userDb);

  UserEntity? user;
  @override
  void initState() {
    super.initState();
    user = box.get(0);
  }

  void _navigateToMain() {
    Future.delayed(const Duration(seconds: 1), () {
      user != null && user!.userId != null
          ? user!.userType == "User"
              ? Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                  (route) => false)
              : Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AstrologerHomePage()),
                  (route) => false)
          : Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
              (route) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {
      return CustomSafeArea(
        child: Scaffold(
        backgroundColor: Color.fromARGB(255, 250, 236, 193),
        body: Center(
          child: Image.asset(
            'assets/images/logo.png',
            height: 220,
            width: 220,
          ),
        ),
      ));
    });
  }
}

class UpdateAppScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      appBar: AppBar(
        elevation: 0,
        titleTextStyle: TextStyle(color: Constants.accentColor),
        backgroundColor: Constants.secondaryColor,
        title: const Text("Update Available"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: Dimensions.width8 * 3),
              child: Text(
                "A Newer Version of the App is Available in Google Play Store. \nPlease Update to Enjoy Latest Features",
                style: CustomStyles.smallTitleTextStyle,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          addVerticalSpace(40),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: Dimensions.width8 * 3),
            child: GradientButton(
                child: const Text("Update Now"),
                onPressed: () {
                  launchURL(Constants.playStoreUrl);
                }),
          )
        ],
      ),
    ));
  }
}
