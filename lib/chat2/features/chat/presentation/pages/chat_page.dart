import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:sjdvs/chat2/config/services/api_client.dart';
import 'package:sjdvs/chat2/config/services/firebase_chat_core.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';

import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';

import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/data/models/user_model.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/chat/data/models/balance_deduct.dart';
import 'package:sjdvs/chat2/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:mime/mime.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:sjdvs/utils/constents.dart' as cons;

class ChatPage extends StatefulWidget {
  static const String routeName = "ChatPage";
  final types.Room room;
  final bool? isHistory;
  final int maxDuration;
  final AstrologerEntity? astrologer;
  const ChatPage(
      {super.key,
      required this.room,
      this.astrologer,
      required this.isHistory,
      required this.maxDuration});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> with WidgetsBindingObserver {
  bool _isAttachmentUploading = false;
  final userBox = UserEntityDataSource();
  UserEntity? me;
  ValueNotifier<int> talkTime = ValueNotifier(0);
  int maxTime = 0;
  final _textController = TextEditingController();
  types.User? otherUser;
  Timer? timer;
  ValueNotifier<bool> runTimer = ValueNotifier(true);
  ValueNotifier<bool?> iUser = ValueNotifier(null);
  ValueNotifier<bool> sent = ValueNotifier(false);
  ValueNotifier<bool> deduct = ValueNotifier(false);
  ValueNotifier<bool> isUserTyping = ValueNotifier(false);
  ValueNotifier<bool> isAstrologerTyping = ValueNotifier(false);
  ValueNotifier<int?> difference = ValueNotifier(null);

  @override
  void initState(){
    WidgetsBinding.instance.addObserver(this);
    maxTime = widget.maxDuration;
    super.initState();
    initBox();
  }

  initBox() async {
    await userBox.init();
    me = userBox.getUserEntity();
    me = await me?.fetchMetaData();
    iUser.value = me == null ? null : me!.userType == "User";
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        if (iUser.value == true) {
          FirebaseChatCore.instance.updateSeenByUser(widget.room.id, true);
        } else if (iUser.value == false) {
          FirebaseChatCore.instance
              .updateSeenByAstrologer(widget.room.id, true);
        }
        _textController.addListener(() {
          if (iUser.value == true) {
            FirebaseChatCore.instance.updateUserTyping(
                widget.room.id, _textController.text.isNotEmpty);
          } else if (iUser.value == false) {
            FirebaseChatCore.instance.updateAstrologerTyping(
                widget.room.id, _textController.text.isNotEmpty);
          }
        });
      });
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.inactive:
        if (mounted) {
          runTimer.value = false;
          if (iUser.value == true) {
            if (widget.isHistory == null) {
              if (deduct.value) {
                deductBalance();
              }
            }
          }
        }
        break;
      case AppLifecycleState.resumed:
        if (mounted) {
          maxTime = ((double.parse((me?.walletBalace ?? "0")) /
                      double.parse(widget.astrologer?.chatPrice ?? "0")) *
                  60)
              .toInt();
          runTimer.value = true;
          FirebaseChatCore.instance.updateSeenByUser(widget.room.id, true);
          timer = null;
          timeHandler(true);
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            setState(() {});
          });
        }
        break;

      default:
        return;
    }
  }

  timeHandler(bool runTimer) async {
   
    timer ??= Timer.periodic(const Duration(seconds: 1), (timer) {
      if (runTimer) {
        if (talkTime.value >= maxTime) {
          runTimer = false;
          talkTime.value = maxTime;
          Fluttertoast.showToast(
              msg: "YOUR BALANCE IS OVER ! PLEASE RECHARGE TO CHAT");
          Navigator.pop(context);
        } else {
          talkTime.value++;

          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            if (mounted) {
              setState(() {});
            }
          });
        }
      }
    });
  }

  deductBalance() async {
    final api = API();
  

    if (talkTime.value > 0) {
      var amount1 = "0";
      var amount2 = ((double.parse(widget.astrologer?.chatPrice ?? "0") / 60) *
              talkTime.value)
          .toStringAsFixed(2);
      var data = {
        "user_id": "${me?.userId}",
        "communication_amount":
            "${cons.Constants.box.read("firstChat") == 1 ? amount2 : amount1}",
        "communication_time": "${talkTime.value}",
        "astrologer_id": "${widget.astrologer?.id}",
        'communication_type': 'Chat',
      };

   

      FormData formData = FormData.fromMap({
        "user_id": "${me?.userId}",
        "communication_amount":
            "${cons.Constants.box.read("firstChat") == 1 ? amount2 : amount1}",
        "communication_time": "${talkTime.value}",
        "astrologer_id": "${widget.astrologer?.id}",
        'communication_type': 'Chat',
      });

      final response = await api.getDio.post(Constants.deductBallenceUrl,
          data: formData,
          options: Options(headers: {
            "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
          }));

      talkTime.value = 0;
      timer?.cancel();
      timer = null;
      deduct.value = false;
      talkTime.value = 0;
      timer?.cancel();
      timer = null;
      deduct.value = false;
      var result = deductedBalanceModelFromJson(jsonEncode(response.data));
      talkTime.value = 0;
      timer?.cancel();
      timer = null;
      deduct.value = false;
      talkTime.value = 0;
      timer?.cancel();
      timer = null;
      deduct.value = false;
      talkTime.value = 0;
      timer?.cancel();
      timer = null;
      deduct.value = false;
      UserEntity updatedUser =
          me!.copyWith(walletBalace: result.data!.user!.myBallence.toString());
      await userBox.addUserEntity(updatedUser);
      me = userBox.getUserEntity();
    }
    if (cons.Constants.box.read("firstChat") == 0) {
      final response = await api.getDio.post(Constants.updateProfile,
          data: {
            'first_chat': 1,
          },
          options: Options(headers: {
            "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
          }));
      final result = response.toString();
   
      var data6 = userModelFromJson(result);
   

      cons.Constants.box.write("firstChat", data6.data!.firstChat);
    }
  }

  @override
  void dispose() {
    if (iUser.value == true) {
      FirebaseChatCore.instance.updateUserTyping(widget.room.id, false);
      if (widget.isHistory == null) {
        if (deduct.value == true) {
          deductBalance();
        }
      }
    } else if (iUser.value == false) {
      FirebaseChatCore.instance.updateSeenByAstrologer(widget.room.id, true);
      FirebaseChatCore.instance.updateAstrologerTyping(widget.room.id, false);
    }
    _textController.removeListener(() {});
    WidgetsBinding.instance.removeObserver(this);
    timer?.cancel();
    timer = null;
    super.dispose();
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    String minutesStr = minutes.toString().padLeft(2, '0');
    String secondsStr = remainingSeconds.toString().padLeft(2, '0');
    return '$minutesStr:$secondsStr';
  }

  String formatDatetime(String datetimeStr) {
    try {
      // Parse the datetime string into a DateTime object
      DateTime datetime = DateTime.parse(datetimeStr);

      // Format the date as "YYYY-MM-DD"
      String datePart = DateFormat('yyyy-MM-dd').format(datetime);

      // Format the time in 12-hour format with AM/PM
      String timePart = DateFormat('h:mm a').format(datetime);

      return ' $timePart, $datePart';
    } catch (e) {
      return 'Invalid datetime string';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool?>(
        valueListenable: iUser,
        builder: (context, mUser, child) {
          return CustomSafeArea(
        child: Scaffold(
            appBar: appBar(mUser),
            body: SafeArea(
              child: StreamBuilder<types.Room>(
                  initialData: widget.room,
                  stream: me != null
                      ? FirebaseChatCore.instance.room(widget.room.id, me)
                      : null,
                  builder: (context, snapshot) {
                    otherUser = snapshot.data?.users
                        .where((element) => element.id != me?.userMobileNo)
                        .first;
                    if (iUser.value == true) {
                      FirebaseChatCore.instance
                          .getAstrologerTyping(widget.room.id)
                          .then((value) {
                        isAstrologerTyping.value = value ?? false;
                      });
                    } else if (iUser.value == false) {
                      FirebaseChatCore.instance
                          .getUserTyping(widget.room.id)
                          .then((value) {
                        isUserTyping.value = value ?? false;
                      });
                    }
                    FirebaseChatCore.instance
                        .getLastMessageAstrologerDiff(widget.room.id)
                        .then((value) {
                      difference.value = value ?? 0;
                    });
                    return ValueListenableBuilder<bool>(
                        valueListenable: runTimer,
                        builder: (context, run, child) {
                          return ValueListenableBuilder<int?>(
                              valueListenable: difference,
                              builder: (context, diff, child) {
                                return ValueListenableBuilder<bool>(
                                    valueListenable: sent,
                                    builder: (context, sent2, child) {
                                      return StreamBuilder<List<types.Message>>(
                                          initialData: const [],
                                          stream: FirebaseChatCore.instance
                                              .messages(snapshot.data!),
                                          builder: (context, snapshot2) {
                                            if (mUser == true) {
                                              sendGreetingMessage(
                                                  snapshot2, mUser, sent2);
                                              if (snapshot2.data!
                                                      .where((element) =>
                                                          element.author.id ==
                                                          otherUser?.id)
                                                      .length >=
                                                  2) {
                                                if ((diff ?? 0) < 24) {
                                                  deduct.value = true;
                                                  if (widget.isHistory ==
                                                      null) {
                                                    timeHandler(run);
                                                  }
                                                }
                                              } else {
                                                deduct.value = false;
                                              }
                                            } else if (mUser == false) {}

                                            return Chat(
                                              customDateHeaderText: (p0) {
                                                String formattedDateTime = p0
                                                    .toLocal()
                                                    .toString(); // Convert to local time and format as a string

                                                return formatDatetime(
                                                    formattedDateTime);
                                              },
                                              inputOptions: InputOptions(
                                                  sendButtonVisibilityMode:
                                                      SendButtonVisibilityMode
                                                          .always,
                                                  textEditingController:
                                                      _textController),
                                              dateIsUtc: true,
                                              customBottomWidget: widget
                                                          .isHistory !=
                                                      null
                                                  ? const SizedBox.shrink()
                                                  : mUser == true
                                                      ? cons.Constants.box.read(
                                                                      "firstChat") ==
                                                                  1 &&
                                                              (double.tryParse(me !=
                                                                          null
                                                                      ? me!
                                                                          .walletBalace!
                                                                      : "0")! <
                                                                  double.tryParse(widget
                                                                      .astrologer!
                                                                      .chatPrice!)!)
                                                          ? const SizedBox
                                                              .shrink()
                                                          : null
                                                      : null,
                                              theme: const DefaultChatTheme(
                                                  primaryColor:
                                                      Constants.primaryColor,
                                                  secondaryColor: Constants.bg),
                                              isAttachmentUploading:
                                                  _isAttachmentUploading,
                                              messages: snapshot2.data ?? [],
                                              emptyState: Center(
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal:
                                                          Dimensions.width3 *
                                                              6),
                                                  child: Text(
                                                    "Start talking with '${otherUser?.firstName}' to solve your problems today",
                                                    style: CustomStyles
                                                        .mediumBodyTextStyle,
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                              onAttachmentPressed:
                                                  _handleAtachmentPressed,
                                              onMessageTap: _handleMessageTap,
                                              onPreviewDataFetched:
                                                  _handlePreviewDataFetched,
                                              onSendPressed: _handleSendPressed,
                                              user: types.User(
                                                id: me != null
                                                    ? me!.userMobileNo!
                                                    : "",
                                              ),
                                            );
                                          });
                                    });
                              });
                        });
                  }),
            ),
          ));
        });
  }

  AppBar appBar(bool? mUser) {
    return AppBar(
      bottom: widget.astrologer != null
          ? PreferredSize(
              preferredSize: double.tryParse(
                          me != null ? me!.walletBalace!.toString() : "0")! <
                      double.tryParse(widget.astrologer!.chatPrice!)!
                  ? const Size.fromHeight(40)
                  : const Size(0, 0),
              child: cons.Constants.box.read("firstChat") == 1 &&
                      (double.tryParse(me != null ? me!.walletBalace! : "0")! <
                          double.tryParse(widget.astrologer!.chatPrice!)!)
                  ? MaterialBanner(
                      backgroundColor: Constants.darkAccent,
                      content: Text(
                        "You have Insufficient Funds to chat!",
                        style: CustomStyles.fixAppBarTextStyle,
                      ),
                      actions: const [SizedBox.shrink()])
                  : const SizedBox.shrink())
          : const PreferredSize(
              preferredSize: Size.zero, child: SizedBox.shrink()),
      backgroundColor: Colors.transparent,
      title: Column(
        children: [
          Text(mUser == true
              ? widget.astrologer!.name.toString()
              : otherUser != null
                  ? otherUser!.firstName.toString()
                  : "Astro-Sane User"),
          addVerticalSpace(2),
          if (widget.isHistory == null)
            ValueListenableBuilder<bool>(
                valueListenable: isAstrologerTyping,
                builder: (context, astroTyping, child) {
                  return ValueListenableBuilder<bool>(
                      valueListenable: isUserTyping,
                      builder: (context, userTyping, child) {
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if ((otherUser?.metadata?["isOnline"] != null &&
                                    otherUser?.metadata?["isOnline"] != false &&
                                    mUser == true &&
                                    astroTyping == false) ||
                                (otherUser?.metadata?["isOnline"] != null &&
                                    otherUser?.metadata?["isOnline"] != false &&
                                    mUser == false &&
                                    userTyping == false))
                              Text(
                                "Online",
                                style: CustomStyles.mediumBodyTextStyle,
                              ),
                            if ((mUser == true && astroTyping == true) ||
                                (mUser == false && userTyping == true))
                              Text(
                                "Typing...",
                                style: CustomStyles.mediumBodyTextStyle,
                              ),
                            addHorizontalSpace(5),
                            if (mUser == true)
                              ValueListenableBuilder<int>(
                                  valueListenable: talkTime,
                                  builder: (context, value, child) {
                                    return Text(
                                      _formatTime(value),
                                      style: CustomStyles.mediumBodyTextStyle,
                                    );
                                  }),
                          ],
                        );
                      });
                }),
        ],
      ),
    );
  }

  void sendGreetingMessage(AsyncSnapshot<List<types.Message>> snapshot,
      bool? mUser, bool? sent2) async {
    if (snapshot.data != null) {
      if (snapshot.data!.length == 1) {
        if (mUser == true && sent2 == false) {
          sent.value = true;
          await Future.delayed(const Duration(seconds: 2));
          types.PartialText mesage = const types.PartialText(
            text: Constants.gretingMessaeg,
          );
          FirebaseChatCore.instance
              .sendMessage(mesage, widget.room.id, authorId: otherUser!.id);
        }
      }
    }
  }

  void _handleAtachmentPressed() {
    showCupertinoModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: <Widget>[
            CupertinoDialogAction(
              child: Text(
                'Photo',
                style:
                    CustomStyles.buttonTextStyle.copyWith(color: Colors.black),
              ),
              onPressed: () {
                Navigator.pop(context);
                _handleImageSelection();
              },
            ),
            CupertinoDialogAction(
              child: Text(
                'File',
                style:
                    CustomStyles.buttonTextStyle.copyWith(color: Colors.black),
              ),
              onPressed: () {
                Navigator.pop(context);
                _handleFileSelection();
              },
            ),
            CupertinoDialogAction(
              child: Text(
                'Cancel',
                style: CustomStyles.buttonTextStyle,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleFileSelection() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.any,
    );

    if (result != null && result.files.single.path != null) {
      _setAttachmentUploading(true);
      final name = result.files.single.name;
      final filePath = result.files.single.path!;
      final file = File(filePath);

      try {
        final reference = FirebaseStorage.instance.ref(name);
        await reference.putFile(file);
        final uri = await reference.getDownloadURL();
        final message = types.PartialFile(
          mimeType: lookupMimeType(filePath),
          name: name,
          size: result.files.single.size,
          uri: uri,
        );

        FirebaseChatCore.instance
            .sendMessage(message, widget.room.id, authorId: me?.userMobileNo);

        final param = {
          'user_id': me!.userId,
          'name': me!.userName,
          'phone': me!.userMobileNo,
          'user_type': me!.userType,
          'device_token': me!.deviceToken
        };

        BlocProvider.of<ChatCubit>(context).sendNotifiation(
            token: otherUser?.metadata?["device_token"],
            title: "${otherUser?.firstName} sent you a message",
            body: "File",
            param: param);
        if (me?.userType != "User") {
          FirebaseChatCore.instance
              .updateSeenByAstrologer(widget.room.id, false);
          FirebaseChatCore.instance
              .updateRoom(widget.room, lastMessageAstrologer: DateTime.now());
        } else {
          FirebaseChatCore.instance.updateSeenByUser(widget.room.id, false);
        }
        _setAttachmentUploading(false);
      } finally {
        _setAttachmentUploading(false);
      }
    }
  }

  void _handleImageSelection() async {
    final result = await ImagePicker().pickImage(
      imageQuality: 70,
      maxWidth: 1440,
      source: ImageSource.gallery,
    );

    if (result != null) {
      _setAttachmentUploading(true);
      final file = File(result.path);
      final size = file.lengthSync();
      final bytes = await result.readAsBytes();
      final image = await decodeImageFromList(bytes);
      final name = result.name;

      try {
        final reference = FirebaseStorage.instance.ref(name);
        await reference.putFile(file);
        final uri = await reference.getDownloadURL();

        final message = types.PartialImage(
          height: image.height.toDouble(),
          name: name,
          size: size,
          uri: uri,
          width: image.width.toDouble(),
        );

        FirebaseChatCore.instance
            .sendMessage(message, widget.room.id, authorId: me?.userMobileNo);

        final param = {
          'user_id': me!.userId,
          'name': me!.userName,
          'phone': me!.userMobileNo,
          'user_type': me!.userType,
          'device_token': me!.deviceToken,
          'roomId': widget.room.id, // 🆕 Send chat room ID
          'isHistory': 'false', // 🆕 any extra param
          'maxDuration': '0',
        };
        if (me?.userType == "User") {
          FirebaseChatCore.instance
              .updateSeenByAstrologer(widget.room.id, false);
          FirebaseChatCore.instance.updateSeenByUser(widget.room.id, false);
        } else {
          FirebaseChatCore.instance
              .updateSeenByAstrologer(widget.room.id, false);
          FirebaseChatCore.instance
              .updateRoom(widget.room, lastMessageAstrologer: DateTime.now());
        }
        BlocProvider.of<ChatCubit>(context).sendNotifiation(
            token: otherUser?.metadata?["device_token"],
            title: "${otherUser?.firstName} sent you a message",
            body: "Image",
            param: param);
        BlocProvider.of<ChatCubit>(context).sendMessageToPanel(
            chatid: me!.userType == "User"
                ? "${otherUser?.id}${me!.userMobileNo}"
                : "${me!.userMobileNo}${otherUser?.id}",
            text: uri,
            userid: me!.userType == "User"
                ? me!.userId
                : otherUser?.metadata?["userId"],
            loginType: me!.userType ?? "User",
            astroId:
                "${me!.userType == "User" ? widget.astrologer?.id ?? "" : me!.userId ?? ""}");
        _setAttachmentUploading(false);
      } finally {
        _setAttachmentUploading(false);
      }
    }
  }

  void _handleMessageTap(BuildContext _, types.Message message) async {
    if (message is types.FileMessage) {
      var localPath = message.uri;

      if (message.uri.startsWith('http')) {
        try {
          final updatedMessage = message.copyWith(isLoading: true);
          FirebaseChatCore.instance.updateMessage(
            updatedMessage,
            widget.room.id,
          );
          final client = http.Client();
          final request = await client.get(Uri.parse(message.uri));
          final bytes = request.bodyBytes;
          final documentsDir = (await getApplicationDocumentsDirectory()).path;
          localPath = '$documentsDir/${message.name}';

          if (!File(localPath).existsSync()) {
            final file = File(localPath);
            await file.writeAsBytes(bytes);
          }
        } finally {
          final updatedMessage = message.copyWith(isLoading: false);
          FirebaseChatCore.instance.updateMessage(
            updatedMessage,
            widget.room.id,
          );
        }
      }

      await OpenFilex.open(localPath);
    }
  }

  void _handlePreviewDataFetched(
    types.TextMessage message,
    types.PreviewData previewData,
  ) {
    final updatedMessage = message.copyWith(previewData: previewData);

    FirebaseChatCore.instance.updateMessage(updatedMessage, widget.room.id);
  }

  void _handleSendPressed(types.PartialText message) async {
    FirebaseChatCore.instance
        .sendMessage(message, widget.room.id, authorId: me?.userMobileNo);

    final param = {
      'user_id': me!.userId,
      'name': me!.userName,
      'phone': me!.userMobileNo,
      'user_type': me!.userType,
      'device_token': me!.deviceToken
    };

    BlocProvider.of<ChatCubit>(context).sendNotifiation(
        token: otherUser?.metadata?["device_token"],
        title: "${otherUser?.firstName} sent you a message",
        body: message.text,
        param: param);
    if (me?.userType != "User") {
      FirebaseChatCore.instance.updateSeenByAstrologer(widget.room.id, false);
      FirebaseChatCore.instance
          .updateRoom(widget.room, lastMessageAstrologer: DateTime.now());
    } else {
      FirebaseChatCore.instance.updateSeenByAstrologer(widget.room.id, false);
      FirebaseChatCore.instance.updateSeenByUser(widget.room.id, false);
    }
    String id = await FirebaseChatCore.instance.getUserId(otherUser?.id ?? "");
    BlocProvider.of<ChatCubit>(context).sendMessageToPanel(
        chatid: me!.userType == "User"
            ? "${otherUser?.id}${me!.userMobileNo}"
            : "${me!.userMobileNo}${otherUser?.id}",
        text: message.text,
        userid: me!.userType == "User" ? me!.userId : id,
        loginType: me!.userType ?? "User",
        astroId:
            "${me!.userType == "User" ? widget.astrologer?.id ?? "" : me!.userId ?? ""}");
  }

  void _setAttachmentUploading(bool uploading) {
    setState(() {
      _isAttachmentUploading = uploading;
    });
  }
}
