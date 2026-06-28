import 'dart:io';

import 'package:sjdvs/chat2/config/utils/assets.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';

import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/config/widgets/profile_pic.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_cropper/image_cropper.dart';

class EditUserProfile extends StatefulWidget {
  static const String routeName = "edit_user_profile";
  const EditUserProfile({super.key});

  @override
  State<EditUserProfile> createState() => _EditUserProfileState();
}

class _EditUserProfileState extends State<EditUserProfile> {
  final userBox = UserEntityDataSource();
  final fullname = TextEditingController();
  File? dp;

  UserEntity? user;
  @override
  void initState() {
    super.initState();
    getBox();
  }

  getBox() async {
    await userBox.init();
    user = userBox.getUserEntity();
    user = await user?.fetchMetaData();
    fullname.text = user?.userName ?? "";
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Edit Profile"),
        actions: [
          BlocConsumer<HomeCubit, HomeState>(
            builder: (context, state) {
              return IconButton(
                  onPressed: () async {
                    if (fullname.text.trim().isNotEmpty) {
                      // BlocProvider.of<HomeCubit>(context).updateProfile(
                      //     userid: user?.userId ?? "",
                      //     name: fullname.text.trim(),
                      //     profilePic: dp);
                    }
                  },
                  icon: state is UpdateProfileLoading
                      ? buttonLoading()
                      : const Icon(Icons.check));
            },
            listener: (BuildContext context, state) async {
              if (state is UpdateProfileLoaded) {
                final newUser = user?.copyWith(
                    profileImage: state.updatedUser.profileImage,
                    userName: state.updatedUser.userName,
                    walletBalace: state.updatedUser.walletBalace);
                await userBox
                    .addUserEntity(newUser ?? user ?? const UserEntity());
                if (!mounted) {
                  return;
                }
                BlocProvider.of<AuthCubit>(context)
                    .updateUserFirebase(user: newUser ?? const UserEntity());
                Navigator.pop(context);
              }
            },
          )
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.height * 6),
        children: [
          addVerticalSpace(40),
          Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Constants.primaryColor,
                      strokeAlign: BorderSide.strokeAlignOutside)),
              child: dp == null
                  ? ProfilePic(
                      url: user?.profileImage != null
                          ? "https://astrogange.bvjs.co.in/${user?.profileImage?.replaceFirst('..', "")}"
                          : Assets.defaultDpFirebase,
                    )
                  : Image.file(
                      dp ?? File("path"),
                    )),
          addVerticalSpace(4),
          CupertinoButton(
              child: const Text("Change Profile Image"),
              onPressed: () async {
                final result = await FilePicker.platform.pickFiles(
                    allowMultiple: false,
                    allowCompression: true,
                    type: FileType.image);

                if (result != null) {
                  CroppedFile? croppedFile = await ImageCropper().cropImage(
                      sourcePath: result.files.first.path ?? "",
                      compressQuality: 50,
                      cropStyle: CropStyle.circle,
                      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
                      aspectRatioPresets: Platform.isAndroid
                          ? [
                              CropAspectRatioPreset.square,
                            ]
                          : [
                              CropAspectRatioPreset.square,
                            ],
                      uiSettings: [
                        AndroidUiSettings(
                            toolbarTitle: 'Crop Image',
                            toolbarColor: Constants.primaryColor,
                            backgroundColor: Constants.bg,
                            toolbarWidgetColor: Colors.white,
                            hideBottomControls: true,
                            initAspectRatio: CropAspectRatioPreset.square,
                            lockAspectRatio: true),
                        IOSUiSettings(
                            title: 'Crop Image',
                            rectHeight: 100,
                            rectWidth: 100,
                            aspectRatioPickerButtonHidden: true,
                            aspectRatioLockEnabled: true,
                            minimumAspectRatio: 1,
                            resetAspectRatioEnabled: false),
                      ]);
                  if (croppedFile != null) {
                    dp = File(croppedFile.path);
                  }
                  setState(() {});
                }
              }),
          addVerticalSpace(30),
          // CustomTextField(
          //   controller: fullname,
          //   title: "Your Name",
          //   hint: "Enter Full Name",
          // )
        ],
      ),
    ));
  }
}
