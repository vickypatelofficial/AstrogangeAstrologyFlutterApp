// ignore_for_file: use_build_context_synchronously
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';

import 'package:sjdvs/chat2/config/services/dio_exceptions.dart';
import 'package:sjdvs/chat2/config/services/firebase_chat_core.dart';
import 'package:sjdvs/chat2/config/utils/agora_config.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/di.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/chat/presentation/pages/chat_page.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_state.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/payment_screen.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sjdvs/chat2/features/voicecall/presentation/cubit/voicecall_cubit.dart';
import 'package:sjdvs/utils/common_mehtods.dart';
import 'package:uuid/uuid.dart';

import 'package:sjdvs/chat2/features/videocall/pages/video_call_screen.dart';
import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:sjdvs/chat2/config/utils/agora_config.dart' as config;
// import 'package:sjdvs/chat2/features/videocall/presentation/cubit/video_call_cubit.dart';

String generateUUID() {
  var uuid = Uuid();
  return uuid.v4(); // Generate a v4 (random) UUID
}

class AstrologerProfileWidget extends StatefulWidget {
  final AstrologerEntity data;
  const AstrologerProfileWidget({
    super.key,
    required this.data,
  });

  @override
  State<AstrologerProfileWidget> createState() =>
      _AstrologerProfileWidgetState();
}

class _AstrologerProfileWidgetState extends State<AstrologerProfileWidget> {
  final userBox = UserEntityDataSource();

  UserEntity? user;
  bool videoCalling = false, isChatting = false, isCalling = false;
  @override
  void initState() {
    super.initState();
    initBox();
  }

