import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:pinput/pinput.dart';
import 'package:sjdvs/chat2/auth/data/datasources/remote/auth_remote_data_source_impl.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

import 'package:sjdvs/utils/constents.dart';

import 'package:sjdvs/widgets/shadow_container.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  TextEditingController phoneController = TextEditingController();

  UserEntity? user;
  File? _imageFile;
  final userBox = UserEntityDataSource();

  bool _loading = false;
  getBox() async {
    await userBox.init();
    user = userBox.getUserEntity();
    user = await user?.fetchMetaData();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {});
    });
  }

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

  @override
  void initState() {
    super.initState();
    getBox();
    _nameController.text = Constants.box.read("name") ?? '';
    phoneController.text = Constants.box.read("phone") ?? '';
    print('====================');
    print(Constants.box.read("phone") ?? '');
    print(phoneController.text);
    addressController.text = Constants.box.read("address") ?? '';
    genderController.text = Constants.box.read("gender") ?? '';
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
                      AppLocalizations.of(context)!.translate('photo_library')),
                  onTap: () {
                    Navigator.of(context).pop();
                    _pickImage(ImageSource.gallery);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.camera_alt),
                  title:
                      Text(AppLocalizations.of(context)!.translate('camera')),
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
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: AppTextStyle.headingStyle.copyWith(color: Colors.white),
        title: Text(AppLocalizations.of(context).translate('profile') ?? ''),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(30),
              child: ShadowContainer(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 150,
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(7.0),
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: AppColors.appThemColorColor)),
                              child: _imageFile != null
                                  ? Image.file(
                                      _imageFile!,
                                      width: 100,
                                      height: 100,
                                      fit: BoxFit.cover,
                                    )
                                  : CachedNetworkImage(
                                      imageUrl:
                                          "${Constants.imageBaseUrl}${Constants.box.read("image")}",
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => Icon(
                                        Icons.person_outlined,
                                        size: 120,
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Icon(
                                        Icons.person_outlined,
                                        size: 120,
                                      ),
                                    ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: -2,
                            child: FloatingActionButton(
                              mini: true,
                              backgroundColor: Colors.green,
                              onPressed: () {
                                _openImagePickerBottomSheet(context);
                              },
                              child: Icon(
                                Icons.edit,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      _buildProfileInfo(
                          AppLocalizations.of(context).translate('email') ?? '',
                          '${Constants.box.read("email")}'),
                      _buildProfileInfo(
                          AppLocalizations.of(context).translate('contactNo') ??
                              '',
                          '${Constants.box.read("phone")}'),
                      _buildProfileInfo(
                          AppLocalizations.of(context).translate('name') ?? '',
                          '${Constants.box.read("name")}'),
                      // _buildProfileInfo(
                      //     AppLocalizations.of(context).translate('gender') ??
                      //         '',
                      //     '${Constants.box.read("gender")==null?"":Constants.box.read("gender")}'),
                      // _buildProfileInfo(
                      // AppLocalizations.of(context).translate('address') ??
                      //     '',
                      // '${Constants.box.read("address")}'),
                      SizedBox(
                        height: 10,
                      ),
                      BlocConsumer<HomeCubit, HomeState>(
                        builder: (context, state) {
                          return SizedBox(
                            width: double.infinity,
                            child: CupertinoButton(
                              color: AppColors.appThemColorColor,
                              child: _loading
                                  ? Container(
                                      height: 40, child: buttonLoading())
                                  : Text(
                                      AppLocalizations.of(context)
                                          .translate('edit_profile'),
                                    ),
                              onPressed: () async {
                                if (_nameController.text.isNotEmpty &&
                                    (phoneController.length == 10)) {
                                  // print(_nameController.text.trim());
                                  // print( addressController.text.trim() ??
                                  //                 "");
                                  // print(genderController.text);
                                  // print(_imageFile?.path);
                                  // return;
                                  // BlocProvider.of<HomeCubit>(context)
                                  //     .updateProfile(
                                  //         name: _nameController.text.trim(),
                                  //         gender: genderController
                                  //                 .text
                                  //                 .trim() ??
                                  //             "",
                                  //         address:
                                  //             addressController.text.trim() ??
                                  //                 "",
                                  //         profilePic: _imageFile);
                                  String userType = Constants.box
                                      .read("userType")
                                      .toString()
                                      .toLowerCase();
                                  setState(() {
                                    _loading = true;
                                  });
                                  bool isSuccess = await AuthRemoteDataSourceImpl
                                      .updateProfileApiNew(
                                          // phone: phoneController.text.trim(),
                                          name: _nameController.text.trim(),
                                          gender: genderController.text,
                                          address: addressController.text,
                                          profilePic: _imageFile,
                                          userType: userType,
                                          phone: phoneController.text.trim());
                                  if (isSuccess) {
                                    Fluttertoast.showToast(
                                        msg: 'Profile updated succesfully');
                                    Navigator.pop(context);
                                  }
                                  setState(() {
                                    _loading = false;
                                  });
                                }
                              },
                            ),
                          );
                        },
                        listener: (BuildContext context, state) async {
                          if (state is UpdateProfileLoaded) {
                            final newUser = user?.copyWith(
                                profileImage: state.updatedUser.profileImage,
                                userName: state.updatedUser.userName,
                                walletBalace: state.updatedUser.walletBalace);
                            await userBox.addUserEntity(
                                newUser ?? user ?? const UserEntity());
                            if (!mounted) {
                              return;
                            }
                            BlocProvider.of<AuthCubit>(context)
                                .updateUserFirebase(
                                    user: newUser ?? const UserEntity());
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(AppLocalizations.of(context)
                                    .translate('profile_update_message')),
                                backgroundColor: Colors.green,
                              ),
                            );
                            // Navigator.pop(context);
                          }
                        },
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }

  Widget _buildProfileInfo(String label, String value) {
    bool isEditable = label.toLowerCase() == 'name' ||
        label.toLowerCase() == 'gender' ||
        label.toLowerCase() == 'address' ||
        label.toLowerCase() == 'contact no.';

    print("===$label==");

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(width: 16),
          Expanded(
            child: isEditable
                ? TextFormField(
                    keyboardType: label.toLowerCase() == 'contact no.'
                        ? TextInputType.number
                        : null,
                    maxLength: label.toLowerCase() == 'contact no.' ? 10 : null,
                    controller: label.toLowerCase() == 'name'
                        ? _nameController
                        : label.toLowerCase() == 'gender'
                            ? genderController
                            : label.toLowerCase() == 'contact no.'
                                ? phoneController
                                : addressController,
                    decoration: InputDecoration(
                      counter: SizedBox(),
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      hintText: value,
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  )
                : Text(value),
          ),
        ],
      ),
    );
  }
}
