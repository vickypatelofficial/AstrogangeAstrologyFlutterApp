import 'package:fluttertoast/fluttertoast.dart';
import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';

import 'package:flutter/material.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/pandit_home.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_home.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/utils/constents.dart' as cons;


class OtpPage extends StatefulWidget {
  final UserEntity userEntity;
  const OtpPage({
    super.key,
    required this.userEntity,
  });

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  TextEditingController otp = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(right: 20, left: 20),
      child: BlocConsumer<AuthCubit, AuthState>(listener: (context, state) {
        if (state is Authenticated) {
          print('++++++++user type+++++++++++++');
          print(widget.userEntity.userType);
          if (widget.userEntity.userType?.toLowerCase() ==
              "User".toLowerCase()) {
            cons.Constants.box.write("userType", "User");
            print('enter in user');
            Navigator.pushNamedAndRemoveUntil(
                context, HomeScreen.routeName, (route) => false);
          } else if (widget.userEntity.userType?.toLowerCase() ==
              "Astrologer".toLowerCase()) {
                 cons.Constants.box.write("userType", "Astrologer");
            
            print('enter in astrologer');
            Navigator.pushNamedAndRemoveUntil(
                context, AstrologerHomePage.routeName, (route) => false);
          } else {
            print('enter in pandit');
              cons.Constants.box.write("userType", "pandit");
            Navigator.pushNamedAndRemoveUntil(
                context, PanditHomePage.routeName, (route) => false);
          }
        }
      }, builder: (context, state) {
        return Material(
          child: state is! AuthLoaded
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Please Enter The OTP You Recieved on Your Phone",
                      style: CustomStyles.fixAppBarTextStyle,
                    ),
                    addVerticalSpace(30),
                    Pinput(
                      length: 6,
                      controller: otp,
                    ),
                    addVerticalSpace(10),
                    GradientButton(
                        onPressed: () {
                          if (otp == "") {
                            Fluttertoast.showToast(
                              msg: "Please Enter OTP",
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.SNACKBAR,
                              timeInSecForIosWeb: 2,
                              backgroundColor: Colors.black,
                              textColor: Colors.white,
                            );
                          } else if (otp.length != 6) {
                            Fluttertoast.showToast(
                              msg: "Please Enter Valid OTP",
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.SNACKBAR,
                              timeInSecForIosWeb: 2,
                              backgroundColor: Colors.black,
                              textColor: Colors.white,
                            );
                          } else if (state is AuthInitial ||
                              state is AuthError) {
                            BlocProvider.of<AuthCubit>(context).verifyOtp(
                                otp.text.toString().trim(), widget.userEntity);
                          } else {
                            // Navigator.pop(context);
                          }
                        },
                        child: state is AuthInitial
                            ? const Text("Verify")
                            : state is AuthError
                                ? const Text("Retry")
                                : buttonLoading())
                  ],
                )
              : Center(
                  child: Text(
                  "Please Wait...",
                  style: CustomStyles.headingTextStyle,
                )).animate().fadeIn(duration: const Duration(seconds: 1)),
        );
      }),
    );
  }
}
