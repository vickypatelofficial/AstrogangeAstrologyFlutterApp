// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:provider/provider.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/address_modal.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/payment/order_place_payment.dart';
import 'package:sjdvs/screens/payment/order_screen2.dart';
import 'package:sjdvs/services/base_client.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/widgets/shadow_container.dart';
import 'package:http/http.dart' as http;

class AddressForm3 extends StatefulWidget {
  const AddressForm3({
    Key? key,
    required this.amonut,
    required this.productId,
    required this.quantity,
  }) : super(key: key);
  final String amonut;
  final String productId;
  final String quantity;

  @override
  State<AddressForm3> createState() => _EnquiryFormState();
}

class _EnquiryFormState extends State<AddressForm3> {
  FocusNode _nameFocusNode = FocusNode();
  FocusNode _addressFocusNode = FocusNode();
  FocusNode _contactFocusNode = FocusNode();
  FocusNode _emailFocusNode = FocusNode();

  TextEditingController _addressController = TextEditingController();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _contactController = TextEditingController();
  TextEditingController _emailController = TextEditingController();

  TextEditingController _pincodeController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isLoading = true;
  bool isCodLoading = false;
  BaseClient baseClient = BaseClient();
  AddressModal? cartModel;

  int paymentType = 0; // 0 = Razorpay, 1 = Cash on Delivery

  @override
  void initState() {
    super.initState();
    getaddress();
  }

  getaddress() async {
    var response =
        await baseClient.get(true, Constants.baseUrl, Constants.addressList);

    cartModel = addressModalFromJson(response);
    if (cartModel!.data!.isNotEmpty) {
      _addressController.text = "${cartModel!.data!.first.address}";
      _nameController.text = "${cartModel!.data!.first.name}";
      _pincodeController.text = "${cartModel!.data!.first.pincode}";
      _contactController.text = "${cartModel!.data!.first.phone}";
    }

    isLoading = false;
    setState(() {});
  }

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _contactFocusNode.dispose();
    _emailFocusNode.dispose();
    _addressFocusNode.dispose();
    _nameController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _pincodeController.dispose();

    super.dispose();
  }

  Future<void> _submitForm(UserProvider apiProvider) async {
    dynamic payloadObj = {
      'name': _nameController.text.trim(),
      'phone': _contactController.text.trim(),
      'pincode': _pincodeController.text.trim(),
      'address': _addressController.text.trim(),
    };

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(apiProvider.loginSignup(
            true,
            Constants.baseUrl,
            Constants.addAddress,
            payloadObj,
            null,
            "upload_photos[]")),
      );

      if (apiResponse != null) {
        var jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(jsonData['message']),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(jsonData['message']),
            backgroundColor: Colors.red,
          ));
        }
      }
    } catch (e) {}
  }

  Future<void> placeCodOrder() async {
    setState(() {
      isCodLoading = true;
    });
    try {
      var response = await http.post(
        Uri.parse(Constants.baseUrl + Constants.order),
        headers: {
          'Authorization': 'Bearer ${Constants.box.read("access_token")}',
        },
        body: {
          'transaction_id': '',
          'payment_method': 'cod',
          'payment_status': 'unpaid',
          'product_id': widget.productId,
          'quantity': widget.quantity,
        },
      );

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text("Order Placed Successfully "),
              backgroundColor: Colors.green),
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
          (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text("Order Failed"), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Something went wrong"), backgroundColor: Colors.red),
      );
    } finally {
      setState(() {
        isCodLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: AppTextStyle.headingStyle.copyWith(color: Colors.white),
        title: Text(AppLocalizations.of(context).translate("add_address")),
      ),
      body: Consumer<UserProvider>(
        builder: (context, provider, _) {
          return (isLoading)
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : SingleChildScrollView(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      _buildSubmitButton(provider),
                      const SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              spreadRadius: 2,
                              offset: Offset(0, 3),
                            )
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Select Payment Method",
                              style: AppTextStyle.headingStyle
                                  .copyWith(fontSize: 16),
                            ),
                            const SizedBox(height: 10),
                            RadioListTile(
                              contentPadding: EdgeInsets.zero,
                              visualDensity: const VisualDensity(
                                  horizontal: -4, vertical: -4),
                              title: Text("Pay with Razorpay (Online)",
                                  style: AppTextStyle.subtitleStyle),
                              value: 0,
                              groupValue: paymentType,
                              onChanged: (val) {
                                setState(() {
                                  paymentType = val as int;
                                });
                              },
                            ),
                            RadioListTile(
                              contentPadding: EdgeInsets.zero,
                              visualDensity: const VisualDensity(
                                  horizontal: -4, vertical: -4),
                              title: Text("Cash on Delivery",
                                  style: AppTextStyle.subtitleStyle),
                              value: 1,
                              groupValue: paymentType,
                              onChanged: (val) {
                                setState(() {
                                  paymentType = val as int;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ));
        },
      ),
      bottomNavigationBar: SafeArea(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Container(
                  color: Colors.white,
                  child: Center(
                    child: Text(
                      "${AppLocalizations.of(context).translate('rupee_sign')}"
                      "${widget.amonut}",
                      style: AppTextStyle.headingStyle,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: CustomButton(
                  btnColor: Colors.green,
                  isLoading: isCodLoading,
                  text: AppLocalizations.of(context).translate('place_order'),
                  onPressed: isCodLoading
                      ? () {}
                      : () {
                          if (paymentType == 1) {
                            // COD selected - Direct API hit
                            placeCodOrder();
                          } else {
                            // Online - open Razorpay screen
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => OrderPlacePayment2(
                                  Amount: widget.amonut,
                                  quantity: widget.quantity,
                                  productId: widget.productId,
                                ),
                              ),
                            );
                          }
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }

  Widget _buildSubmitButton(UserProvider provider) {
    return ShadowContainer(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _nameController,
                    focusNode: _nameFocusNode,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      isDense: true,
                      filled: true,
                      labelText: AppLocalizations.of(context).translate('name'),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      labelStyle: AppTextStyle.subtitleStyle,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.grey,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppLocalizations.of(context)
                            .translate('enter_name');
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _contactController,
                    focusNode: _contactFocusNode,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    decoration: InputDecoration(
                      counterText: "",
                      isDense: true,
                      fillColor: Colors.white,
                      filled: true,
                      labelText: AppLocalizations.of(context)
                          .translate('contact_number'),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      labelStyle: AppTextStyle.subtitleStyle,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.grey,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppLocalizations.of(context)
                            .translate('enter_contact');
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _pincodeController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      counterText: "",
                      isDense: true,
                      fillColor: Colors.white,
                      filled: true,
                      labelText:
                          AppLocalizations.of(context).translate('pincode'),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      labelStyle: AppTextStyle.subtitleStyle,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.grey,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppLocalizations.of(context)
                            .translate('enter_pincode');
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _addressController,
                    focusNode: _addressFocusNode,
                    keyboardType: TextInputType.text,
                    minLines: 3,
                    maxLines: null,
                    decoration: InputDecoration(
                      isDense: true,
                      fillColor: Colors.white,
                      filled: true,
                      labelText:
                          AppLocalizations.of(context).translate('address'),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      labelStyle: AppTextStyle.subtitleStyle,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 1,
                          color: AppColors.grey,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.appThemColorColor,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppLocalizations.of(context)
                            .translate('enter_address');
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 200,
              child: CustomButton(
                text: cartModel!.data!.isNotEmpty
                    ? "Update"
                    : AppLocalizations.of(context).translate('submit'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _submitForm(provider);
                  }
                },
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
