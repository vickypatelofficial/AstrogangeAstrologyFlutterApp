import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sjdvs/chat2/config/services/firebase_chat_core.dart';
import 'package:sjdvs/chat2/config/utils/agora_config.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';

import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';

import 'package:sjdvs/chat2/features/chat/presentation/pages/chat_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_state.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/payment_screen.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:sjdvs/chat2/features/home/presentation/widgets/astrologer_profile_widget.dart';
import 'package:sjdvs/chat2/features/videocall/pages/video_call_screen.dart';
import 'package:sjdvs/chat2/features/voicecall/presentation/cubit/voicecall_cubit.dart';
import 'package:sjdvs/utils/common_mehtods.dart';

import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';


import 'package:sjdvs/chat2/config/utils/agora_config.dart' as config;

class AstrologerDetailPage extends StatefulWidget {
  static const String routeName = "astrologer_detail";
  final String id;
  const AstrologerDetailPage({super.key, required this.id});

  @override
  State<AstrologerDetailPage> createState() => _AstrologerDetailPageState();
}

class _AstrologerDetailPageState extends State<AstrologerDetailPage> {
  final userBox = UserEntityDataSource();
  UserEntity? user;
  bool isCalling = false, isChatting = false, isVideoCalling = false;

  @override
  void initState() {
    super.initState();
    initBox();
    BlocProvider.of<HomeCubit>(context).getSingleAstrologer(widget.id);
  }

