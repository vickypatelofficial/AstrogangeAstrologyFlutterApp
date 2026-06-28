import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';

import 'package:sjdvs/chat2/config/utils/text_styles.dart';

import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_state.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sjdvs/utils/constents.dart' as cons;

import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:sjdvs/chat2/features/home/presentation/widgets/customtextfield.dart';


class PaymentScreen extends StatefulWidget {
  static const String routeName = "payment_screen";
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final userBox = UserEntityDataSource();
  UserEntity? user;
  late Razorpay _razorpay;
  final amountController = TextEditingController(text: "0");

  List<Map<String, dynamic>> plans = [
    {
      "amount": 251,
      "popular": false,
      "heading": "",
    },
    {
      "amount": 501,
      "popular": false,
      "heading": "",
    },
    {
      "amount": 1100,
      "popular": true,
      "heading": "Most Used",
    },
    {
      "amount": 55,
      "popular": false,
      "heading": "",
    },
    {
      "amount": 111,
      "popular": false,
      "heading": "",
    },
    {
      "amount": 2100,
      "popular": true,
      "heading": "Most Used",
    },
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initBox();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  initBox() async {
    await userBox.init();
    user = userBox.getUserEntity();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Recharge"),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: Dimensions.width3 * 4, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${Constants.rupee} ${amountController.text.trim().isEmpty ? '0' : amountController.text.trim()}",
                style: CustomStyles.headingTextStyle,
              ),
              BlocConsumer<BalanceCubit, BalanceState>(
                  listener: (context, state) async {
                if (state is BalanceLoaded) {
                  UserEntity newUser =
                      user!.copyWith(walletBalace: state.balance.walletBalace);
                  await userBox.addUserEntity(newUser);
                  Fluttertoast.showToast(
                      msg:
                          "Recharge of ${amountController.text.trim()} is successfull");
                  if (!mounted) {
                    return;
                  }
                  Navigator.pop(context);
                }
                if (state is BalanceError) {
                  Fluttertoast.showToast(msg: "Something Went Wrong");
                }
              }, builder: (context, state) {
                return SizedBox(
                    width: Dimensions.screenWidth * 0.4,
                    child: GradientButton(
                        child: state is BalanceLoading
                            ? buttonLoading()
                            : const Text("Proceed to Pay"),
                        onPressed: () {
                          if (amountController.text.trim().isEmpty ||
                              int.parse(amountController.text.trim()) < 55) {
                            Fluttertoast.showToast(
                                msg:
                                    "Minimum ${Constants.rupee}55 is Required");
                          } else {
                            openCheckout();
                          }
                        }));
              })
            ],
          ),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
            child: ListView(
          padding: EdgeInsets.symmetric(horizontal: Dimensions.width3 * 4),
          children: [
            addVerticalSpace(20),
            Text(
              "Customer Care: 9936247429 | astrosanevns@gmail.com",
              style: CustomStyles.mediumBodyTextStyle,
            ),
            addVerticalSpace(5),
            Text(
              "Minimum 5 min chat/call balance required.",
              style: CustomStyles.regularBodyTextStyle
                  .copyWith(color: Colors.grey),
            ),
            addVerticalSpace(25),
            Text(
              "Add Money To Astro Wallet",
              style: CustomStyles.smallTitleTextStyle,
            ),
            addVerticalSpace(20),
            GridView.builder(
                shrinkWrap: true,
                itemCount: plans.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3),
                itemBuilder: (c, i) {
                  return InkWell(
                      onTap: () {
                        setState(() {
                          amountController.text = plans[i]["amount"].toString();
                        });
                      },
                      child: Card(
                        color: Colors.white,
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: Container(
                          decoration: const BoxDecoration(),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 0, vertical: 0),
                          child: Stack(
                            children: [
                              plans[i]["popular"] == true
                                  ? Container(
                                      width: Dimensions.screenWidth,
                                      height: Dimensions.height5 * 6,
                                      margin: const EdgeInsets.only(bottom: 5),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20, vertical: 5),
                                      decoration: BoxDecoration(
                                          color: Colors.yellow.shade800,
                                          borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(10),
                                              topRight: Radius.circular(10))),
                                      child: const Center(
                                        child: Text(
                                          'Most Used',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Center(
                                    child: Text(
                                      '₹ ${plans[i]["amount"]}',
                                      style: CustomStyles.titleTextStyle,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Text(
                                      plans[i]["heading"].toString(),
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ));
                }),
            addVerticalSpace(20),
            CustomTextField(
              hint: "Enter Amount",
              onChanged: (p0) {
                setState(() {});
              },
              keyboardType: TextInputType.number,
              prefix: const Icon(FontAwesomeIcons.indianRupeeSign),
              controller: amountController,
            )
          ],
        )),
      ),
    ));
  }

  void openCheckout() async {
    var options = {
      'key': cons.Constants.razorpaykey,
      'amount': int.parse(amountController.text.trim()) * 100,
      'name': 'Astro Sane',
      'description': 'Pay for Astrosane ',
      'prefill': {
        'contact': '${cons.Constants.box.read("phone")}',
        'email': 'astrosanevns@gmail.com'
      },
      'external': {
        'wallets': ['paytm']
      }
    };

    try {
      _razorpay.open(options);
    } catch (e) {}
  }

  Future<void> _handlePaymentSuccess(PaymentSuccessResponse response) async {
    Fluttertoast.showToast(
        msg: "SUCCESS: ${response.paymentId!}",
        toastLength: Toast.LENGTH_SHORT);
    BlocProvider.of<BalanceCubit>(context).recharge(
        id: user?.userId ?? "",
        amount: amountController.text.trim(),
        transactionId: response.paymentId!.toString());
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Fluttertoast.showToast(
        msg: "ERROR: ${response.code} - ${response.message!}",
        toastLength: Toast.LENGTH_SHORT);
  }

  void _handleExternalWallet(ExternalWalletResponse response) async {
    Fluttertoast.showToast(
        msg: "EXTERNAL_WALLET: ${response.walletName!}",
        toastLength: Toast.LENGTH_SHORT);

    // BlocProvider.of<HomeCubit>(context)
    //     .recharge(id: user?.userId ?? "", amount: amountController.text.trim());
  }
}
