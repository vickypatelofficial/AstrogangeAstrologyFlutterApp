import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/pandit_home.dart';
import 'package:sjdvs/screens/live_scream/astrologer/presentation/pages/astrologer_history_screen.dart';
import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/presentation/pages/astrologer_live_list_screen.dart';
import 'package:sjdvs/screens/live_scream/astrologer/presentation/pages/astrologer_live_form_screen.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sjdvs/chat2/config/services/dio_exceptions.dart';
import 'package:sjdvs/chat2/config/utils/assets.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart' as cons2;
import 'package:sjdvs/chat2/config/utils/deep_link_service.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';
import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_state.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_home.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_list.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/home_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/payment_screen.dart';
import 'package:sjdvs/chat2/features/notification/notification_handler.dart';

import 'package:sjdvs/chat2/features/notifications/admin_notification/notification_admin.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/api_provider.dart';

import 'package:sjdvs/screens/auth/puja_booking_form.dart';
import 'package:sjdvs/screens/component/home_component.dart';
import 'package:sjdvs/screens/my_navbar.dart';
import 'package:sjdvs/update_checkar.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/common_mehtods.dart';
import 'package:sjdvs/utils/common_navigation_links.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/utils/url_launcher_helper.dart';
import 'package:sjdvs/widgets/heading.dart';
import 'package:sjdvs/widgets/shadow_container.dart';
import 'package:sjdvs/widgets/shimmer_loading.dart';
import 'package:upgrader/upgrader.dart';