  sentnoification(String token, Map payload) async {
    String myUuid = generateUUID();
    String? accessToken = await CommonMethods.getAccessToken();
    var headers = {
      'Authorization': 'Bearer $accessToken',
      'Content-Type': 'application/json'
    };

    var data = {
      "message": {
        'token': token,
        'data': <String, dynamic>{
          "type": "call",
          "uuid": "$myUuid",
          'payload': payload,
          'channelId': 'astrosane',
          'channelName': 'astrosane',
          'sound': 'notification_chat',
        },
        'notification': <String, dynamic>{
          'title': "",
          'body': {},
        },
        "android": {
          "priority": "high",
          "notification": {
            "sound": "notification_chat", // Sound for Android
            "channel_id":
                "astrosane", // Custom channel id for Android notifications
          }
        },
        "apns": {
          "payload": {
            "aps": {
              "sound": "notification_chat", // Sound for iOS
            }
          }
        }
      }
    };

    var request = http.Request(
        'POST',
        Uri.parse(
            'https://fcm.googleapis.com/v1/projects/sjdvs-279be/messages:send'));
    request.body = json.encode(data);
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
    } else {}
  }

  initBox() async {
    await userBox.init();
    user = userBox.getUserEntity();
  }

  void startVideoCall(double wallet, double price, int fixedMinutes,
      AstrologerEntity astro) async {
    var querySnapshot = await FirebaseFirestore.instance
        .collection("users")
        .doc("${astro.phone}")
        .get();

    var token = querySnapshot.exists
        ? querySnapshot.data()!["metadata"]['device_token']
        : "";

    var channelName = generateRandomChannelName();
    var get_AgoraToken = config.getAgoratoken(channelName);

    Future.delayed(Duration(seconds: 2)).then((value) {
      String myUuid = generateUUID();

      var data = {
        "uuid": myUuid,
        "type": "call",
        'caller_id': '${user!.userId}',
        'caller_name': '${user!.userName}',
        'caller_number': '${user!.userMobileNo}',
        'receiver_id': '${astro.id}',
        'receiver_name': '${astro.name}',
        'receiver_number': '${astro.phone}',
        'agora_token': '$get_AgoraToken',
        'channelName': '$channelName',
      };

      sentnoification(token, data);

      int maxDuration =
          fixedMinutes > 0 ? fixedMinutes : ((wallet / price) * 60).toInt();

      Get.to(JoinChannelAudio(
        agoraToken: "$get_AgoraToken",
        channelName: '$channelName',
        isReceiverScreen: false,
        maxDuration: maxDuration,
        astrologer: astro,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    //icon image size

    //constant spaces
    double width3 = screenWidth / 142.66;
    double width5 = screenWidth / 85.6;
    double height5 = screenHeight / 185.2;

    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Astrologer Details",
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(builder: (context, state) {
          if (state is AstrologerLoaded) {
            final bool astrologerAvailable =
                (state.astrologer?.isOnline != null &&
                    state.astrologer?.isOnline == 1);
            return ListView(
              physics: const ClampingScrollPhysics(),
              children: [
                addVerticalSpace(20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width3 * 6),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        vertical: height5 * 3, horizontal: width5 * 2),
                    decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                              color: Constants.primaryColor.withOpacity(0.2),
                              blurRadius: 10)
                        ],
                        border: Border.all(
                            color: Constants.primaryColor, width: 0.5),
                        color: Constants.accentColor,
                        borderRadius: SmoothBorderRadius(
                            cornerRadius: height5 * 3, cornerSmoothing: 1)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Stack(
                          children: [
                            SizedBox(
                              height: height5 * 22,
                              child: AspectRatio(
                                aspectRatio: 1,
                                child: Container(
                                  margin: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                      borderRadius: SmoothBorderRadius(
                                          cornerRadius: height5 * 4,
                                          cornerSmoothing: 1)),
                                  clipBehavior: Clip.hardEdge,
                                  child: CachedNetworkImage(
                                    imageUrl: cons.Constants.imageBaseUrl +
                                            state.astrologer!.image
                                                .toString() ??
                                        "",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            if (astrologerAvailable)
                              Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Material(
                                    elevation: 0,
                                    color: Constants.accentColor,
                                    borderRadius: SmoothBorderRadius(
                                        cornerRadius: height5 * 4),
                                    child: Icon(
                                      Icons.circle,
                                      color: Colors.blue[500],
                                    ),
                                  ))
                          ],
                        ),
                        addHorizontalSpace(10),
                        SizedBox(
                          width: width5 * 48,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state.astrologer!.name ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: CustomStyles.titleTextStyle,
                              ),
                              addVerticalSpace(height5),
                              Text(
                                "Experience :  ${state.astrologer!.experience} Years+",
                                overflow: TextOverflow.ellipsis,
                                style: CustomStyles.smallTitleTextStyle,
                              ),
                              addVerticalSpace(2),
                              Text(
                                "Ratings :  ${state.astrologer!.rating}",
                                overflow: TextOverflow.ellipsis,
                                style: CustomStyles.smallTitleTextStyle,
                              ),
                              addVerticalSpace(2),
                              Text(
                                "Consultations:  ${state.astrologer!.consultation}",
                                overflow: TextOverflow.ellipsis,
                                style: CustomStyles.smallTitleTextStyle,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                cons.Constants.box.read("access_token") == null ||
                        cons.Constants.box.read("access_token") == "" ||
                        cons.Constants.box.read("userType") == "Astrologer" ||
                        cons.Constants.box.read("userType") == "Seller"
                    ? SizedBox()
                    : addVerticalSpace(20),
                cons.Constants.box.read("access_token") == null ||
                        cons.Constants.box.read("access_token") == "" ||
                        cons.Constants.box.read("userType") == "Astrologer" ||
                        cons.Constants.box.read("userType") == "Seller"
                    ? SizedBox()
                    : Padding(
                        padding: EdgeInsets.symmetric(horizontal: width3 * 6),
                        child: BlocListener<BalanceCubit, BalanceState>(
                          listener: (BuildContext context, state) async {
                            if (state is BalanceLoaded) {
                              UserEntity newUser = user!.copyWith(
                                  walletBalace: state.balance.walletBalace,
                                  userName: state.balance.userName,
                                  profileImage: state.balance.profileImage);
                              await userBox.addUserEntity(newUser);
                            }
                          },
                          child: ValueListenableBuilder<Box<UserEntity>>(
                              valueListenable: userBox.getBox().listenable(),
                              builder: (context, u, child) {
                                WidgetsBinding.instance
                                    .addPostFrameCallback((timeStamp) async {
                                  if (u.isNotEmpty) {
                                    user = u.getAt(u.keyAt(0));
                                  }

                                  if (isVideoCalling) {
                                    final wallet = double.tryParse(
                                            user?.walletBalace ?? "0") ??
                                        0.0;
                                    final videoCallPrice = double.tryParse(
                                            state.astrologer!.videoCallPrice ??
                                                "0") ??
                                        0.0;
                                    final videoCallTimer = cons.Constants.box
                                        .read("videoCallTimer");
                                    final firstVideoCall = cons.Constants.box
                                            .read("first_video_call") ??
                                        0;

                                    final int videoCallTimerValue =
                                        videoCallTimer is int
                                            ? videoCallTimer
                                            : 0;

                                    if (videoCallTimerValue == 0) {
                                      // ✅ Always deduct money
                                      if (wallet >= videoCallPrice * 5) {
                                        startVideoCall(wallet, videoCallPrice,
                                            0, state.astrologer!);
                                      } else {
                                        Fluttertoast.showToast(
                                          msg:
                                              "Minimum 5 minutes Balance is required!",
                                          toastLength: Toast.LENGTH_LONG,
                                        );
                                        Navigator.pushNamed(
                                            context, PaymentScreen.routeName);
                                      }
                                    } else {
                                      if (firstVideoCall == 0) {
                                        // ✅ First video call is free within videoCallTimer duration
                                        startVideoCall(
                                            wallet,
                                            videoCallPrice,
                                            videoCallTimerValue,
                                            state.astrologer!);
                                      } else {
                                        // ✅ After first video call, money will be deducted
                                        if (wallet >= videoCallPrice * 5) {
                                          startVideoCall(wallet, videoCallPrice,
                                              0, state.astrologer!);
                                        } else {
                                          Fluttertoast.showToast(
                                            msg:
                                                "Minimum 5 minutes Balance is required!",
                                            toastLength: Toast.LENGTH_LONG,
                                          );
                                          Navigator.pushNamed(
                                              context, PaymentScreen.routeName);
                                        }
                                      }
                                    }

                                    isVideoCalling = false;
                                  }

                                  if (isCalling) {
                                    final wallet = double.tryParse(
                                            user?.walletBalace ?? "0") ??
                                        0.0;
                                    final callPrice = double.tryParse(
                                            state.astrologer!.callPrice ??
                                                "0") ??
                                        0.0;
                                    final callTimer =
                                        cons.Constants.box.read("callTimer");
                                    final firstCall =
                                        cons.Constants.box.read("firstCall") ??
                                            0;

                                    final int callTimerValue =
                                        callTimer is int ? callTimer : 0;

                                    if (callTimerValue == 0) {
                                      // ✅ Always deduct balance if no free timer
                                      if (wallet >= callPrice * 5) {
                                        final maxTime = callPrice == 0
                                            ? 10
                                            : (wallet / callPrice).floor();
                                        context.read<VoiceCallerCubit>().dial(
                                              from: user!,
                                              to: state.astrologer!,
                                              context: context,
                                              maxTime: maxTime,
                                            );
                                      } else {
                                        Fluttertoast.showToast(
                                          msg:
                                              "Minimum 5 minutes Balance is required!",
                                          toastLength: Toast.LENGTH_LONG,
                                        );
                                        Navigator.pushNamed(
                                            context, PaymentScreen.routeName);
                                      }
                                    } else {
                                      if (firstCall == 0) {
                                        // ✅ First call is free for callTimer minutes
                                        context.read<VoiceCallerCubit>().dial(
                                              from: user!,
                                              to: state.astrologer!,
                                              context: context,
                                              maxTime: callTimerValue,
                                            );
                                      } else {
                                        // ✅ After first free call, balance required
                                        if (wallet >= callPrice * 5) {
                                          final maxTime = callPrice == 0
                                              ? 10
                                              : (wallet / callPrice).floor();
                                          context.read<VoiceCallerCubit>().dial(
                                                from: user!,
                                                to: state.astrologer!,
                                                context: context,
                                                maxTime: maxTime,
                                              );
                                        } else {
                                          Fluttertoast.showToast(
                                            msg:
                                                "Minimum 5 minutes Balance is required!",
                                            toastLength: Toast.LENGTH_LONG,
                                          );
                                          Navigator.pushNamed(
                                              context, PaymentScreen.routeName);
                                        }
                                      }
                                    }

                                    isCalling = false;
                                  }

                                  if (isChatting) {
                                    final wallet = double.tryParse(
                                            user?.walletBalace ?? "0") ??
                                        0.0;
                                    final chatPrice = double.tryParse(
                                            state.astrologer!.chatPrice ??
                                                "0") ??
                                        0.0;
                                    final chatTimer =
                                        cons.Constants.box.read("chatTimer");
                                    final firstChat =
                                        cons.Constants.box.read("firstChat") ??
                                            0;

                                    // Convert null to 0 for easier handling
                                    final int chatTimerValue =
                                        chatTimer is int ? chatTimer : 0;

                                    if (chatTimerValue == 0) {
                                      // ✅ Always deduct money
                                      if (wallet >= chatPrice * 5) {
                                        final maxDuration =
                                            ((wallet / chatPrice) * 60).toInt();
                                        final otherUser =
                                            await getFirestoreUser(
                                                astrologer: state.astrologer!);
                                        final room = await FirebaseChatCore
                                            .instance
                                            .createRoom(otherUser,
                                                userEntity: user);

                                        Navigator.pushNamed(
                                          context,
                                          ChatPage.routeName,
                                          arguments: {
                                            "room": room,
                                            "astrologer": state.astrologer!,
                                            "maxDuration": maxDuration,
                                          },
                                        ).then((value) {
                                          BlocProvider.of<BalanceCubit>(context)
                                              .getCurrentBalance(
                                                  user?.userId ?? "");
                                        });
                                      } else {
                                        Fluttertoast.showToast(
                                            msg:
                                                "Minimum 5 minutes Balance is required!",
                                            toastLength: Toast.LENGTH_LONG);
                                        Navigator.pushNamed(
                                            context, PaymentScreen.routeName);
                                      }
                                    } else {
                                      if (firstChat == 0) {
                                        // ✅ First chat is free within chatTimer duration
                                        final otherUser =
                                            await getFirestoreUser(
                                                astrologer: state.astrologer!);
                                        final room = await FirebaseChatCore
                                            .instance
                                            .createRoom(otherUser,
                                                userEntity: user);

                                        Navigator.pushNamed(
                                          context,
                                          ChatPage.routeName,
                                          arguments: {
                                            "room": room,
                                            "astrologer": state.astrologer!,
                                            "maxDuration":
                                                chatTimerValue, // chatTimer in minutes
                                          },
                                        ).then((value) {
                                          BlocProvider.of<BalanceCubit>(context)
                                              .getCurrentBalance(
                                                  user?.userId ?? "");
                                        });
                                      } else {
                                        // ✅ After first chat, money will be deducted
                                        if (wallet >= chatPrice * 5) {
                                          final maxDuration =
                                              ((wallet / chatPrice) * 60)
                                                  .toInt();
                                          final otherUser =
                                              await getFirestoreUser(
                                                  astrologer:
                                                      state.astrologer!);
                                          final room = await FirebaseChatCore
                                              .instance
                                              .createRoom(otherUser,
                                                  userEntity: user);

                                          Navigator.pushNamed(
                                            context,
                                            ChatPage.routeName,
                                            arguments: {
                                              "room": room,
                                              "astrologer": state.astrologer!,
                                              "maxDuration": maxDuration,
                                            },
                                          ).then((value) {
                                            BlocProvider.of<BalanceCubit>(
                                                    context)
                                                .getCurrentBalance(
                                                    user?.userId ?? "");
                                          });
                                        } else {
                                          Fluttertoast.showToast(
                                              msg:
                                                  "Minimum 5 minutes Balance is required!",
                                              toastLength: Toast.LENGTH_LONG);
                                          Navigator.pushNamed(
                                              context, PaymentScreen.routeName);
                                        }
                                      }
                                    }

                                    isChatting = false;
                                  }
                                });
                                return Row(
                                  children: [
                                    if (state.astrologer?.isCall != null &&
                                        state.astrologer?.isCall == 1)
                                      Expanded(
                                          child: InkWell(
                                        onTap: () async {
                                          if (astrologerAvailable) {
                                            isCalling = true;
                                            await BlocProvider.of<BalanceCubit>(
                                                    context)
                                                .getCurrentBalance(
                                                    user?.userId ?? "");
                                          } else {
                                            Fluttertoast.showToast(
                                                msg: "Astrologer is Busy");
                                          }
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              vertical: height5 * 3,
                                              horizontal: width5 * 2),
                                          decoration: BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(
                                                    color: astrologerAvailable
                                                        ? Constants.primaryColor
                                                            .withOpacity(0.2)
                                                        : Constants.bg,
                                                    blurRadius: 10)
                                              ],
                                              border: Border.all(
                                                  color: astrologerAvailable
                                                      ? Constants.primaryColor
                                                      : Colors.grey,
                                                  width: 0.5),
                                              color: astrologerAvailable
                                                  ? Constants.accentColor
                                                  : Constants.bg,
                                              borderRadius: SmoothBorderRadius(
                                                  cornerRadius: height5 * 3,
                                                  cornerSmoothing: 1)),
                                          child: Column(
                                            children: [
                                              Icon(
                                                Icons.call,
                                                color: astrologerAvailable
                                                    ? Constants.primaryColor
                                                    : Colors.grey,
                                              ),
                                              addVerticalSpace(4),
                                              cons.Constants.box
                                                          .read("callTimer") ==
                                                      0
                                                  ? Text(
                                                      "${Constants.rupee}${state.astrologer!.callPrice}/min",
                                                      style: CustomStyles
                                                          .mediumBodyTextStyle
                                                          .copyWith(
                                                              color: astrologerAvailable
                                                                  ? Constants
                                                                      .primaryColor
                                                                  : Colors
                                                                      .grey),
                                                    )
                                                  : Text(
                                                      cons.Constants.box.read(
                                                                  "firstCall") ==
                                                              0
                                                          ? "(Free)"
                                                          : "${Constants.rupee}${state.astrologer!.callPrice}/min",
                                                      style: CustomStyles
                                                          .mediumBodyTextStyle
                                                          .copyWith(
                                                              color: astrologerAvailable
                                                                  ? Constants
                                                                      .primaryColor
                                                                  : Colors
                                                                      .grey),
                                                    )
                                            ],
                                          ),
                                        ),
                                      )),
                                    if ((state.astrologer?.isVideoCall !=
                                            null &&
                                        state.astrologer?.isVideoCall == 1))
                                      addHorizontalSpace(20),
                                    if (state.astrologer?.isVideoCall != null &&
                                        state.astrologer?.isVideoCall == 1)
                                      Expanded(
                                          child: InkWell(
                                        onTap: () async {
                                          if (astrologerAvailable) {
                                            isVideoCalling = true;
                                            await BlocProvider.of<BalanceCubit>(
                                                    context)
                                                .getCurrentBalance(
                                                    user?.userId ?? "");
                                          } else {
                                            Fluttertoast.showToast(
                                                msg: "Astrologer is Busy");
                                          }
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              vertical: height5 * 3,
                                              horizontal: width5 * 2),
                                          decoration: BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(
                                                    color: astrologerAvailable
                                                        ? Constants.primaryColor
                                                            .withOpacity(0.2)
                                                        : Constants.bg,
                                                    blurRadius: 10)
                                              ],
                                              border: Border.all(
                                                  color: astrologerAvailable
                                                      ? Constants.primaryColor
                                                      : Colors.grey,
                                                  width: 0.5),
                                              color: astrologerAvailable
                                                  ? Constants.accentColor
                                                  : Constants.bg,
                                              borderRadius: SmoothBorderRadius(
                                                  cornerRadius: height5 * 3,
                                                  cornerSmoothing: 1)),
                                          child: Column(
                                            children: [
                                              Icon(
                                                Icons.video_call,
                                                color: astrologerAvailable
                                                    ? Constants.primaryColor
                                                    : Colors.grey,
                                              ),
                                              addVerticalSpace(4),
                                              cons.Constants.box.read(
                                                          "videoCallTimer") ==
                                                      0
                                                  ? Text(
                                                      "${Constants.rupee}${state.astrologer?.videoCallPrice}/min",
                                                      style: CustomStyles
                                                          .mediumBodyTextStyle
                                                          .copyWith(
                                                              color: astrologerAvailable
                                                                  ? Constants
                                                                      .primaryColor
                                                                  : Colors
                                                                      .grey),
                                                    )
                                                  : Text(
                                                      cons.Constants.box.read(
                                                                  "first_video_call") ==
                                                              0
                                                          ? "(Free)"
                                                          : "${Constants.rupee}${state.astrologer?.videoCallPrice}/min",
                                                      style: CustomStyles
                                                          .mediumBodyTextStyle
                                                          .copyWith(
                                                              color: astrologerAvailable
                                                                  ? Constants
                                                                      .primaryColor
                                                                  : Colors
                                                                      .grey),
                                                    )
                                            ],
                                          ),
                                        ),
                                      )),
                                    if ((state.astrologer?.isChat != null &&
                                            state.astrologer?.isChat == 1) &&
                                        (state.astrologer?.isCall != null &&
                                            state.astrologer?.isCall == 1))
                                      addHorizontalSpace(20),
                                    if (state.astrologer?.isChat != null &&
                                        state.astrologer?.isChat == 1)
                                      Expanded(
                                          child: InkWell(
                                        onTap: () async {
                                          if (astrologerAvailable) {
                                            isChatting = true;
                                            await BlocProvider.of<BalanceCubit>(
                                                    context)
                                                .getCurrentBalance(
                                                    user?.userId ?? "");
                                          } else {
                                            Fluttertoast.showToast(
                                                msg: "Astrologer is Busy");
                                          }
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              vertical: height5 * 3,
                                              horizontal: width5 * 2),
                                          decoration: BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(
                                                    color: astrologerAvailable
                                                        ? Constants.primaryColor
                                                            .withOpacity(0.2)
                                                        : Constants.bg,
                                                    blurRadius: 10)
                                              ],
                                              border: Border.all(
                                                  color: astrologerAvailable
                                                      ? Constants.primaryColor
                                                      : Colors.grey,
                                                  width: 0.5),
                                              color: astrologerAvailable
                                                  ? Constants.accentColor
                                                  : Constants.bg,
                                              borderRadius: SmoothBorderRadius(
                                                  cornerRadius: height5 * 3,
                                                  cornerSmoothing: 1)),
                                          child: Column(
                                            children: [
                                              Icon(
                                                Icons.message,
                                                color: astrologerAvailable
                                                    ? Constants.primaryColor
                                                    : Colors.grey,
                                              ),
                                              addVerticalSpace(4),
                                              cons.Constants.box
                                                          .read("chatTimer") ==
                                                      0
                                                  ? Text(
                                                      "${Constants.rupee}${state.astrologer!.chatPrice}/min",
                                                      style: CustomStyles
                                                          .mediumBodyTextStyle
                                                          .copyWith(
                                                              color: astrologerAvailable
                                                                  ? Constants
                                                                      .primaryColor
                                                                  : Colors
                                                                      .grey),
                                                    )
                                                  : Text(
                                                      cons.Constants.box.read(
                                                                  "firstChat") ==
                                                              0
                                                          ? "(Free)"
                                                          : "${Constants.rupee}${state.astrologer!.chatPrice}/min",
                                                      style: CustomStyles
                                                          .mediumBodyTextStyle
                                                          .copyWith(
                                                              color: astrologerAvailable
                                                                  ? Constants
                                                                      .primaryColor
                                                                  : Colors
                                                                      .grey),
                                                    )
                                            ],
                                          ),
                                        ),
                                      ))
                                  ],
                                );
                              }),
                        ),
                      ),
                addVerticalSpace(20),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: width3 * 6),
                  padding: EdgeInsets.symmetric(
                    vertical: height5 * 3,
                  ),
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                            color: Constants.primaryColor.withOpacity(0.2),
                            blurRadius: 10)
                      ],
                      border:
                          Border.all(color: Constants.primaryColor, width: 0.5),
                      color: Constants.accentColor,
                      borderRadius: SmoothBorderRadius(
                          cornerRadius: height5 * 3, cornerSmoothing: 1)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: width3 * 6),
                        child: Text(
                          "Categories",
                          style: CustomStyles.titleTextStyle,
                        ),
                      ),
                      addVerticalSpace(10),
                      SizedBox(
                        height: 30,
                        child: ListView.builder(
                            padding: EdgeInsets.only(left: width3 * 6),
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: state.astrologer?.categories?.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (c, i) {
                              return Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width3 * 3),
                                margin: const EdgeInsets.only(right: 6),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: Constants.accentColor),
                                    borderRadius: SmoothBorderRadius(
                                        cornerRadius: height5 * 2,
                                        cornerSmoothing: 1)),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: Text(
                                        state.astrologer!.categories?[i] ?? ""),
                                  ),
                                ),
                              );
                            }),
                      ),
                      addVerticalSpace(20),
                      Padding(
                        padding: EdgeInsets.only(left: width3 * 6),
                        child: Text(
                          "Languages",
                          style: CustomStyles.titleTextStyle,
                        ),
                      ),
                      addVerticalSpace(10),
                      SizedBox(
                        height: 30,
                        child: ListView.builder(
                            padding: EdgeInsets.only(left: width3 * 6),
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: state.astrologer?.languages?.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (c, i) {
                              return Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width3 * 3),
                                margin: const EdgeInsets.only(right: 6),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: Constants.accentColor),
                                    borderRadius: SmoothBorderRadius(
                                        cornerRadius: height5 * 2,
                                        cornerSmoothing: 1)),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: Text(
                                        state.astrologer!.languages?[i] ?? ""),
                                  ),
                                ),
                              );
                            }),
                      ),
                      addVerticalSpace(20),
                      Padding(
                        padding: EdgeInsets.only(left: width3 * 6),
                        child: Text(
                          "Skills",
                          style: CustomStyles.titleTextStyle,
                        ),
                      ),
                      addVerticalSpace(10),
                      SizedBox(
                        height: 30,
                        child: ListView.builder(
                            padding: EdgeInsets.only(left: width3 * 6),
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: state.astrologer?.skills?.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (c, i) {
                              return Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width3 * 3),
                                margin: const EdgeInsets.only(right: 6),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: Constants.accentColor),
                                    borderRadius: SmoothBorderRadius(
                                        cornerRadius: height5 * 2,
                                        cornerSmoothing: 1)),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: Text(
                                        state.astrologer!.skills?[i] ?? ""),
                                  ),
                                ),
                              );
                            }),
                      ),
                    ],
                  ),
                ),
                addVerticalSpace(20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width3 * 12),
                  child: Text(
                    "About",
                    style: CustomStyles.titleTextStyle,
                  ),
                ),
                addVerticalSpace(10),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width3 * 12),
                  child: Text(
                    Bidi.stripHtmlIfNeeded(state.astrologer!.description ?? "")
                        .trim(),
                    style: CustomStyles.regularBodyTextStyle,
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: width3 * 12),
                  leading: const Icon(
                    Icons.location_on_rounded,
                    color: Constants.primaryColor,
                  ),
                  title: Text(
                    state.astrologer?.city ?? "",
                    style: CustomStyles.regularBodyTextStyle,
                  ),
                ),
                if (state.astrologer?.educations != null &&
                    state.astrologer!.educations!.isNotEmpty)
                  ListTile(
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: width3 * 12),
                    leading: const Icon(
                      Icons.book_sharp,
                      color: Constants.primaryColor,
                    ),
                    title: Text(
                      state.astrologer?.educations ?? "",
                      style: CustomStyles.regularBodyTextStyle,
                    ),
                  ),
              ],
            );
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        }),
      ),
    ));
  }
}