  Future<void> sendNotification(
      {String? token, Map<String, dynamic>? param}) async {
    try {
      String? accessToken = await CommonMethods.getAccessToken();

      final _dio = Dio();

      _dio.options.headers = <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      };

      var data = {
        "message": {
          'token': token,
          'data': param,
          'notification': <String, dynamic>{
            // 'title': "Call By AstroSane",
            'body': "Call By AstroSane"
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

   
      final response = await _dio.post(
          'https://fcm.googleapis.com/v1/projects/sjdvs-279be/messages:send',
          data: jsonEncode(data));

    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  initBox() async {
    await userBox.init();
    user = userBox.getUserEntity();
  }

  void startVideoCall(double wallet, double price, int fixedMinutes) async {
    var querySnapshot = await FirebaseFirestore.instance
        .collection("users")
        .doc("${widget.data.phone}")
        .get();

    var token = querySnapshot.exists
        ? querySnapshot.data()!["metadata"]['device_token']
        : "";
    //  var token ="cMTTyiT9SS-7qE03q6SMMH:APA91bEAFjwVcVbXUDCKpR_kMP_mPOR6XfepqCRBd33F1Zje0bbtvQSveryp436g2y_6S2xc8V2-9JrrYIBKRzbDY0PaBd277xQkPkNEihdGfsJCWf8E7ks, data: {uuid: e834e7ac-d609-4e49-bc24-1e017a43eba6";

    var channelName = generateRandomChannelName();
    var get_AgoraToken = config.getAgoratoken(channelName);

    Future.delayed(Duration(seconds: 2)).then((value) {
      String myUuid = generateUUID();

      var data = {
        "uuid": myUuid,
        "type": "chat",
        'caller_id': '${user!.userId}',
        'caller_name': '${user!.userName}',
        'caller_number': '${user!.userMobileNo}',
        'receiver_id': '${widget.data.id}',
        'receiver_name': '${widget.data.name}',
        'receiver_number': '${widget.data.phone}',
        'agora_token': '$get_AgoraToken',
        'channelName': '$channelName',
      };

      sendNotification(token: token, param: data);

      int maxDuration =
          fixedMinutes > 0 ? fixedMinutes : ((wallet / price) * 60).toInt();

      Get.to(JoinChannelAudio(
        agoraToken: "$get_AgoraToken",
        channelName: '$channelName',
        isReceiverScreen: false,
        maxDuration: maxDuration,
        astrologer: widget.data,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool astrologerAvailable =
        widget.data.isOnline != null && widget.data.isOnline == 1;
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: Constants.darkAccent),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black12.withOpacity(0.01),
                blurRadius: 6,
                spreadRadius: 4)
          ],
          borderRadius: SmoothBorderRadius(
              cornerRadius: Dimensions.height5 * 4, cornerSmoothing: 1)),
      padding: EdgeInsets.symmetric(
          horizontal: Dimensions.width8 * 2, vertical: Dimensions.height5 * 3),
      margin: EdgeInsets.symmetric(
          horizontal: Dimensions.width3 * 6, vertical: Dimensions.height5 * 2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                constraints: const BoxConstraints(maxHeight: 100),
                height: Dimensions.height5 * 20,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                            border: Border.all(
                                strokeAlign: BorderSide.strokeAlignOutside,
                                color: Constants.darkAccent),
                            borderRadius: SmoothBorderRadius(
                                cornerRadius: Dimensions.height5 * 3,
                                cornerSmoothing: 1)),
                        child: CachedNetworkImage(
                          imageUrl: cons.Constants.imageBaseUrl +
                              widget.data.image.toString(),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -Dimensions.height2 * 6.5,
                      left: -Dimensions.width5,
                      child: Material(
                        elevation: 0,
                        color: Colors.white,
                        borderRadius: SmoothBorderRadius(
                            cornerRadius: Dimensions.height5 * 2),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Text(
                            "${widget.data.rating ?? ""} 🌟",
                            style: CustomStyles.mediumBodyTextStyle,
                          ),
                        ),
                      ),
                    ),
                    if (astrologerAvailable)
                      Positioned(
                        bottom: -Dimensions.height2 * 6.5,
                        right: -Dimensions.width5,
                        child: Material(
                          elevation: 0,
                          color: Colors.white,
                          borderRadius: SmoothBorderRadius(
                              cornerRadius: Dimensions.height5 * 20),
                          child: const Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Icon(
                                Icons.circle,
                                color: Colors.blue,
                              )),
                        ),
                      )
                  ],
                ),
              ),
              addHorizontalSpace(18),
              SizedBox(
                width: Dimensions.width8 * 28,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.data.name.toString(),
                      style: CustomStyles.buttonTextStyle
                          .copyWith(color: Constants.secondaryColor),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    addVerticalSpace(4),
                    Text(
                      "Experience- ${widget.data.experience} years+",
                      style: CustomStyles.smallbuttonTextStyle,
                    ),
                    addVerticalSpace(2),
                    Text(
                      "Skills- ${widget.data.skills!.map((e) => e).toString().replaceAll("(", "").replaceAll(")", "")}",
                      style: CustomStyles.regularBodyTextStyle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              )
            ],
          ),
          addVerticalSpace(20),
          SizedBox(
              height: 40,
              child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: widget.data.languages!.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, i) {
                    return Container(
                      margin: EdgeInsets.only(right: Dimensions.width5 * 2),
                      padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.width8 * 2,
                          vertical: Dimensions.height5 * 2),
                      decoration: BoxDecoration(
                          color: Colors.blue[100],
                          borderRadius: SmoothBorderRadius(
                              cornerRadius: Dimensions.height5 * 4,
                              cornerSmoothing: 1)),
                      child: Center(
                        child: Text(
                          widget.data.languages![i],
                          style: CustomStyles.mediumBodyTextStyle,
                        ),
                      ),
                    );
                  })),
          addVerticalSpace(20),
      
      
      
          BlocProvider<VoiceCallerCubit>(
            create: (context) => di.call(),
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

                      if (isCalling) {
                        final wallet =
                            double.tryParse(user?.walletBalace ?? "0") ?? 0.0;
                        final callPrice =
                            double.tryParse(widget.data.callPrice ?? "0") ??
                                0.0;
                        final callTimer = cons.Constants.box.read("callTimer");
                        final firstCall =
                            cons.Constants.box.read("firstCall") ?? 0;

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
                                  to: widget.data,
                                  context: context,
                                  maxTime: maxTime,
                                );
                          } else {
                            Fluttertoast.showToast(
                              msg: "Minimum 5 minutes Balance is required!",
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
                                  to: widget.data,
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
                                    to: widget.data,
                                    context: context,
                                    maxTime: maxTime,
                                  );
                            } else {
                              Fluttertoast.showToast(
                                msg: "Minimum 5 minutes Balance is required!",
                                toastLength: Toast.LENGTH_LONG,
                              );
                              Navigator.pushNamed(
                                  context, PaymentScreen.routeName);
                            }
                          }
                        }

                        isCalling = false;
                      }

                      if (videoCalling) {
                        final wallet =
                            double.tryParse(user?.walletBalace ?? "0") ?? 0.0;
                        final videoCallPrice = double.tryParse(
                                widget.data.videoCallPrice ?? "0") ??
                            0.0;
                        final videoCallTimer =
                            cons.Constants.box.read("videoCallTimer");
                        final firstVideoCall =
                            cons.Constants.box.read("first_video_call") ?? 0;

                        final int videoCallTimerValue =
                            videoCallTimer is int ? videoCallTimer : 0;

                        if (videoCallTimerValue == 0) {
                          // ✅ Always deduct money
                          if (wallet >= videoCallPrice * 5) {
                            startVideoCall(wallet, videoCallPrice, 0);
                          } else {
                            Fluttertoast.showToast(
                              msg: "Minimum 5 minutes Balance is required!",
                              toastLength: Toast.LENGTH_LONG,
                            );
                            Navigator.pushNamed(
                                context, PaymentScreen.routeName);
                          }
                        } else {
                          if (firstVideoCall == 0) {
                            // ✅ First video call is free within videoCallTimer duration
                            startVideoCall(
                                wallet, videoCallPrice, videoCallTimerValue);
                          } else {
                            // ✅ After first video call, money will be deducted
                            if (wallet >= videoCallPrice * 5) {
                              startVideoCall(wallet, videoCallPrice, 0);
                            } else {
                              Fluttertoast.showToast(
                                msg: "Minimum 5 minutes Balance is required!",
                                toastLength: Toast.LENGTH_LONG,
                              );
                              Navigator.pushNamed(
                                  context, PaymentScreen.routeName);
                            }
                          }
                        }

                        videoCalling = false;
                      }

                      if (isChatting) {
                        final wallet =
                            double.tryParse(user?.walletBalace ?? "0") ?? 0.0;
                        final chatPrice =
                            double.tryParse(widget.data.chatPrice ?? "0") ??
                                0.0;
                        final chatTimer = cons.Constants.box.read("chatTimer");
                        final firstChat =
                            cons.Constants.box.read("firstChat") ?? 0;

                        // Convert null to 0 for easier handling
                        final int chatTimerValue =
                            chatTimer is int ? chatTimer : 0;

                        if (chatTimerValue == 0) {
                          // ✅ Always deduct money
                          if (wallet >= chatPrice * 5) {
                            final maxDuration =
                                ((wallet / chatPrice) * 60).toInt();
                            final otherUser =
                                await getFirestoreUser(astrologer: widget.data);
                            final room = await FirebaseChatCore.instance
                                .createRoom(otherUser, userEntity: user);

                            Navigator.pushNamed(
                              context,
                              ChatPage.routeName,
                              arguments: {
                                "room": room,
                                "astrologer": widget.data,
                                "maxDuration": maxDuration,
                              },
                            ).then((value) {
                              BlocProvider.of<BalanceCubit>(context)
                                  .getCurrentBalance(user?.userId ?? "");
                            });
                          } else {
                            Fluttertoast.showToast(
                                msg: "Minimum 5 minutes Balance is required!",
                                toastLength: Toast.LENGTH_LONG);
                            Navigator.pushNamed(
                                context, PaymentScreen.routeName);
                          }
                        } else {
                          if (firstChat == 0) {
                            // ✅ First chat is free within chatTimer duration
                            final otherUser =
                                await getFirestoreUser(astrologer: widget.data);
                            final room = await FirebaseChatCore.instance
                                .createRoom(otherUser, userEntity: user);

                            Navigator.pushNamed(
                              context,
                              ChatPage.routeName,
                              arguments: {
                                "room": room,
                                "astrologer": widget.data,
                                "maxDuration":
                                    chatTimerValue, // chatTimer in minutes
                              },
                            ).then((value) {
                              BlocProvider.of<BalanceCubit>(context)
                                  .getCurrentBalance(user?.userId ?? "");
                            });
                          } else {
                            // ✅ After first chat, money will be deducted
                            if (wallet >= chatPrice * 5) {
                              final maxDuration =
                                  ((wallet / chatPrice) * 60).toInt();
                              final otherUser = await getFirestoreUser(
                                  astrologer: widget.data);
                              final room = await FirebaseChatCore.instance
                                  .createRoom(otherUser, userEntity: user);

                              Navigator.pushNamed(
                                context,
                                ChatPage.routeName,
                                arguments: {
                                  "room": room,
                                  "astrologer": widget.data,
                                  "maxDuration": maxDuration,
                                },
                              ).then((value) {
                                BlocProvider.of<BalanceCubit>(context)
                                    .getCurrentBalance(user?.userId ?? "");
                              });
                            } else {
                              Fluttertoast.showToast(
                                  msg: "Minimum 5 minutes Balance is required!",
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
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.data.isCall != null &&
                            widget.data.isCall == 1)
                          Expanded(
                            child: GradientButton(
                                colors: astrologerAvailable
                                    ? [
                                        Colors.green[500]!,
                                        Colors.green[500]!,
                                      ]
                                    : [Constants.bg, Constants.bg],
                                onPressed: () async {
                                  if (astrologerAvailable) {
                                    isCalling = true;
                                    await BlocProvider.of<BalanceCubit>(context)
                                        .getCurrentBalance(user?.userId ?? "");
                                  } else {
                                    Fluttertoast.showToast(
                                        msg: "Astrologer is Busy");
                                  }
                                },
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Call ",
                                      style: TextStyle(
                                          color: astrologerAvailable
                                              ? null
                                              : Colors.blueGrey),
                                    ),
                                    addVerticalSpace(2),
                                    cons.Constants.box.read("callTimer") == 0
                                        ? Text(
                                            "${Constants.rupee}${widget.data.callPrice}/min",
                                            style: CustomStyles
                                                .smallBodyTextStyle
                                                .copyWith(
                                                    color: astrologerAvailable
                                                        ? Colors.white
                                                        : Colors.grey),
                                          )
                                        : Text(
                                            cons.Constants.box
                                                        .read("firstCall") ==
                                                    0
                                                ? "(Free)"
                                                : "${Constants.rupee}${widget.data.callPrice}/min",
                                            style: CustomStyles
                                                .smallBodyTextStyle
                                                .copyWith(
                                                    color: astrologerAvailable
                                                        ? Colors.white
                                                        : Colors.grey),
                                          )
                                  ],
                                )),
                          ),
                        if ((widget.data.isVideoCall != null &&
                                widget.data.isVideoCall == 1) &&
                            (widget.data.isVideoCall != null &&
                                widget.data.isVideoCall == 1))
                          addHorizontalSpace(30),
                        // Video Call Button
                        if (widget.data.isVideoCall != null &&
                            widget.data.isVideoCall == 1)
                          Expanded(
                            child: GradientButton(
                              colors: astrologerAvailable
                                  ? [Colors.green[500]!, Colors.green[500]!]
                                  : [Constants.bg, Constants.bg],
                              onPressed: () async {
                                if (astrologerAvailable) {
                                  videoCalling = true;
                                  await BlocProvider.of<BalanceCubit>(context)
                                      .getCurrentBalance(user?.userId ?? "");
                                } else {
                                  Fluttertoast.showToast(
                                      msg: "Astrologer is Busy");
                                }
                              },
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.videocam,
                                      color: astrologerAvailable
                                          ? Colors.white
                                          : Colors.grey),
                                  addVerticalSpace(5),
                                  cons.Constants.box.read("videoCallTimer") == 0
                                      ? Text(
                                          "${Constants.rupee}${widget.data.videoCallPrice}/min",
                                          style: CustomStyles.smallBodyTextStyle
                                              .copyWith(
                                            color: astrologerAvailable
                                                ? Colors.white
                                                : Colors.grey,
                                          ),
                                        )
                                      : Text(
                                          cons.Constants.box.read(
                                                      "first_video_call") ==
                                                  0
                                              ? "(Free)"
                                              : "${Constants.rupee}${widget.data.videoCallPrice}/min",
                                          style: CustomStyles.smallBodyTextStyle
                                              .copyWith(
                                            color: astrologerAvailable
                                                ? Colors.white
                                                : Colors.grey,
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          ),
                        if ((widget.data.isChat != null &&
                                widget.data.isChat == 1) &&
                            (widget.data.isCall != null &&
                                widget.data.isCall == 1))
                          addHorizontalSpace(30),
                        if (widget.data.isChat != null &&
                            widget.data.isChat == 1)
                          Expanded(
                            child: GradientButton(
                              colors: astrologerAvailable
                                  ? [
                                      Colors.green[500]!,
                                      Colors.green[500]!,
                                    ]
                                  : [Constants.bg, Constants.bg],
                              onPressed: () async {
                                if (astrologerAvailable) {
                                  isChatting = true;
                                  await BlocProvider.of<BalanceCubit>(context)
                                      .getCurrentBalance(user?.userId ?? "");
                                } else {
                                  Fluttertoast.showToast(
                                      msg: "Astrologer is Busy");
                                }
                              },
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Chat",
                                    style: TextStyle(
                                        color: astrologerAvailable
                                            ? Colors.white
                                            : Colors.grey),
                                  ),
                                  cons.Constants.box.read("chatTimer") == 0
                                      ? Text(
                                          "${Constants.rupee}${widget.data.chatPrice}/min",
                                          style: CustomStyles.smallBodyTextStyle
                                              .copyWith(
                                                  color: astrologerAvailable
                                                      ? Colors.white
                                                      : Colors.grey),
                                        )
                                      : Text(
                                          cons.Constants.box
                                                      .read("firstChat") ==
                                                  0
                                              ? "(Free)"
                                              : "${Constants.rupee}${widget.data.chatPrice}/min",
                                          style: CustomStyles.smallBodyTextStyle
                                              .copyWith(
                                                  color: astrologerAvailable
                                                      ? Colors.white
                                                      : Colors.grey),
                                        )
                                ],
                              ),
                            ),
                          )
                      ],
                    );
                  }),
            ),
          )
       
       
       
       
        ],
      ),
    );
  }
}
