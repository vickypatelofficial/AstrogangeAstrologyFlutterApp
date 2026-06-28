import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';

import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/config/widgets/pull_header.dart';
import 'package:sjdvs/chat2/di.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';
import 'package:sjdvs/chat2/features/chat/presentation/pages/chat_list_layout.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_credits.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_transaction.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:pull_to_refresh_notification/pull_to_refresh_notification.dart';
import 'package:sjdvs/chat2/features/notification/notification_handler.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/screens/home_screen.dart';

import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:sjdvs/widgets/custom_btn.dart';

class AstrologerHomePage extends StatefulWidget {
  static const String routeName = "astrologer_home_page";
  const AstrologerHomePage({super.key});

  @override
  State<AstrologerHomePage> createState() => _AstrologerHomePageState();
}

class _AstrologerHomePageState extends State<AstrologerHomePage>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final userBox = UserEntityDataSource();
  ValueNotifier<UserEntity?> user = ValueNotifier(null);
  ValueNotifier<bool> isOnline = ValueNotifier(true);
  ValueNotifier<bool> isChat = ValueNotifier(true);
  ValueNotifier<bool> isCall = ValueNotifier(true);
  ValueNotifier<bool> isVideoCall = ValueNotifier(true);
  TabController? tabController;
  @override
  void initState() {
    WidgetsBinding.instance.removeObserver(this);
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    initBox();
  }

  _refreshToken() async {
    final userCollection = FirebaseFirestore.instance.collection("users");
    final uid = user.value?.userMobileNo;
    String? token;
    try {
      token = await FirebaseMessaging.instance.getToken();
    } catch (e) {}
    UserEntity? newUser = user.value?.copyWithUpdatedMetadataField(
      "device_token",
      token,
    );
    userCollection
        .doc(uid)
        .set(newUser != null ? newUser.toDocument() : user.value!.toDocument());
    if (!mounted) {
      return;
    }
  }

  _changeOnlineStatus({
    required bool isOnline,
    required bool isCall,
    required bool isChat,
    required bool isVideoCall,
  }) async {
    final userCollection = FirebaseFirestore.instance.collection("users");
    final uid = user.value?.userMobileNo;

    String? token;
    try {
      token = await FirebaseMessaging.instance.getToken();
    } catch (e) {}
    final newUser = user.value?.copyWithUpdatedMetadataField(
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
    if (!mounted) {
      return;
    }
    BlocProvider.of<HomeCubit>(context).changeAstrologerStatus(
        astroId: user.value?.userId ?? "",
        isOnline: isOnline,
        isCall: isCall,
        isChat: isChat,
        isVideoCall: isVideoCall);
    // getOnlineStatus();
  }

  getOnlineStatus() async {
    BlocProvider.of<HomeCubit>(context)
        .getSingleAstrologer(user.value?.userId ?? "");
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
    user.dispose();
  }

  initBox() async {
    await userBox.init();
    user.value = userBox.getUserEntity();
    user.value = await user.value?.fetchMetaData();
    if (user.value != null) {
      if (!mounted) return;
      _refreshToken();
      getOnlineStatus();
      BlocProvider.of<HomeCubit>(context)
          .getTransactionList(user.value!.userId.toString());
    }
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      NotificationHandler.notificationHn(context: context);
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeState>(
      listener: (BuildContext context, state) {
        if (state is AstrologerLoaded) {
          isOnline.value = state.astrologer?.isOnline != null
              ? state.astrologer!.isOnline == 0 ||
                      state.astrologer!.isOnline == "0"
                  ? false
                  : true
              : true;
          isChat.value = state.astrologer?.isChat != null
              ? state.astrologer!.isChat == 0 || state.astrologer!.isChat == "0"
                  ? false
                  : true
              : true;
          isCall.value = state.astrologer?.isCall != null
              ? state.astrologer!.isCall == 0 || state.astrologer!.isCall == "0"
                  ? false
                  : true
              : true;
               isVideoCall.value = state.astrologer?.isVideoCall != null
              ? state.astrologer!.isVideoCall == 0 || state.astrologer!.isVideoCall == "0"
                  ? false
                  : true
              : true;
        }
      },
      child: CustomSafeArea(
        child: Scaffold(
        bottomNavigationBar: SafeArea(
          child: Container(
            height: 50,
            child: CustomButton(
                text: AppLocalizations.of(context).translate('home'),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                      (route) => false);
                }),
          ),
        ),
        drawer: drawerHome(context),
        appBar: appBar(),
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: Dimensions.width3 * 6),
          child: PullToRefreshNotification(
            color: Colors.blue,
            onRefresh: () =>
                Future<bool>.delayed(const Duration(seconds: 1), () {
              BlocProvider.of<HomeCubit>(context)
                  .getTransactionList(user.value!.userId.toString());
              _changeOnlineStatus(
                  isOnline: isOnline.value,
                  isCall: isCall.value,
                  isChat: isChat.value,
                  isVideoCall: isVideoCall.value);
              setState(() {});
              return true;
            }),
            maxDragOffset: 70,
            child: Column(
              children: [
                PullToRefreshContainer(
                  (PullToRefreshScrollNotificationInfo? info) {
                    return PullToRefreshHeader(
                      info,
                    );
                  },
                ),
                addVerticalSpace(10),
                Container(
                  height: 70,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Constants.accentColor),
                      boxShadow: const [
                        BoxShadow(
                            color: Constants.bg, blurRadius: 8, spreadRadius: 2)
                      ],
                      borderRadius: SmoothBorderRadius(
                          cornerRadius: Dimensions.height5 * 4,
                          cornerSmoothing: 1)),
                  child: TabBar(
                      controller: tabController,
                      padding: EdgeInsets.symmetric(
                          vertical: Dimensions.height5 * 2,
                          horizontal: Dimensions.width5 * 2),
                      indicator: BoxDecoration(
                          color: Constants.darkAccent,
                          borderRadius: SmoothBorderRadius(
                              cornerRadius: Dimensions.height5 * 3,
                              cornerSmoothing: 1)),
                      labelStyle: CustomStyles.mediumBodyTextStyle,
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.grey,
                      labelPadding: EdgeInsets.symmetric(
                          vertical: Dimensions.height5 * 2,
                          horizontal: Dimensions.width5),
                      tabs: const [
                        Text("Chats"),
                        Text("Credits"),
                        Text("Transactions")
                      ]),
                ),
                Expanded(
                    child: TabBarView(
                        physics: const NeverScrollableScrollPhysics(),
                        controller: tabController,
                        children: [
                      const ChatListLayout(
                        isUser: false,
                      ),
                      BlocProvider(
                          create: (context) => di.call<HomeCubit>(),
                          child: const AstrologerCreditsPage()),
                      BlocProvider(
                          create: (context) => di.call<HomeCubit>(),
                          child: const AstrologerTransactionsPage())
                    ]))
              ],
            ),
          ),
        ),
      ),
    ));
  }

  Drawer drawerHome(BuildContext context) {
    return Drawer(
      shape: SmoothRectangleBorder(
          borderRadius: SmoothBorderRadius.only(
              topRight: SmoothRadius(
                  cornerRadius: Dimensions.height5 * 8, cornerSmoothing: 1))),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            children: [
              addVerticalSpace(40),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Your Status:",
                  style: CustomStyles.titleTextStyle,
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    addVerticalSpace(20),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("Offline"),
                        addHorizontalSpace(10),
                        ValueListenableBuilder<bool>(
                            valueListenable: isOnline,
                            builder: (context, value, child) {
                              return CupertinoSwitch(
                                  value: value,
                                  onChanged: (val) {
                                    _changeOnlineStatus(
                                        isOnline: val,
                                        isCall: isCall.value,
                                        isChat: isChat.value,
                                        isVideoCall: isVideoCall.value);
                                    isOnline.value = val;
                                  });
                            }),
                        addHorizontalSpace(10),
                        const Text("Online"),
                      ],
                    ),
                    addVerticalSpace(20),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("Chat off"),
                        addHorizontalSpace(10),
                        ValueListenableBuilder<bool>(
                            valueListenable: isChat,
                            builder: (context, value, child) {
                              return CupertinoSwitch(
                                  value: value,
                                  onChanged: (val) {
                                    _changeOnlineStatus(
                                        isOnline: isOnline.value,
                                        isCall: isCall.value,
                                        isChat: val,
                                        isVideoCall: isVideoCall.value);
                                    isChat.value = val;
                                  });
                            }),
                        addHorizontalSpace(10),
                        const Text("Chat on"),
                      ],
                    ),
                    addVerticalSpace(20),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("Call off"),
                        addHorizontalSpace(10),
                        ValueListenableBuilder<bool>(
                            valueListenable: isCall,
                            builder: (context, value, child) {
                              return CupertinoSwitch(
                                  value: value,
                                  onChanged: (val) {
                                    _changeOnlineStatus(
                                        isOnline: isOnline.value,
                                        isCall: val,
                                        isChat: isChat.value,
                                        isVideoCall: isVideoCall.value
                                        );

                                    isCall.value = val;
                                  });
                            }),
                        addHorizontalSpace(10),
                        const Text("Call on"),
                      ],
                    ),
                    addVerticalSpace(20),

                      Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("Video Call off"),
                        addHorizontalSpace(10),
                        ValueListenableBuilder<bool>(
                            valueListenable: isVideoCall,
                            builder: (context, value, child) {
                              return CupertinoSwitch(
                                  value: value,
                                  onChanged: (val) {
                                    _changeOnlineStatus(
                                        isOnline: isOnline.value,
                                        isCall: isCall.value,
                                        isChat: isChat.value,
                                        isVideoCall: val
                                        );

                                    isVideoCall.value = val;
                                  });
                            }),
                        addHorizontalSpace(10),
                        const Text("Video Call on"),
                      ],
                    ),
                  ],
                ),
              ),
              CupertinoButton(
                  child: const Text("Logout"),
                  onPressed: () {
                    showCupertinoModalBottomSheet(
                        context: context,
                        builder: (_) => Material(
                              child: SafeArea(
                                child: ListView(
                                    physics: const ClampingScrollPhysics(),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: Dimensions.width3 * 6),
                                    shrinkWrap: true,
                                    children: [
                                      addVerticalSpace(20),
                                      Text(
                                        "Are Your Sure?",
                                        style: CustomStyles.headingTextStyle
                                            .copyWith(
                                                color: Constants.primaryColor),
                                      ),
                                      Text(
                                        "do you want to sign out of astro Sane?",
                                        style: CustomStyles.smallTitleTextStyle,
                                      ),
                                      addVerticalSpace(40),
                                      Row(
                                        children: [
                                          Expanded(
                                              child: BlocProvider<AuthCubit>(
                                            create: (BuildContext context) =>
                                                di.call(),
                                            child: BlocConsumer<AuthCubit,
                                                    AuthState>(
                                                listener: (context, state) {
                                              if (state is AuthInitial) {
                                                Navigator
                                                    .pushNamedAndRemoveUntil(
                                                        context,
                                                        HomeScreen.routeName,
                                                        (route) => false);
                                              }
                                            }, builder: (context, state) {
                                              return GradientButton(
                                                  child: state is AuthLoaded
                                                      ? buttonLoading()
                                                      : const Text("Yes"),
                                                  onPressed: () async {
                                                    cons.Constants.box.erase();
                                                    BlocProvider.of<AuthCubit>(
                                                            context)
                                                        .signOut();

                                                    await userBox.clearBox();
                                                    cons.Constants.box.erase();
                                                  });
                                            }),
                                          )),
                                          Expanded(
                                              child: CupertinoButton(
                                                  child: const Text("No"),
                                                  onPressed: () =>
                                                      Navigator.pop(_))),
                                        ],
                                      )
                                    ]),
                              ),
                            ));
                  })
            ],
          ),
        ),
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      title: ValueListenableBuilder<UserEntity?>(
          valueListenable: user,
          builder: (context, value, child) {
            return Text(
                value != null ? value.userName.toString() : "Astrologer");
          }),
      leadingWidth: Dimensions.screenWidth * 0.28,
      actions: [
        Container(
          margin: EdgeInsets.symmetric(
              horizontal: Dimensions.width8 * 2, vertical: Dimensions.height2),
          padding: EdgeInsets.symmetric(
              horizontal: Dimensions.width3 * 4, vertical: Dimensions.height5),
          decoration: BoxDecoration(
              color: Constants.darkAccent,
              borderRadius: SmoothBorderRadius(
                  cornerRadius: Dimensions.height5 * 4, cornerSmoothing: 1)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: Constants.primaryColor),
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    Constants.rupee,
                    style: CustomStyles.titleTextStyle
                        .copyWith(color: Colors.white),
                  )),
              addHorizontalSpace(10),
              ValueListenableBuilder<Box<UserEntity>>(
                  valueListenable: userBox.getBox().listenable(),
                  builder: (context, u, child) {
                    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                      if (u.isNotEmpty) {
                        user.value = u.getAt(u.keyAt(0));
                      }
                    });
                    return ValueListenableBuilder<UserEntity?>(
                        valueListenable: user,
                        builder: (context, me, child) {
                          return BlocListener<HomeCubit, HomeState>(
                            listener: (context, state) async {
                              if (state is TransactionLoaded) {
                                UserEntity? newUSer = me?.copyWith(
                                    walletBalace:
                                        state.transactionEntity?.balance);

                                await userBox.addUserEntity(newUSer ?? me!);
                              }
                            },
                            child: Text(
                              me != null && me.walletBalace != null
                                  ? NumberFormat.compact().format(
                                      (double.tryParse(
                                                  me.walletBalace.toString()) ??
                                              0)
                                          .toInt())
                                  : "0",
                              style: CustomStyles.smallTitleTextStyle,
                            ),
                          );
                        });
                  })
            ],
          ),
        ),
      ],
    );
  }
}
