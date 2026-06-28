import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/widgets/custom_btn.dart';


class StartShopping extends StatefulWidget {
  const StartShopping({Key? key}) : super(key: key);

  @override
  _StartShoppingState createState() => _StartShoppingState();
}

class _StartShoppingState extends State<StartShopping> {
  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "Start Shopping",
          style: TextStyle(color: Colors.grey[700]),
        ),
      ),
      body: CustomSafeArea(
        child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Container(
              height: MediaQuery.of(context).size.height / 2 + 120,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  color: const Color(0xffeceff1),
                  borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/happy_icon.jpg',
                      height: 200,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Your cart is empty!",
                      style: AppTextStyle.bodyTextStyle.copyWith(
                          color: AppColors.grey, fontSize: 25),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        "Make your basket happy and add products to purchage theme",
                        textAlign: TextAlign.center,
                        style: AppTextStyle.bodyTextStyle.copyWith(
                            color: AppColors.grey, fontSize: 18),
                      ),
                    ),
                    const SizedBox(
                      height: 120,
                    ),
                    CustomButton(
                        text: "Start Shopping ",
                        onPressed: () {},
                        btnColor: AppColors.appThemColorColor),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    )));
  }
}
