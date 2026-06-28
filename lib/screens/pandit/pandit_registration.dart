import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/categories_qubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/language_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/skills_cubit.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/screens/payment/payment_service.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/widgets/shadow_container.dart';

class PanditRegistrationForm extends StatefulWidget {
  const PanditRegistrationForm({Key? key});

  @override
  State<PanditRegistrationForm> createState() => _PanditRegistrationFormState();
}

class _PanditRegistrationFormState extends State<PanditRegistrationForm> {
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _contactFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _cityFocusNode = FocusNode();
  final FocusNode _experienceFocusNode = FocusNode();
  final FocusNode _consultationFocusNode = FocusNode();
  final FocusNode _educationFocusNode = FocusNode();
  final FocusNode _descriptionFocusNode = FocusNode();
  final FocusNode _imageFocusNode = FocusNode();
  FocusNode _pincodeFocusNode = FocusNode();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  TextEditingController _pincodeController = TextEditingController();

  final TextEditingController _imageController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final RazorpayService _razorpayService = RazorpayService();

  List<String?> _selectedCategories = [];

  File? _imageFile;

  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
        });
      }
    } catch (e) {}
  }

  void _openImagePickerBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Container(
            child: Wrap(
              children: <Widget>[
                ListTile(
                  leading: Icon(Icons.photo_library),
                  title: Text(
                      AppLocalizations.of(context).translate('photo_library')),
                  onTap: () {
                    Navigator.of(context).pop();
                    _pickImage(ImageSource.gallery);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.camera_alt),
                  title: Text(AppLocalizations.of(context).translate('camera')),
                  onTap: () {
                    Navigator.of(context).pop();
                    _pickImage(ImageSource.camera);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    _razorpayService.initializeRazorpay(context);
    BlocProvider.of<SkillsCubit>(context).getSkills();
    BlocProvider.of<LanguageCubit>(context).getLanguages();
    BlocProvider.of<CategoriesCubit>(context).getCategories();
    super.initState();
  }

  @override
  void dispose() {
    _razorpayService.clear();
    _nameFocusNode.dispose();
    _contactFocusNode.dispose();
    _emailFocusNode.dispose();
    _cityFocusNode.dispose();
    _experienceFocusNode.dispose();
    _consultationFocusNode.dispose();
    _educationFocusNode.dispose();
    _descriptionFocusNode.dispose();
    _imageFocusNode.dispose();
    _nameController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    _cityController.dispose();
    _experienceController.dispose();
    _pincodeController.dispose();
    _pincodeFocusNode.dispose();

    _imageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm(UserProvider apiProvider) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    var ata = {
      'name': _nameController.text.trim(),
      'email': _emailController.text.trim(),
      'phone': _contactController.text.trim(),
      'city': _cityController.text.trim(),
      'experience': _experienceController.text.trim(),
      'categories': jsonEncode(_selectedCategories),
    };

    final uri = Uri.parse(Constants.baseUrl).replace(
      path: "/api/" + Constants.panditRegister,
      queryParameters: {
        'lang': Constants.box.read("selectedLanguage") == "hi" ? "56" : "33",
      },
    );

    print("====uri===$uri=");

    var request = http.MultipartRequest('POST', uri);

    request.fields.addAll({
      'name': _nameController.text.trim(),
      'email': _emailController.text.trim(),
      'phone': _contactController.text.trim(),
      'city': _cityController.text.trim(),
      'pincode': _pincodeController.text.trim(),
      'experience': _experienceController.text.trim(),
      'categories': jsonEncode(_selectedCategories),
    });

    // Add the image file
    if (_imageFile != null) {
      request.files
          .add(await http.MultipartFile.fromPath('image', _imageFile!.path));
    }

    try {
      // Trigger the send FIRST before showing dialog
      final futureResponse = request.send();

      // Show loading dialog
      final response = await showDialog<http.StreamedResponse>(
        context: context,
        builder: (context) => FutureProgressDialog(futureResponse),
      );

      FocusScope.of(context).unfocus();

      if (response != null) {
        // Convert StreamedResponse to Response
        final res = await http.Response.fromStream(response);

        print("Response status: ${res.statusCode}");
        print("Raw body: ${res.body}");

        var jsonData = jsonDecode(res.body);
        if (res.statusCode == 200 &&
            res.headers['content-type']?.contains('application/json') == true) {
          if (jsonData['success']) {
            Fluttertoast.showToast(
              msg: jsonData['message'],
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.SNACKBAR,
              timeInSecForIosWeb: 2,
              backgroundColor: Colors.green,
              textColor: Colors.white,
            );

            Future.delayed(Duration(milliseconds: 800), () {
              Navigator.pushNamedAndRemoveUntil(
                  context, HomeScreen.routeName, (route) => false);
            });
          } else {
            final error = jsonData['errors'] != null && jsonData['errors'] != ""
                ? jsonData['errors'][0]
                : "Something went wrong";

            print("====error==$error===");

            Fluttertoast.showToast(
              msg: error,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.SNACKBAR,
              timeInSecForIosWeb: 2,
              backgroundColor: AppColors.deepOrange,
              textColor: Colors.white,
            );
          }
        } else {
          final error = jsonData['errors'] != null && jsonData['errors'] != ""
              ? jsonData['errors'][0]
              : "Something went wrong";

          print("====error==$error===");

          Fluttertoast.showToast(
            msg: error,
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.SNACKBAR,
            timeInSecForIosWeb: 2,
            backgroundColor: AppColors.deepOrange,
            textColor: Colors.white,
          );
        }
      }
    } catch (e, stack) {
      print("Error: $e\n$stack");
      Fluttertoast.showToast(
        msg: "Something went wrong. Try again later.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.SNACKBAR,
        timeInSecForIosWeb: 2,
        backgroundColor: AppColors.deepOrange,
        textColor: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
            backgroundColor: Color.fromARGB(255, 250, 236, 193),
            appBar: AppBar(
              iconTheme: IconThemeData(color: Colors.white),
              backgroundColor: AppColors.appThemColorColor,
              titleTextStyle:
                  AppTextStyle.headingStyle.copyWith(color: Colors.white),
              title: Text(
                  AppLocalizations.of(context).translate('pandit_register')),
            ),
            body: Consumer<UserProvider>(builder: (context, provider, _) {
              return SingleChildScrollView(
                  padding: EdgeInsets.all(10),
                  child: Form(
                    key: _formKey,
                    child: ShadowContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Container(
                                  width: 150,
                                  height: 150,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Container(
                                        width: 150,
                                      ),
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(7.0),
                                        child: Container(
                                            width: 150,
                                            height: 150,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(150),
                                                border: Border.all(
                                                    color: AppColors
                                                        .appThemColorColor)),
                                            child: _imageFile != null
                                                ? Image.file(
                                                    _imageFile!,
                                                    width: 150,
                                                    height: 150,
                                                    fit: BoxFit.cover,
                                                  )
                                                : Icon(Icons.person)),
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        right: 90,
                                        child: FloatingActionButton(
                                          mini: true,
                                          backgroundColor: Colors.green,
                                          onPressed: () {
                                            _openImagePickerBottomSheet(
                                                context);
                                          },
                                          child: Icon(
                                            Icons.edit,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 25),
                                _buildTextField(
                                  context: context,
                                  controller: _nameController,
                                  focusNode: _nameFocusNode,
                                  label: 'name',
                                  validatorMessage: 'enter_name',
                                ),
                                SizedBox(height: 15),
                                _buildTextField2(
                                  context: context,
                                  controller: _emailController,
                                  focusNode: _emailFocusNode,
                                  label: 'email',
                                  keyboardType: TextInputType.emailAddress,
                                  validatorMessage: 'enter_valid_email',
                                  validator: _validateEmail,
                                ),
                                SizedBox(height: 15),
                                _buildTextField2(
                                  context: context,
                                  controller: _contactController,
                                  focusNode: _contactFocusNode,
                                  label: 'phone',
                                  keyboardType: TextInputType.phone,
                                  validatorMessage: 'enter_valid_phone',
                                  validator: _validatePhone,
                                ),
                                SizedBox(height: 15),
                                _buildTextField(
                                  context: context,
                                  controller: _cityController,
                                  focusNode: _cityFocusNode,
                                  label: 'city',
                                  validatorMessage: 'enter_city',
                                ),
                                SizedBox(height: 15),
                                _buildTextField(
                                  context: context,
                                  controller: _experienceController,
                                  focusNode: _experienceFocusNode,
                                  label: 'experience',
                                  validatorMessage: 'enter_experience',
                                ),
                                SizedBox(height: 15),
                                MultiSelectDialogField(
                                  items: [
                                    MultiSelectItem(
                                        AppLocalizations.of(context)
                                            .translate('katha_bachak'),
                                        AppLocalizations.of(context)
                                            .translate('katha_bachak')),
                                    MultiSelectItem(
                                      AppLocalizations.of(context)
                                          .translate('sharadh_martand'),
                                      AppLocalizations.of(context)
                                          .translate('sharadh_martand'),
                                    ),
                                    MultiSelectItem(
                                      AppLocalizations.of(context).translate(
                                          'karmkand_yagy_puja_martand'),
                                      AppLocalizations.of(context).translate(
                                          'karmkand_yagy_puja_martand'),
                                    ),
                                    MultiSelectItem(
                                      AppLocalizations.of(context)
                                          .translate('pujari'),
                                      AppLocalizations.of(context)
                                          .translate('pujari'),
                                    ),
                                  ],
                                  buttonText: Text(AppLocalizations.of(context)
                                      .translate('select_categories')),
                                  title: Text(AppLocalizations.of(context)
                                      .translate('select_categories')),
                                  selectedItemsTextStyle:
                                      TextStyle(color: Colors.black),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.grey,
                                      width: 1,
                                    ),
                                  ),
                                  onConfirm: (values) {
                                    setState(() {
                                      _selectedCategories =
                                          List<String>.from(values);
                                    });
                                  },
                                  initialValue: _selectedCategories,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 15),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: _buildTextField2(
                              context: context,
                              controller: _pincodeController,
                              focusNode: _pincodeFocusNode,
                              label: 'pincode',
                              keyboardType: TextInputType.number,
                              validatorMessage: 'enter_valid_pincode',
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Enter pincode";
                                }
                                if (value.length != 6) {
                                  return "Pincode must be 6 digits";
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(height: 40),
                          Container(
                              width: double.infinity,
                              margin: EdgeInsets.symmetric(horizontal: 20),
                              child: CustomButton(
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    _formKey.currentState!.save();
                                    FocusScope.of(context).unfocus();
                                    // Add your registration logic here
                                    _submitForm(provider);
                                  }
                                },
                                text:
                                    "${AppLocalizations.of(context).translate('register')}",
                              )),
                          SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ));
            })));
  }

  Widget _buildTextField({
    required BuildContext context,
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required String validatorMessage,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context).translate(label),
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return AppLocalizations.of(context).translate(validatorMessage);
        }
        return null;
      },
    );
  }

  Widget _buildTextField2({
    required BuildContext context,
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    TextInputType? keyboardType,
    required String validatorMessage,
    required String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context).translate(label),
        border: OutlineInputBorder(),
      ),
      validator: validator,
    );
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return '${AppLocalizations.of(context).translate('enter_valid_email')}';
    }
    String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    RegExp regex = RegExp(pattern);
    if (!regex.hasMatch(value)) {
      return '${AppLocalizations.of(context).translate('enter_valid_phone')}';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return '${AppLocalizations.of(context).translate('enter_valid_phone')}';
    }
    String pattern = r'^\+?[0-9]{10,15}$';
    RegExp regex = RegExp(pattern);
    if (!regex.hasMatch(value)) {
      return '${AppLocalizations.of(context).translate('enter_valid_phone')}';
    }
    return null;
  }
}
