import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:future_progress_dialog/future_progress_dialog.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/language_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/language_state.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import '../../chat2/config/utils/constants.dart' as cons;

class AddProductScreen extends StatefulWidget {
  final Map<String, dynamic>? productData;

  const AddProductScreen({Key? key, this.productData}) : super(key: key);

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final FocusNode _titleFocusNode = FocusNode();
  final FocusNode _priceFocusNode = FocusNode();
  final FocusNode _deletedPriceFocusNode = FocusNode();
  final FocusNode _descFocusNode = FocusNode();
  final FocusNode _metaTitleFocusNode = FocusNode();
  final FocusNode _metaDescFocusNode = FocusNode();
  final FocusNode _metaKeywordFocusNode = FocusNode();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _deletedPriceController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _metaTitleController = TextEditingController();
  final TextEditingController _metaDescController = TextEditingController();
  final TextEditingController _metaKeywordController = TextEditingController();

  String? _selectedLanguageId;
  String? _selectedCategoryId;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isEdit = false;

  List<File> _imageFiles = [];
  List<String> existingImageUrls = [];
  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: source);
      if (pickedFile != null) {
        File file = File(pickedFile.path);

        File? compressedFile =
            await compressImage(file); // Your custom function

        setState(() {
          _imageFiles.add(compressedFile!);
        });
      }
    } catch (e) {
      print("Error picking image: $e");
    }
  }

  Future<void> _pickMultipleImages() async {
    try {
      final List<XFile>? pickedFiles = await ImagePicker().pickMultiImage();
      if (pickedFiles != null && pickedFiles.isNotEmpty) {
        List<File> tempImages = [];
        for (var pickedFile in pickedFiles) {
          File file = File(pickedFile.path);
          File? compressed = await compressImage(file); // Optional compression
          tempImages.add(compressed ?? file);
        }

        setState(() {
          _imageFiles.addAll(tempImages); // ✅ Append instead of replace
        });
      }
    } catch (e) {
      print("Error picking multiple images: $e");
    }
  }

  Future<File?> compressImage(File file) async {
    final dir = await getTemporaryDirectory();

    // Generate a random filename based on timestamp and random int
    final random = Random().nextInt(10000);
    final fileName = "img_${DateTime.now().millisecondsSinceEpoch}_$random.jpg";
    final targetPath = path.join(dir.path, fileName);

    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 70,
    );

    return result != null ? File(result.path) : null;
  }

  void _openImagePickerBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text(
                    AppLocalizations.of(context).translate('photo_library')),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickMultipleImages(); // Changed
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: Text(AppLocalizations.of(context).translate('camera')),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage(ImageSource.camera); // Keep single for camera
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchProductCategoryData();

      BlocProvider.of<LanguageCubit>(context).getLanguages();

      if (widget.productData != null) {
        _isEdit = true;
        _titleController.text = widget.productData!['title'] ?? '';
        _priceController.text = widget.productData!['price'] ?? '';
        _deletedPriceController.text =
            widget.productData!['deleted_price'] ?? '';
        _descController.text = widget.productData!['description'] ?? '';
        _metaTitleController.text = widget.productData!['meta_title'] ?? '';
        _metaDescController.text = widget.productData!['meta_desc'] ?? '';
        _metaKeywordController.text = widget.productData!['meta_keyword'] ?? '';

        existingImageUrls = widget.productData!['images'] ?? '';
        _selectedLanguageId = widget.productData!['langId'].toString() ?? '';

        _selectedCategoryId =
            widget.productData!['categoryId'].toString() ?? '';
      }
      setState(() {});
      print("====existingImageUrls=${existingImageUrls.length}===");
    });
  }

  @override
  void dispose() {
    _titleFocusNode.dispose();
    _priceFocusNode.dispose();
    _deletedPriceFocusNode.dispose();
    _descFocusNode.dispose();
    _metaTitleFocusNode.dispose();
    _metaDescFocusNode.dispose();
    _metaKeywordFocusNode.dispose();
    _titleController.dispose();
    _priceController.dispose();
    _deletedPriceController.dispose();
    _descController.dispose();
    _metaTitleController.dispose();
    _metaDescController.dispose();
    _metaKeywordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    var apiProvider = Provider.of<UserProvider?>(context, listen: false);

    dynamic payloadObj = {
      'title': _titleController.text,
      'deleted_price': _deletedPriceController.text,
      'price': _priceController.text,
      'description': _descController.text,
      'meta_title': _metaTitleController.text,
      'meta_desc': _metaDescController.text,
      'meta_keyword': _metaKeywordController.text,
      'category_id': _selectedCategoryId,
      'lang_id': _selectedLanguageId
    };

    if (_isEdit) {
      payloadObj['id'] = widget.productData!['id'].toString();
    }

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${Constants.baseUrl}${Constants.sellerProductManage}'),
      );

      request.headers['Authorization'] =
          'Bearer ${Constants.box.read("access_token")}';

      // Add fields
      payloadObj.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      // Add multiple images with index keys: product_images[0], [1], etc.
      for (int i = 0; i < _imageFiles.length; i++) {
        final file = _imageFiles[i];
        request.files.add(
          await http.MultipartFile.fromPath('product_images[$i]', file.path),
        );
      }

      final response = await request.send();
      final result = await http.Response.fromStream(response);

      final jsonData = jsonDecode(result.body);
      if (jsonData['success']) {
        Fluttertoast.showToast(
          msg: _isEdit ? "Product Updated Successfully" : jsonData['message'],
          toastLength: Toast.LENGTH_LONG,
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );
        Navigator.pop(context, true);
      } else {
        Fluttertoast.showToast(
          msg: jsonData['message'],
          toastLength: Toast.LENGTH_LONG,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        toastLength: Toast.LENGTH_LONG,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String labelKey,
    required String hintKey,
    required TextInputType keyboardType,
    bool isRequired = false,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context).translate(labelKey),
        hintText: AppLocalizations.of(context).translate(hintKey),
        isDense: true,
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 0),
            borderRadius: BorderRadius.circular(8)),
      ),
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return AppLocalizations.of(context)
              .translate('please_enter_$labelKey');
        }
        return null;
      },
    );
  }

  Widget _buildTextFieldArea({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String labelKey,
    required String hintKey,
    required TextInputType keyboardType,
    bool isRequired = false,
  }) {
    return TextFormField(
      minLines: 3,
      maxLines: null,
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context).translate(labelKey),
        hintText: AppLocalizations.of(context).translate(hintKey),
        isDense: true,
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 0),
            borderRadius: BorderRadius.circular(8)),
      ),
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return AppLocalizations.of(context)
              .translate('please_enter_$labelKey');
        }
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: Text(
          _isEdit
              ? AppLocalizations.of(context).translate('edit_product')
              : AppLocalizations.of(context).translate('add_product'),
          style: AppTextStyle.headingStyle,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
           SizedBox(
  height: 150,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: 
      (_imageFiles.isNotEmpty ? _imageFiles.length : (_isEdit ? existingImageUrls.length : 0)) + 1,
    itemBuilder: (context, index) {
      // CASE 1: If new image(s) selected, show only _imageFiles
      if (_imageFiles.isNotEmpty && index < _imageFiles.length) {
        return Padding(
          padding: const EdgeInsets.all(4.0),
          child: Image.file(
            _imageFiles[index],
            width: 150,
            height: 150,
            fit: BoxFit.cover,
          ),
        );
      }

      // CASE 2: If no new image but in edit mode, show existing images
      if (_imageFiles.isEmpty && _isEdit && index < existingImageUrls.length) {
        return Padding(
          padding: const EdgeInsets.all(4.0),
          child: CachedNetworkImage(
            imageUrl: Constants.imageBaseUrl + existingImageUrls[index],
            width: 150,
            height: 150,
            fit: BoxFit.cover,
            placeholder: (context, url) => const Center(
              child: CircularProgressIndicator(),
            ),
            errorWidget: (context, url, error) =>
                const Icon(Icons.error),
          ),
        );
      }

      // CASE 3: Add (+) button at the end
      return GestureDetector(
        onTap: () {
          _openImagePickerBottomSheet(context);
        },
        child: Container(
          width: 150,
          height: 150,
          color: Colors.grey[300],
          child: const Icon(Icons.add, size: 40, color: Colors.black54),
        ),
      );
    },
  ),
),

                const SizedBox(height: 16.0),
                _buildTextField(
                  controller: _titleController,
                  focusNode: _titleFocusNode,
                  labelKey: 'title',
                  hintKey: 'enter_product_title',
                  keyboardType: TextInputType.text,
                  isRequired: true,
                ),
                const SizedBox(height: 16.0),
                _buildTextField(
                  controller: _priceController,
                  focusNode: _priceFocusNode,
                  labelKey: 'price',
                  hintKey: 'enter_product_price',
                  keyboardType: TextInputType.number,
                  isRequired: true,
                ),
                const SizedBox(height: 16.0),
                _buildTextField(
                  controller: _deletedPriceController,
                  focusNode: _deletedPriceFocusNode,
                  labelKey: 'deleted_price',
                  hintKey: 'enter_product_price',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16.0),
                _buildTextFieldArea(
                  controller: _descController,
                  focusNode: _descFocusNode,
                  labelKey: 'description',
                  hintKey: 'enter_product_description',
                  keyboardType: TextInputType.multiline,
                  isRequired: true,
                ),
                const SizedBox(height: 16.0),
                _buildTextField(
                  controller: _metaTitleController,
                  focusNode: _metaTitleFocusNode,
                  labelKey: 'meta_title',
                  hintKey: 'please_enter_meta_title',
                  keyboardType: TextInputType.text,
                ),
                const SizedBox(height: 16.0),
                _buildTextFieldArea(
                  controller: _metaDescController,
                  focusNode: _metaDescFocusNode,
                  labelKey: 'meta_desc',
                  hintKey: 'please_enter_meta_desc',
                  keyboardType: TextInputType.text,
                ),
                const SizedBox(height: 16.0),
                _buildTextField(
                  controller: _metaKeywordController,
                  focusNode: _metaKeywordFocusNode,
                  labelKey: 'meta_keyword',
                  hintKey: 'please_enter_meta_keywords',
                  keyboardType: TextInputType.text,
                ),
                const SizedBox(height: 16.0),
                // Language Dropdown
                BlocBuilder<LanguageCubit, LanguageState>(
                  builder: (context, state) {
                    if (state is LanguagesLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is LanguagesLoaded) {
                      return DropdownButtonFormField<String>(
                        value: _selectedLanguageId,
                        onChanged: (newValue) {
                          setState(() {
                            _selectedLanguageId = newValue;
                          });
                        },
                        items: state.languages.data!.map((language) {
                          return DropdownMenuItem(
                            value: language.id.toString(),
                            child: Text(language.languageName!),
                          );
                        }).toList(),
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)
                              .translate('select_languages'),
                          isDense: true,
                          fillColor: Colors.white,
                          filled: true,
                          border: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.white, width: 0),
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        validator: (value) => value == null
                            ? AppLocalizations.of(context)
                                .translate('please_enter_language')
                            : null,
                      );
                    } else {
                      return Text(
                        AppLocalizations.of(context)
                            .translate('error_loading_languages'),
                      );
                    }
                  },
                ),
                const SizedBox(height: 16.0),

                Consumer<ApiProvider>(
                  builder: (context, apiProvider, child) {
                    if (apiProvider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (apiProvider
                        .productCategoryResponse.data!.isNotEmpty) {
                      return DropdownButtonFormField<String>(
                        value: _selectedCategoryId,
                        onChanged: (newValue) {
                          setState(() {
                            _selectedCategoryId = newValue;
                          });
                        },
                        items: apiProvider.productCategoryResponse.data!
                            .map((category) {
                          return DropdownMenuItem(
                            value: category.id.toString(),
                            child: Text(category.title!),
                          );
                        }).toList(),
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)
                              .translate('select_categories'),
                          isDense: true,
                          fillColor: Colors.white,
                          filled: true,
                          border: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.white, width: 0),
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        validator: (value) => value == null
                            ? AppLocalizations.of(context)
                                .translate('please_enter_category')
                            : null,
                      );
                    } else {
                      return Text(
                        AppLocalizations.of(context)
                            .translate('error_loading_categories'),
                      );
                    }
                  },
                ),
                const SizedBox(height: 16.0),
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    text: _isEdit
                        ? AppLocalizations.of(context).translate('update')
                        : AppLocalizations.of(context).translate('submit'),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _submitForm();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