import '../utils/images.dart';
import 'jyotisham_astro/horoscope/horoscope_tab_screen.dart';
import 'jyotisham_astro/kundli/kundli_submit_screen.dart';
import 'jyotisham_astro/love_compatibility/love_compatibility_submit_screen.dart';
import 'jyotisham_astro/matching/matching_submit_screen.dart';
import 'jyotisham_astro/model/home_menu_model.dart';
import 'jyotisham_astro/numerology/numerology_submit_screen.dart';
import 'jyotisham_astro/panchang/panchang_detail_screen.dart';
import 'jyotisham_astro/widget/free_service_widget.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home";
  @override
  _HomeScreenState createState() => _HomeScreenState();
}
bool isNotificationInitialize = false;
class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final userBox = UserEntityDataSource();
  ValueNotifier<UserEntity?> user = ValueNotifier(null);
  bool firstBuild = true;

  final List<HomeMenuModel> freeServicesList = [];

  void _showOpenDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Consumer<ApiProvider>(
            builder: (context, provider, _) {
              String webUrl =
                  provider.popupLink == null ? "" : provider.popupLink;

              print("=webUrl=$webUrl==");
              return Container(
                child: Stack(
                  children: [
                    // Background image with loading indicator
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                        handlePopupNavigation(
                          context,
                          provider.popupType,
                          provider.popupLink,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.white, width: 2.0), // White border
                          borderRadius:
                              BorderRadius.circular(12.0), // Round corners
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                              12.0), // Round corners for the image
                          child: Image.network(
                            Constants.imageBaseUrl + provider.popupImage,
                            fit: BoxFit.fill,
                            loadingBuilder: (BuildContext context, Widget child,
                                ImageChunkEvent? loadingProgress) {
                              if (loadingProgress == null) {
                                return child;
                              } else {
                                return const SizedBox(); // You can replace this with a loading indicator if needed
                              }
                            },
                          ),
                        ),
                      ),
                    ),

                    // Close icon
                    Positioned(
                      top: 0,
                      right: 0,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: const Icon(
                          Icons.close,
                          color: Colors.black,
                          size: 29,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  void initState() {
    print('==========++++++++++++++++==============');
    print('first function opened here');
    print('what about your');
    WidgetsBinding.instance.addObserver(this);
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ApiProvider>(context, listen: false);
      provider.fetchBusinessSettingsData();
      if (firstBuild) {
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted && firstBuild) {
            // Check if widget is still active
            firstBuild = false;
            if (provider.showPopupImage != 0) {
              _showOpenDialog(context);
            }
          }
        });
      }
    });
     if(cons.Constants.box.read("userType").toString().toLowerCase() != 'pandit')
    
    NotificationHandler.notificationHn(context: context);
    initBox();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      Future.microtask(() {
        var apiProvider = Provider.of<ApiProvider?>(context, listen: false);
        if (apiProvider != null) {
          apiProvider.fetchHomeData();
        } else {
          // Handle the case where ApiProvider is null
        }
      });
    });
  }

  initBox() async {
    await userBox.init();
    user.value = userBox.getUserEntity();

    if (!mounted)
      return; // Check if widget is still in the tree before using context

    if (Constants.box.read("access_token") != null) {
      if (Constants.box.read("userType") != "Astrologer" &&
          Constants.box.read("userType") != "Seller") {
        BlocProvider.of<BalanceCubit>(context)
            .getCurrentBalance(user.value?.userId ?? "");
      }
      user.value = await user.value?.fetchMetaData();

      _changeOnlineStatus(isOnline: false);
    }
  }

  _changeOnlineStatus({required bool isOnline}) async {
    final userCollection = FirebaseFirestore.instance.collection("users");
    final uid = user.value?.userMobileNo;
    print("==uid====$uid===");
    String? token;
    try {
      token = await FirebaseMessaging.instance.getToken();
    } catch (e) {}
    UserEntity? newUser = user.value?.copyWithUpdatedMetadataField(
      "isOnline",
      isOnline,
    );
    UserEntity? newUser2 = newUser?.copyWithUpdatedMetadataField(
      "isTyping",
      false,
    );
    UserEntity? newUser3 = newUser2?.copyWithUpdatedMetadataField(
      "device_token",
      token,
    );
    userCollection.doc(uid).set(
        newUser != null ? newUser3!.toDocument() : user.value!.toDocument());
  }

  @override
  Widget build(BuildContext context) {
    getFreeServices();

    return Consumer<ApiProvider>(builder: (context, provider, _) {
      var data = provider.homeDataResponse.data;
      return CustomSafeArea(
          child: Scaffold(
        backgroundColor: Colors.white,
        drawer: NavBar(),
        appBar: AppBar(
          centerTitle: false,
          iconTheme: const IconThemeData(color: AppColors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle:
              AppTextStyle.headingStyle.copyWith(color: AppColors.white),
          title: Text(AppLocalizations.of(context).translate('home')),
          actions: [
            Constants.box.read("userType") == "Seller" ||
                    Constants.box.read("userType").toString().toLowerCase() ==
                        "pandit".toString()
                ? const SizedBox()
                : Container(
                    margin: EdgeInsets.symmetric(
                        horizontal: Dimensions.width8 * 2,
                        vertical: Dimensions.height2),
                    padding: EdgeInsets.symmetric(
                        horizontal: Dimensions.width3 * 4,
                        vertical: Dimensions.height5),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: SmoothBorderRadius(
                            cornerRadius: Dimensions.height5 * 4,
                            cornerSmoothing: 1)),
                    child: InkWell(
                      onTap: () {
                        if (Constants.box.read("access_token") == null) {
                          Navigator.pushNamed(
                            context,
                            LoginPage.routeName,
                          );
                        } else {
                          Constants.box.read("userType") == "Astrologer" ||
                                  Constants.box.read("userType") == "Seller"
                              ? null
                              : Navigator.pushNamed(
                                  context, PaymentScreen.routeName);
                        }
                      },
                      child: Constants.box.read("userType") == "Seller"
                          ? Row(
                              children: [
                                Container(
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: cons2.Constants.primaryColor),
                                    padding: const EdgeInsets.all(8),
                                    child: Text(
                                      cons2.Constants.rupee,
                                      style: CustomStyles.titleTextStyle
                                          .copyWith(color: Colors.white),
                                    )),
                                addHorizontalSpace(10),
                              ],
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: cons2.Constants.primaryColor),
                                    padding: const EdgeInsets.all(8),
                                    child: Text(
                                      cons2.Constants.rupee,
                                      style: CustomStyles.titleTextStyle
                                          .copyWith(color: Colors.white),
                                    )),
                                addHorizontalSpace(10),
                                Constants.box.read("userType") == "Astrologer"
                                    ? ValueListenableBuilder<Box<UserEntity>>(
                                        valueListenable:
                                            userBox.getBox().listenable(),
                                        builder: (context, u, child) {
                                          WidgetsBinding.instance
                                              .addPostFrameCallback(
                                                  (timeStamp) {
                                            if (u.isNotEmpty) {
                                              user.value = u.getAt(u.keyAt(0));
                                            }
                                          });
                                          return ValueListenableBuilder<
                                                  UserEntity?>(
                                              valueListenable: user,
                                              builder: (context, me, child) {
                                                return BlocListener<HomeCubit,
                                                    HomeState>(
                                                  listener:
                                                      (context, state) async {
                                                    if (state
                                                        is TransactionLoaded) {
                                                      UserEntity? newUSer =
                                                          me?.copyWith(
                                                              walletBalace: state
                                                                  .transactionEntity
                                                                  ?.balance);

                                                      await userBox
                                                          .addUserEntity(
                                                              newUSer ?? me!);
                                                    }
                                                  },
                                                  child: Text(
                                                    me != null &&
                                                            me.walletBalace !=
                                                                null
                                                        ? NumberFormat.compact()
                                                            .format((double.tryParse(me
                                                                        .walletBalace
                                                                        .toString()) ??
                                                                    0)
                                                                .toInt())
                                                        : "0",
                                                    style: CustomStyles
                                                        .smallTitleTextStyle,
                                                  ),
                                                );
                                              });
                                        })
                                    : BlocListener<BalanceCubit, BalanceState>(
                                        listener: (BuildContext context,
                                            state) async {
                                          if (state is BalanceLoaded) {
                                            UserEntity newUser = user.value!
                                                .copyWith(
                                                    walletBalace: state
                                                        .balance.walletBalace,
                                                    userName:
                                                        state.balance.userName,
                                                    profileImage: state
                                                        .balance.profileImage);
                                            await userBox
                                                .addUserEntity(newUser);
                                          }
                                        },
                                        child: ValueListenableBuilder<
                                                Box<UserEntity>>(
                                            valueListenable:
                                                userBox.getBox().listenable(),
                                            builder: (context, u, child) {
                                              WidgetsBinding.instance
                                                  .addPostFrameCallback(
                                                      (timeStamp) {
                                                if (u.isNotEmpty) {
                                                  user.value =
                                                      u.getAt(u.keyAt(0));
                                                }
                                              });
                                              return ValueListenableBuilder<
                                                      UserEntity?>(
                                                  valueListenable: user,
                                                  builder:
                                                      (context, me, child) {
                                                    return Text(
                                                      me != null &&
                                                              me.walletBalace !=
                                                                  null
                                                          ? NumberFormat
                                                                  .compact()
                                                              .format(double.tryParse(me
                                                                      .walletBalace
                                                                      ?.toString() ??
                                                                  ''))
                                                          : "0",
                                                      style: CustomStyles
                                                          .smallTitleTextStyle,
                                                    );
                                                  });
                                            }),
                                      )
                              ],
                            ),
                    ),
                  ),
            IconButton(
              onPressed: () {
                if (Constants.box.read("access_token") == null) {
                  Navigator.pushNamed(context, LoginPage.routeName);
                } else {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const NotificationScreenExa()));
                }
              },
              icon: const Icon(Icons.notifications),
            )
          ],
        ),
        body: UpgradeAlert(
          upgrader: Upgrader(
            durationUntilAlertAgain: const Duration(seconds: 2),
          ),
          dialogStyle: UpgradeDialogStyle.cupertino,
          barrierDismissible: false,
          onIgnore: () {
            return false;
          },
          onLater: () {
            return false;
          },
          onUpdate: () {
            return true;
          },
          showIgnore: false,
          showLater: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(left: 8, right: 8, bottom: 10),
            child: Column(
              children: [
                provider.isHomeLoading || data == null || data.sliders == null
                    ? ShimmerCarousel()
                    : ActualCarousel(
                        images: data.sliders!,
                      ),

                Constants.box.read("userType") == "Astrologer" ||
                        Constants.box.read("userType") == "Seller"
                    ? Row(
                        children: [
                          Constants.box.read("userType") == "Seller"
                              ? const SizedBox()
                              : Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.pushNamed(
                                        context,
                                        AstrologerHomePage.routeName,
                                      );
                                    },
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: Card(
                                        color: AppColors.appThemColorColor,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          child: GestureDetector(
                                            onTap: () {
                                              Navigator.pushNamed(context,
                                                  AstrologerHomePage.routeName);
                                            },
                                            child: Column(
                                              children: [
                                                Text(
                                                  AppLocalizations.of(context)
                                                      .translate(
                                                          'astrologer_panel'),
                                                  style: CustomStyles
                                                      .buttonTextStyle
                                                      .copyWith(
                                                          color: Colors.white),
                                                ),
                                                Text(
                                                  AppLocalizations.of(context)
                                                      .translate('click_here'),
                                                  style: CustomStyles
                                                      .bodyTextStyle
                                                      .copyWith(
                                                    color: Colors.yellow,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AstrologerList.routeName,
                                );
                              },
                              child: SizedBox(
                                width: double.infinity,
                                child: Card(
                                  color: AppColors.appThemColorColor,
                                  child: Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.pushNamed(
                                          context,
                                          AstrologerList.routeName,
                                        );
                                      },
                                      child: Constants.box.read("userType") ==
                                              "Seller"
                                          ? Column(
                                              children: [
                                                Text(
                                                  AppLocalizations.of(context)
                                                      .translate(
                                                          'talk_to_astrologers'),
                                                  style: CustomStyles
                                                      .headingTextStyle
                                                      .copyWith(
                                                          color: Colors.white),
                                                ),
                                                Text(
                                                  AppLocalizations.of(context)
                                                      .translate('click_here'),
                                                  style: CustomStyles
                                                      .bodyTextStyle
                                                      .copyWith(
                                                    color: Colors.yellow,
                                                  ),
                                                ),
                                              ],
                                            )
                                          : Column(
                                              children: [
                                                Text(
                                                  AppLocalizations.of(context)
                                                      .translate(
                                                          'All_Astrologers'),
                                                  style: CustomStyles
                                                      .buttonTextStyle
                                                      .copyWith(
                                                          color: Colors.white),
                                                ),
                                                Text(
                                                  AppLocalizations.of(context)
                                                      .translate('click_here'),
                                                  style: CustomStyles
                                                      .bodyTextStyle
                                                      .copyWith(
                                                    color: Colors.yellow,
                                                  ),
                                                ),
                                              ],
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    :
                    // pandit
                    Constants.box.read("userType") == "pandit"
                        ? Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                        context, PanditHomePage.routeName);
                                  },
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Card(
                                      color: AppColors.appThemColorColor,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        child: GestureDetector(
                                          onTap: () {
                                            Navigator.pushNamed(context,
                                                PanditHomePage.routeName);
                                          },
                                          child: Column(
                                            children: [
                                              Text(
                                                AppLocalizations.of(context)
                                                    .translate('pandit_panel'),
                                                style: CustomStyles
                                                    .buttonTextStyle
                                                    .copyWith(
                                                        color: Colors.white),
                                              ),
                                              Text(
                                                AppLocalizations.of(context)
                                                    .translate('click_here'),
                                                style: CustomStyles
                                                    .bodyTextStyle
                                                    .copyWith(
                                                  color: Colors.yellow,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      AstrologerList.routeName,
                                    );
                                  },
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Card(
                                      color: AppColors.appThemColorColor,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        child: GestureDetector(
                                          onTap: () {
                                            Navigator.pushNamed(
                                              context,
                                              AstrologerList.routeName,
                                            );
                                          },
                                          child: Constants.box
                                                      .read("userType") ==
                                                  "Seller"
                                              ? Column(
                                                  children: [
                                                    Text(
                                                      AppLocalizations.of(
                                                              context)
                                                          .translate(
                                                              'talk_to_astrologers'),
                                                      style: CustomStyles
                                                          .headingTextStyle
                                                          .copyWith(
                                                              color:
                                                                  Colors.white),
                                                    ),
                                                    Text(
                                                      AppLocalizations.of(
                                                              context)
                                                          .translate(
                                                              'click_here'),
                                                      style: CustomStyles
                                                          .bodyTextStyle
                                                          .copyWith(
                                                        color: Colors.yellow,
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              : Column(
                                                  children: [
                                                    Text(
                                                      AppLocalizations.of(
                                                              context)
                                                          .translate(
                                                              'All_Astrologers'),
                                                      style: CustomStyles
                                                          .buttonTextStyle
                                                          .copyWith(
                                                              color:
                                                                  Colors.white),
                                                    ),
                                                    Text(
                                                      AppLocalizations.of(
                                                              context)
                                                          .translate(
                                                              'click_here'),
                                                      style: CustomStyles
                                                          .bodyTextStyle
                                                          .copyWith(
                                                        color: Colors.yellow,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : GestureDetector(
                            onTap: () {
                              if (Constants.box.read("access_token") == null) {
                                Navigator.pushNamed(
                                    context, LoginPage.routeName);
                              } else {
                                Navigator.pushNamed(
                                  context,
                                  HomePage.routeName,
                                );
                              }
                            },
                            child: SizedBox(
                              width: double.infinity,
                              child: Card(
                                color: AppColors.appThemColorColor,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 5),
                                  child: GestureDetector(
                                    onTap: () {
                                      if (Constants.box.read("access_token") ==
                                          null) {
                                        Navigator.pushNamed(
                                            context, AstrologerList.routeName);
                                      } else {
                                        Navigator.pushNamed(
                                          context,
                                          HomePage.routeName,
                                        );
                                      }
                                    },
                                    child: Column(
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)
                                              .translate('talk_to_astrologers'),
                                          style: CustomStyles.headingTextStyle
                                              .copyWith(color: Colors.white),
                                        ),
                                        Text(
                                          AppLocalizations.of(context)
                                              .translate('click_here'),
                                          style: CustomStyles.bodyTextStyle
                                              .copyWith(
                                            color: Colors.yellow,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                //Free services section
                const Gap(12),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: SizedBox(
                    height: 118,
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: freeServicesList.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                            onTap: () async {
                              if (freeServicesList[index].title ==
                                  AppLocalizations.of(context)
                                      .translate('dashMatchMatching')) {
                                Get.to(MatchingSubmitScreen());
                              } else if (freeServicesList[index].title ==
                                  AppLocalizations.of(context)
                                      .translate('dashKundali')) {
                                Get.to(KundliSubmitScreen());
                              } else if (freeServicesList[index].title ==
                                  AppLocalizations.of(context)
                                      .translate('dashHoroscope')) {
                                Get.to(const HoroscopeTabScreen());
                              } else if (freeServicesList[index].title ==
                                  AppLocalizations.of(context)
                                      .translate('dashNumerology')) {
                                Get.to(NumerologySubmitScreen());
                              } else if (freeServicesList[index].title ==
                                  AppLocalizations.of(context)
                                      .translate('dashPanchang')) {
                                Get.to(PanchangDetailScreen());
                              } else if (freeServicesList[index].title ==
                                  AppLocalizations.of(context)
                                      .translate('dashShubhMuhrat')) {
                                Get.toNamed("/shubhmuhrat_details");
                              } else if (freeServicesList[index].title ==
                                  AppLocalizations.of(context)
                                      .translate('dashLoveCompatibility')) {
                                Get.to(LoveCompatibilitySubmitScreen());
                              }
                              // if (freeServicesList[index].title == AppStrings.dashMatchMatching) {
                              //   Navigator.push(context, MaterialPageRoute(builder: (context) => MatchingSubmitScreen()),);
                              // } else if (freeServicesList[index].title == AppStrings.dashKundali) {
                              //   Navigator.push(context, MaterialPageRoute(builder: (context) => KundliSubmitScreen()),);
                              // } else if (freeServicesList[index].title == AppStrings.dashHoroscope) {
                              //   Navigator.push(context, MaterialPageRoute(builder: (context) => const HoroscopeTabScreen()),);
                              // } else if (freeServicesList[index].title == AppStrings.dashNumerology) {
                              //   Navigator.push(context, MaterialPageRoute(builder: (context) => NumerologySubmitScreen()),);
                              // } else if (freeServicesList[index].title == AppStrings.dashPanchang) {
                              //   Navigator.push(context, MaterialPageRoute(builder: (context) => PanchangSubmitScreen()),);
                              // } else if (freeServicesList[index].title == AppStrings.dashShubhMuhrat) {
                              // //  Navigator.push(context, MaterialPageRoute(builder: (context) => PanchangSubmitScreen()),);
                              // } else if (freeServicesList[index].title == AppStrings.dashLoveCompatibility) {
                              //   Navigator.push(context, MaterialPageRoute(builder: (context) => LoveCompatibilitySubmitScreen()),);
                              // }
                            },
                            child: FreeServiceWidget(
                                item: freeServicesList[index]));
                      },
                    ),
                  ),
                ),

                provider.isHomeLoading || data == null || data.pages == null
                    ? ShimmerAstrology()
                    : ShadowContainer(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            children: [
                              HeadingText(
                                  text: AppLocalizations.of(context)
                                      .translate('astrology')),
                              SizedBox(
                                height: 180,
                                child: ActualAstrology(
                                  pages: data.pages,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                const SizedBox(height: 20),
                provider.isHomeLoading ||
                        data == null ||
                        data.pujaCategories == null
                    ? ShimmerPujaBooking()
                    : ShadowContainer(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            children: [
                              HeadingText(
                                  text: AppLocalizations.of(context)
                                      .translate('puja_booking')),
                              ActualPujaBooking(
                                pujaCategories: data.pujaCategories!,
                              ),
                            ],
                          ),
                        ),
                      ),
                const SizedBox(height: 20),
                provider.isHomeLoading ||
                        data == null ||
                        data.productCategories == null
                    ? ShimmerPujaSamagri()
                    : ShadowContainer(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            children: [
                              HeadingText(
                                  text: AppLocalizations.of(context)
                                      .translate('puja_samagri')),
                              ActualPujaSamagri(
                                productCategories: data.productCategories!,
                              ),
                            ],
                          ),
                        ),
                      ),
                const SizedBox(height: 20),
                ShadowContainer(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      children: [
                        HeadingText(
                            text: AppLocalizations.of(context)
                                .translate('gallery')),
                        ActualGallery(
                          provider: provider,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ShadowContainer(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      children: [
                        HeadingText(
                            text: AppLocalizations.of(context)
                                .translate('bakti_sangrah')),
                        ActualBaktiSangrah(),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                provider.isHomeLoading ||
                        data == null ||
                        data.pageCategories == null
                    ? ShimmerPujaBooking()
                    : ShadowContainer(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            children: [
                              HeadingText(
                                  text: AppLocalizations.of(context)
                                      .translate('varanasi_trip')),
                              ActualVanarsiTrip(
                                pageCategories: data.pageCategories!,
                              ),
                            ],
                          ),
                        ),
                      ),
                const SizedBox(height: 20),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  
                  (!(Constants.box.read("access_token") == null) &&
                            (Constants.box.read("userType") == "Astrologer" ||
                                Constants.box.read("userType") == "Seller"))
                        ? Column(children: [
                            ElevatedButton.icon(
                              onPressed: () {
                                final userId =
                                    Constants.box.read("user_id").toString();
                                final userName = Constants.box.read("name");
                                if (kDebugMode) {
                                  print('channel$userId');
                                }
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        AstrologerLiveFormScreen(
                                      astrologerImage:
                                          "${Constants.imageBaseUrl}${Constants.box.read("image")}",
                                      astrologerId: userId,
                                      astrologerName: userName,
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.live_tv,
                                  color: Colors.white),
                              label: const Text('Go Live Now',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.appThemColorColor,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                elevation: 5,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => LiveStreamHistoryScreen(
                                        astrologerId: Constants.box
                                            .read("user_id")
                                            .toString()),
                                  ),
                                );
                              },
                              child: const Text("History of Stream"),
                            )
                          ])
                        : !((Constants.box.read("access_token") == null ||
                                (cons.Constants.box
                                        .read("userType")
                                        .toString()
                                        .toLowerCase() ==
                                    'pandit')))
                            ? ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const AstrologerLiveListScreen(),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.group,
                                    color: AppColors.appThemColorColor),
                                label: const Text(
                                  'View Astrologer Live List',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.appThemColorColor,
                                      fontWeight: FontWeight.bold),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.white,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    side: const BorderSide(
                                        color: AppColors.appThemColorColor,
                                        width: 2),
                                  ),
                                  elevation: 2,
                                ),
                              )
                            : const SizedBox(),
                  ],
                ),
                if (!(Constants.box.read("access_token") == null))
                  const SizedBox(height: 20),

                // TextButton(
                //     onPressed: () {
                //       Navigator.push(
                //         context,
                //         MaterialPageRoute(
                //           builder: (context) => const UserWatchLiveScreen(
                //               channelName: 'astro_channel_1'),
                //         ),
                //       );
                //     },
                //     child: const Text('Watch Live')),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Container(
              height: 60,
              color: AppColors.appThemColorColor,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const PujaBookingForm()),
                    );
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(Assets.panditJi),
                      addHorizontalSpace(10),
                      Text(
                        AppLocalizations.of(context)
                            .translate('book_pandit_ji'),
                        style: CustomStyles.headingTextStyle
                            .copyWith(color: AppColors.white),
                      ),
                      addHorizontalSpace(10),
                    ],
                  ),
                ),
              )),
        ),
      ));
    });
  }

  void getFreeServices() {
    freeServicesList.clear();
    freeServicesList.add(HomeMenuModel(
        AppLocalizations.of(context).translate('dashKundali'),
        Images.dashKundali));
    freeServicesList.add(HomeMenuModel(
        AppLocalizations.of(context).translate('dashMatchMatching'),
        Images.dashMatchMaking));
    freeServicesList.add(HomeMenuModel(
        AppLocalizations.of(context).translate('dashHoroscope'),
        Images.dashHoroscope));
    freeServicesList.add(HomeMenuModel(
        AppLocalizations.of(context).translate('dashLoveCompatibility'),
        Images.dashLoveCompatibility));
    freeServicesList.add(HomeMenuModel(
        AppLocalizations.of(context).translate('dashPanchang'),
        Images.dashPanchang));
    freeServicesList.add(HomeMenuModel(
        AppLocalizations.of(context).translate('dashNumerology'),
        Images.dashNumerology));
    //  freeServicesList.add(HomeMenuModel(AppStrings.dashShubhMuhrat, Images.dashShubhMuhrat));
  }
}

class ShimmerCarousel extends StatefulWidget {
  @override
  State<ShimmerCarousel> createState() => _ShimmerCarouselState();
}

class _ShimmerCarouselState extends State<ShimmerCarousel> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _currentIndex = 0;
  final List<String> _images = [
    'assets/images/s1.jpg',
    'assets/images/s2.jpeg',
    'assets/images/s3.jpeg',
    'assets/images/s4.jpeg',
  ];

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!, // Change base color as needed
      highlightColor: Colors.grey[100]!, // Change highlight color as needed
      child: Container(
        padding: EdgeInsets.zero,
        margin: const EdgeInsets.symmetric(horizontal: 10),
        height: 200,
        width: double.infinity,
        child: CarouselSlider(
          carouselController: _controller,
          items: _images.map((url) {
            return Container(
              padding: EdgeInsets.zero,
              margin: EdgeInsets.zero,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color:
                    Colors.white, // Use a background color for shimmer effect
              ),
            );
          }).toList(),
          options: CarouselOptions(
            aspectRatio: 16 / 8,
            viewportFraction: 1,
            autoPlay: true,
            enlargeCenterPage: true,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}

class ShimmerAstrology extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 8.0,
        childAspectRatio: 9 / 2.5, // Set the aspect ratio to 3:2
      ),
      itemCount:
          6, // Set the number of cards to display including the "View All" button
      itemBuilder: (context, index) {
        return ShimmerEffect(
          width: 100,
          height: 100,
          borderRadius: BorderRadius.circular(10),
        );
      },
    );
  }
}

class ShimmerPujaBooking extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // Display 3 cards in each row
        crossAxisSpacing: 10,
        mainAxisSpacing: 8.0,
        childAspectRatio: 1.0, // Set the aspect ratio to 1:1
      ),
      itemCount:
          6, // Set the number of cards to display including the "View All" button
      itemBuilder: (context, index) {
        return ShimmerEffect(
          width: 100,
          height: 100,
          borderRadius: BorderRadius.circular(10),
        );
      },
    );
  }
}

class ShimmerPujaSamagri extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 8.0,
        childAspectRatio: 9 / 2.5, // Set the aspect ratio to 3:2
      ),
      itemCount:
          6, // Set the number of cards to display including the "View All" button
      itemBuilder: (context, index) {
        return ShimmerEffect(
          width: 100,
          height: 100,
          borderRadius: BorderRadius.circular(10),
        );
      },
    );
  }
}

class ShimmerGallery extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 8.0,
        childAspectRatio: 1.0,
      ),
      itemCount: 3,
      itemBuilder: (context, index) {
        return ShimmerEffect(
          width: 100,
          height: 100,
          borderRadius: BorderRadius.circular(10),
        );
      },
    );
  }
}

class ShimmerBaktiSangrah extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 8.0,
        childAspectRatio: 9 / 2.5, // Set the aspect ratio to 3:2
      ),
      itemCount:
          2, // Set the number of cards to display including the "View All" button
      itemBuilder: (context, index) {
        // Render shimmer effect for all indices
        return ShimmerEffect(
          width: 100,
          height: 100,
          borderRadius: BorderRadius.circular(10),
        );
      },
    );
  }
}
