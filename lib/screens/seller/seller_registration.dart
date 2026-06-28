import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/register_response.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/seller/seller_dashboard.dart';
import 'package:sjdvs/screens/seller/seller_login.dart';

import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class SellerSignupScreen extends StatefulWidget {
  static const String routeName = "seller_register";
  final bool isUpdate;

  SellerSignupScreen({required this.isUpdate});

  @override
  State<SellerSignupScreen> createState() => _SellerSignupScreenState();
}

class _SellerSignupScreenState extends State<SellerSignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _storeNameController = TextEditingController();
  final TextEditingController _storeAddressController = TextEditingController();
  final TextEditingController _gstController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  File? _imageFile;
  File? _storeBanner;

  String? _imageFile2 = "";
  String? _storeBanner2 = "";
  final ImagePicker _picker = ImagePicker();
  void writeAll(Map<String, dynamic> data) {
    data.forEach((key, value) {
      Constants.box.write(key, value);
    });
  }

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.isUpdate) {
      _loadExistingData();
    }
  }

  void _loadExistingData() {
    _nameController.text = Constants.box.read('name') ?? '';
    _contactController.text = Constants.box.read('phone') ?? '';
    _emailController.text = Constants.box.read('email') ?? '';
    _storeNameController.text = Constants.box.read('store_name') ?? '';
    _storeAddressController.text = Constants.box.read('store_address') ?? '';
    _gstController.text = Constants.box.read('gst_number') ?? '';

    _imageFile2 = Constants.box.read('store_logo') != null
        ? Constants.imageBaseUrl + Constants.box.read('store_logo')
        : null;
    _storeBanner2 = Constants.box.read('store_banner') != null
        ? Constants.imageBaseUrl + Constants.box.read('store_banner')
        : null;
  }

  Future<void> _submitForm(UserProvider apiProvider) async {
    if (!_formKey.currentState!.validate()) return;

    final payload = {
      'email': _emailController.text.trim(),
      'password': _passController.text.trim(),
      'name': _nameController.text.trim(),
      'phone': _contactController.text.trim(),
      'store_name': _storeNameController.text.trim(),
      'store_address': _storeAddressController.text.trim(),
      'gst_number': _gstController.text.trim(),
      'fcm_token': 'sdsas'
    };

    final payload2 = {
      'name': _nameController.text.trim(),
      'store_name': _storeNameController.text.trim(),
      'store_address': _storeAddressController.text.trim(),
      'gst_number': _gstController.text.trim(),
      'fcm_token': 'sdsas'
    };

    try {
      final apiResponse = await showDialog(
        context: context,
        builder: (context) => FutureProgressDialog(
          apiProvider.postTwoFiles(
              widget.isUpdate,
              Constants.baseUrl,
              widget.isUpdate
                  ? Constants.sellerUpdate
                  : Constants.sellerRegistration,
              widget.isUpdate ? payload2 : payload,
              _imageFile,
              "store_logo",
              _storeBanner,
              "store_banner"),
        ),
      );

      if (apiResponse != null) {
        final jsonData = jsonDecode(apiResponse);
        if (jsonData['success']) {
          final response = registerResponseFromJson(apiResponse);
          writeAll({
            "userType": "Seller",
            "access_token": response.data!.token,
            "email": response.data!.email,
            "user_id": response.data!.id,
            "phone": response.data!.phone,
            "name": response.data!.name,
            "store_name": response.data!.storeName,
            "store_address": response.data!.storeAddress,
            "gst_number": response.data!.gstNumber,
            "store_logo": response.data!.storeLogo,
            "store_banner": response.data!.storeBanner,
          });

          Navigator.pushNamedAndRemoveUntil(
              context, SellerDashboardScreen.routeName, (route) => false);

          Fluttertoast.showToast(
            msg: jsonData['message'],
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        } else {
          Fluttertoast.showToast(
            msg: jsonData['message'],
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Error submitting form: $e',
        backgroundColor: Colors.red,
        toastLength: Toast.LENGTH_LONG,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context);

    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: AppTextStyle.headingStyle.copyWith(color: Colors.white),
        title: Text(
            localization.translate(widget.isUpdate ? 'update' : 'register')),
      ),
      body: Consumer<UserProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 10),
                    buildImagePickerWidget(
                      isBanner: false,
                      isUpdate: widget.isUpdate,
                      title: "Store Logo",
                      imageFile: _imageFile,
                      onPickImage: () =>
                          _openImagePickerBottomSheet(context, false),
                    ),
                    buildImagePickerWidget(
                      isBanner: true,
                      isUpdate: widget.isUpdate,
                      title: "Store Banner",
                      imageFile: _storeBanner,
                      onPickImage: () =>
                          _openImagePickerBottomSheet(context, true),
                    ),
                    SizedBox(height: 10),
                    buildTextFormField(
                      controller: _nameController,
                      focusNode: FocusNode(),
                      labelText: localization.translate('name'),
                      validator: (value) => value == null || value.isEmpty
                          ? localization.translate('please_enter_name')
                          : null,
                    ),
                    buildTextFormField(
                      controller: _contactController,
                      focusNode: FocusNode(),
                      isReadOnly: widget.isUpdate ? true : false,
                      labelText: localization.translate('phone'),
                      keyboardType: TextInputType.phone,
                      validator: (value) => value == null || value.isEmpty
                          ? localization.translate('please_enter_contact')
                          : null,
                    ),
                    buildTextFormField(
                      controller: _storeAddressController,
                      focusNode: FocusNode(),
                      labelText: localization.translate('store_address'),
                      keyboardType: TextInputType.streetAddress,
                      validator: (value) => value == null || value.isEmpty
                          ? localization.translate('please_enter_address')
                          : null,
                    ),
                    buildTextFormField(
                      controller: _storeNameController,
                      focusNode: FocusNode(),
                      labelText: localization.translate('store_name'),
                      validator: (value) => value == null || value.isEmpty
                          ? localization.translate('please_enter_store_name')
                          : null,
                    ),
                    buildTextFormField(
                      controller: _gstController,
                      focusNode: FocusNode(),
                      labelText: localization.translate('gst_number'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localization
                              .translate('please_enter_gst_number');
                        }

                        // GST validation regex
                        final gstRegex = RegExp(
                            r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');

                        if (!gstRegex.hasMatch(value)) {
                          return localization
                              .translate('please_enter_valid_gst_number');
                        }
                        return null;
                      },
                    ),
                    buildTextFormField(
                      controller: _emailController,
                      focusNode: FocusNode(),
                      labelText: localization.translate('email'),
                      keyboardType: TextInputType.emailAddress,
                      isReadOnly: widget.isUpdate ? true : false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localization.translate('please_enter_email');
                        }

                        // Improved email validation regex
                        final emailRegex = RegExp(
                          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                        );

                        if (!emailRegex.hasMatch(value)) {
                          return localization.translate('invalid_email');
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    if (Constants.box.read("userType") != "Seller")
                      buildTextFormField(
                        controller: _passController,
                        focusNode: FocusNode(),
                        labelText: localization.translate('password'),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return localization
                                .translate('please_enter_password');
                          } else if (value.length < 6) {
                            return localization
                                .translate('password_min_length');
                          }
                          return null;
                        },
                      ),
                    SizedBox(height: 20),
                    CustomButton(
                      text: localization
                          .translate(widget.isUpdate ? 'update' : 'register'),
                      onPressed: () => _submitForm(provider),
                    ),
                    SizedBox(height: 20),
                    widget.isUpdate
                        ? SizedBox()
                        : TextButton(
                            onPressed: () => Navigator.pushReplacementNamed(
                                context, SellerLoginPage.routeName),
                            child: Text(
                              localization.translate('already_have_account'),
                              style: AppTextStyle.headingStyle
                                  .copyWith(color: AppColors.appThemColorColor),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ));
  }

  Widget buildTextFormField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String labelText,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    bool isReadOnly = false,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType,
        obscureText: obscureText,
        readOnly: isReadOnly,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: AppTextStyle.subtitleStyle,
          isDense: true,
          fillColor: Colors.white,
          filled: true,
          border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white, width: 0),
              borderRadius: BorderRadius.circular(8)),
        ),
        validator: validator,
      ),
    );
  }

  Widget buildImagePickerWidget({
    required String title,
    required File? imageFile,
    required bool isUpdate,
    required bool isBanner,
    required VoidCallback onPickImage,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyle.headingStyle,
        ),
        SizedBox(height: 10),
        InkWell(
          onTap: onPickImage,
          child: Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey, width: 1),
              image: imageFile != null
                  ? DecorationImage(
                      image: FileImage(imageFile),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: imageFile == null
                ? isUpdate &&
                        (isBanner ? _storeBanner2 != null : _imageFile2 != null)
                    ? CachedNetworkImage(
                        width: double.infinity,
                        height: double.infinity,
                        imageUrl: (isBanner ? _storeBanner2! : _imageFile2!),
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      )
                    : Center(
                        child: Text(
                          "Select Image",
                          style: AppTextStyle.subtitleStyle,
                        ),
                      )
                : null,
          ),
        ),
      ],
    );
  }

  Future<void> _openImagePickerBottomSheet(
      BuildContext context, bool isBanner) async {
    final imageSource = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(Icons.camera_alt),
            title: Text('Camera'),
            onTap: () => Navigator.pop(context, ImageSource.camera),
          ),
          ListTile(
            leading: Icon(Icons.photo_library),
            title: Text('Gallery'),
            onTap: () => Navigator.pop(context, ImageSource.gallery),
          ),
        ],
      ),
    );

    if (imageSource != null) {
      final pickedFile = await _picker.pickImage(source: imageSource);
      if (pickedFile != null) {
        setState(() {
          if (isBanner) {
            _storeBanner = File(pickedFile.path);
          } else {
            _imageFile = File(pickedFile.path);
          }
        });
      }
    }
  }
}
