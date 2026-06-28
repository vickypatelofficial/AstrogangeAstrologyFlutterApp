import 'package:fluttertoast/fluttertoast.dart';
import 'package:sjdvs/chat2/config/utils/assets.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/di.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/otp_page.dart';

import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:sjdvs/chat2/features/home/presentation/widgets/customtextfield.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:sjdvs/utils/constents.dart' as cons;

class LoginPage extends StatefulWidget {
  static const String routeName = "login_page";

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  void printHashKey() async {
    String? appSignature = await SmsAutoFill().getAppSignature;
    print("📱 App Signature Hash: $appSignature");
  }

  ValueNotifier<int> userType = ValueNotifier(0);
  ValueNotifier<String> cc = ValueNotifier("+91");
  final TextEditingController fullname = TextEditingController();
  final TextEditingController phone = TextEditingController();
  @override
  Widget build(BuildContext context) {
    printHashKey();
    return CustomSafeArea(
        child: Scaffold(
      // backgroundColor: Color.fromARGB(255, 250, 236, 193),
      backgroundColor: Constants.bg,
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ListView(
              physics: const ClampingScrollPhysics(),
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Image.asset(
                        height: 250,
                        width: 250,
                        Assets.logoPath,
                      ),
                    ),
                  ),
                ),
                addVerticalSpace(17),
                Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black12.withOpacity(0.02),
                            blurRadius: 10)
                      ],
                      color: Colors.white,
                      borderRadius: SmoothBorderRadius(
                          cornerRadius: 15, cornerSmoothing: 1)),
                  padding:
                      const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Text(
                          "Hello, Welcome to Astro Sane. \nPlease Login to Continue",
                          style: CustomStyles.titleTextStyle,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      addVerticalSpace(20),
                      ValueListenableBuilder<int>(
                          valueListenable: userType,
                          builder: (context, u, child) {
                            return u == 0
                                ? CustomTextField(
                                    hint: "Your Name",
                                    controller: fullname,
                                  )
                                : const SizedBox.shrink();
                          }),
                      addVerticalSpace(20),
                      Row(
                        children: [
                          addHorizontalSpace(10),
                          Expanded(
                              flex: 4,
                              child: CustomTextField(
                                maxLength: 10,
                                prefix: const Padding(
                                  padding: EdgeInsets.all(14.0),
                                  child: Text(
                                    "+91",
                                    style: TextStyle(color: Colors.black87),
                                  ),
                                ),
                                hint: "Phone Number",
                                controller: phone,
                                keyboardType: TextInputType.number,
                              )),
                        ],
                      ),
                      addVerticalSpace(20),
                      ValueListenableBuilder<int>(
                        valueListenable: userType,
                        builder: (context, u, child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildRadio("User", 0, u),
                              _buildRadio("Astrologer", 1, u),
                              _buildRadio("Panditji", 2, u),
                            ],
                          );
                        },
                      ),
                      addVerticalSpace(20),
                      BlocConsumer<AuthCubit, AuthState>(
                          listener: (context, state) {
                        if (state is AuthLogin) {
                          showCupertinoModalBottomSheet(
                              useRootNavigator: true,
                              isDismissible: false,
                              expand: false,
                              context: context,
                              builder: (_) => BlocProvider<AuthCubit>(
                                  create: (context) => di.call(),
                                  child: OtpPage(
                                    userEntity: UserEntity(
                                      userType: userType.value == 0
                                          ? "User"
                                          : userType.value == 1
                                              ? "Astrologer"
                                              : "Panditji",
                                      userMobileNo:
                                          "${cc.value}${phone.text.toString().trim()}",
                                    ),
                                  )));
                        }
                      }, builder: (contaxt, state) {
                        return GradientButton(
                            child: state is AuthLoaded
                                ? buttonLoading()
                                : state is AuthError
                                    ? const Text("Retry")
                                    : const Text("Get OTP"),
                            onPressed: () => login(context));
                      })
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }

  Widget _buildRadio(String title, int value, int groupValue) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<int>(
          value: value,
          groupValue: groupValue,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          onChanged: (val) => userType.value = val!,
        ),
        SizedBox(width: 4),
        Text(title, style: CustomStyles.regularBodyTextStyle),
      ],
    );
  }

  void login(BuildContext context) {
    String phoneNumber = phone.text.toString().trim();
    String fullPhoneNumber = "${cc.value}$phoneNumber";

    // Phone number validation (Assuming 10-digit number after country code)
    RegExp phoneRegex = RegExp(r'^[0-9]{10}$');

    if (phoneNumber.isEmpty) {
      showToast("Phone number is required");
      return;
    } else if (!phoneRegex.hasMatch(phoneNumber)) {
      showToast("Invalid phone number. Enter a valid 10-digit number.");
      return;
    }

    final user = UserEntity(
      userName: fullname.text.toString().trim(),
      userMobileNo: fullPhoneNumber,
    );

    if (userType.value == 0) {
      BlocProvider.of<AuthCubit>(context).loginUser(user);
    } else if (userType.value == 1) {
      BlocProvider.of<AuthCubit>(context).loginAstrologer(user);
    } else {
      BlocProvider.of<AuthCubit>(context).loginPanditJi(user);
    }
  }

  void showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }
}
