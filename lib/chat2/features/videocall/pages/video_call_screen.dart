import 'dart:async';
import 'dart:convert';
import 'package:agora_rtc_engine/rtc_engine.dart';
import 'package:dio/dio.dart';
import 'package:agora_rtc_engine/rtc_local_view.dart' as RtcLocalView;
import 'package:agora_rtc_engine/rtc_remote_view.dart' as RtcRemoteView;
import 'package:flutter/foundation.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:just_audio/just_audio.dart';

import 'package:sjdvs/chat2/auth/data/models/user_model.dart';
import 'package:sjdvs/chat2/features/chat/data/models/balance_deduct.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_home.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sjdvs/chat2/config/services/api_client.dart';
import 'package:sjdvs/chat2/config/utils/agora_config.dart' as config;
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';

/// JoinChannelAudio Example
class JoinChannelAudio extends StatefulWidget {
  final String channelName;
  final String agoraToken;
  final bool isReceiverScreen;
  final int maxDuration;
  final AstrologerEntity? astrologer;

  static const String routeName = "video-call";

  const JoinChannelAudio({
    Key? key,
    required this.isReceiverScreen,
    required this.maxDuration,
    this.astrologer,
    required this.channelName,
    required this.agoraToken,
  }) : super(key: key);

  @override
  _JoinChannelAudioState createState() => _JoinChannelAudioState();
}

class _JoinChannelAudioState extends State<JoinChannelAudio>
    with WidgetsBindingObserver {
  late AudioPlayer player;
  late final RtcEngine _engine;
  Timer? joinTimeoutTimer;
  Timer? timer;
  final userBox = UserEntityDataSource();
  UserEntity? me;
  int remoteUid = 0;
  bool isJoined = false;
  bool isRemoteJoined = false;
  bool openMicrophone = true;
  bool cameraOn = true;
  bool isFrontCamera = true;
  bool enableSpeakerphone =
      false; // Set to false initially to avoid speakerphone by default
  ValueNotifier<int> talkTime = ValueNotifier(0);
  ValueNotifier<bool> runTimer = ValueNotifier(false);
  ValueNotifier<bool?> iUser = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
    if (widget.isReceiverScreen) {
      cons.Constants.box.remove("isBackground");
      cons.Constants.box.remove("agoratoken");
      cons.Constants.box.remove("channleName");
    }
    player = AudioPlayer();
    WidgetsBinding.instance.addObserver(this);
    _initialize();
  }

  Future<void> _initialize() async {
    await initBox();
    await _initEngine();
  }

  Future<void> initBox() async {
    await userBox.init();
    me = userBox.getUserEntity();
    me = await me?.fetchMetaData();
    iUser.value = me == null ? null : me!.userType == "User";
  }

  @override
  void dispose() {
    FlutterCallkitIncoming.endAllCalls();
    timer?.cancel();
    _engine.destroy();
    player.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void timeHandler() {
    if (runTimer.value) {
      timer ??= Timer.periodic(const Duration(seconds: 1), (timer) {
        if (widget.isReceiverScreen || talkTime.value < widget.maxDuration) {
          talkTime.value++;
        } else {
          _endCall();
        }
      });
    }
  }

  Future<void> callApi() async {
    var headers = {
      'Authorization': 'Bearer ${cons.Constants.box.read("access_token")}'
    };

    var request = http.MultipartRequest(
        'POST', Uri.parse('${Constants.baseUrl}call_record'))
      ..fields.addAll({
        'caller_id': '${me?.userId}',
        'caller_name': '${me?.userName}',
        'callee_id': '${widget.astrologer?.id}',
        'callee_name': '${widget.astrologer?.name}'
      })
      ..headers.addAll(headers);

    try {
      var response = await request.send();
      var responseString = await response.stream.bytesToString();
    } catch (e) {}
  }

  Future<void> deductBalance() async {
    if (talkTime.value > 0) {
      final api = API();

      var amount1 = "0";
      var amount2 = ((double.parse(widget.astrologer?.callPrice ?? "0") / 60) *
              talkTime.value)
          .toStringAsFixed(2);
      var data = {
        "user_id": "${me?.userId}",
        "communication_amount":
            "${cons.Constants.box.read("videoCallTimer") == 0 ? amount2 :cons.Constants.box.read("first_video_call") == 1 ? amount2 : amount1}",
        "communication_time": "${talkTime.value}",
        "astrologer_id": "${widget.astrologer?.id}",
        'communication_type': 'Video-Call',
      };

      FormData formData = FormData.fromMap({
        "user_id": "${me?.userId}",
        "communication_amount":
            "${cons.Constants.box.read("videoCallTimer") == 0 ? amount2 : cons.Constants.box.read("first_video_call") == 1 ? amount2 : amount1}",
        "communication_time": "${talkTime.value}",
        "astrologer_id": "${widget.astrologer?.id}",
        'communication_type': 'Video-Call',
      });
      final response = await api.getDio.post(Constants.deductBallenceUrl,
          data: formData,
          options: Options(headers: {
            "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
          }));

      var result = deductedBalanceModelFromJson(jsonEncode(response.data));
      talkTime.value = 0;
      timer?.cancel();
      UserEntity updatedUser =
          me!.copyWith(walletBalace: result.data!.user!.myBallence.toString());
      await userBox.addUserEntity(updatedUser);
      me = userBox.getUserEntity();
      if (cons.Constants.box.read("first_video_call") == 0) {
        final response = await api.getDio.post(Constants.updateProfile,
            data: {
              'first_video_call': 1,
            },
            options: Options(headers: {
              "authorization":
                  "Bearer ${cons.Constants.box.read("access_token")}"
            }));
        final result = response.toString();
   
        var data6 = userModelFromJson(result);
    

        cons.Constants.box
            .write("first_video_call", data6.data!.firstVideoCall);
      }
    }
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  Future<void> _initEngine() async {
    await [Permission.microphone, Permission.camera].request();
    _engine = await RtcEngine.createWithContext(RtcEngineContext(config.appId));
    _engine.setEventHandler(RtcEngineEventHandler(
      userJoined: (uid, elapsed) {
        setState(() {
          remoteUid = uid;
          isRemoteJoined = true;
          runTimer.value = true;
          timeHandler();

          print("======isRemoteJoined=======$isRemoteJoined================");
        });
      },
      joinChannelSuccess: (channel, uid, elapsed) {
        setState(() {
          isJoined = true;
        });

        print("======isJoined=======$isJoined================");
        if (!widget.isReceiverScreen) {
          playSound(ConstantData.callerSound);
          joinTimeoutTimer = Timer(Duration(seconds: 30), () {
            if (!isRemoteJoined) {
              _leaveChannel();
              Fluttertoast.showToast(msg: "No Received Call BY Astrologer");
            }
          });
        }
      },
      leaveChannel: (stats) async {
        _handleLeaveChannel();
      },
      userOffline: (uid, reason) {
        _handleLeaveChannel();
      },
      connectionLost: () {
        _handleLeaveChannel();
      },
    ));

    await _engine.enableVideo();
    await _engine.startPreview();

    await _engine.setChannelProfile(ChannelProfile.LiveBroadcasting);
    await _engine.setClientRole(ClientRole.Broadcaster);
    await _engine.setEnableSpeakerphone(false);
    VideoEncoderConfiguration configuration = VideoEncoderConfiguration();
    configuration.dimensions = VideoDimensions(width: 1920, height: 1080);
    await _engine.setVideoEncoderConfiguration(configuration);
    await _joinChannel();
  }

  Future<void> _handleLeaveChannel() async {
    setState(() {
      isRemoteJoined = false;
      runTimer.value = false;
    });

    await FlutterCallkitIncoming.endAllCalls();

    if (widget.isReceiverScreen) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => AstrologerHomePage()),
        (route) => false,
      );
    } else {
      deductBalance();
      Navigator.pop(context);
    }

    playSound(ConstantData.callDisconnected);
    await _leaveChannel();
  }

  Future<void> _joinChannel() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      await Permission.microphone.request();
    }

    await _engine.joinChannel(widget.agoraToken, widget.channelName, null, 0);
  }

  Future<void> _leaveChannel() async {
    await FlutterCallkitIncoming.endAllCalls();
    await _engine.leaveChannel();
    setState(() {
      isJoined = false;
      isRemoteJoined = false;
      openMicrophone = true;
      enableSpeakerphone = false;
    });
  }

  Future<void> _endCall() async {
    await FlutterCallkitIncoming.endAllCalls();
    runTimer.value = false;
    await _leaveChannel();
    if (widget.isReceiverScreen) {
    } else {
      deductBalance();
      Fluttertoast.showToast(
          msg: "YOUR BALANCE IS OVER! PLEASE RECHARGE TO CALL");
      Navigator.pop(context);
    }
  }

  void _switchCamera() {
    setState(() {
      isFrontCamera = !isFrontCamera;
    });
    _engine.switchCamera();
  }

  void _toggleCamera() async {
    setState(() {
      cameraOn = !cameraOn;
    });
    _engine.muteLocalVideoStream(!cameraOn);
  }

  void playSound(String soundPath) {
    player.setAsset(soundPath);
    player.play();
  }

  // Render local video
  // Widget _renderLocalVideo() {
  //   if (isJoined && cameraOn) {
  //     return const RtcLocalView.SurfaceView();
  //   } else {
  //     return const Center(child: Text('Local video is not active.'));
  //   }
  // }

  // // Render remote video
  // Widget _renderRemoteVideo() {
  //   if (isRemoteJoined) {
  //     return RtcRemoteView.SurfaceView(
  //       uid: remoteUid,
  //       channelId: widget.channelName,
  //     );
  //   } else {
  //     return Center(
  //         child: Text(
  //       'Waiting for ${widget.astrologer!.name} to join.',
  //       style: AppTextStyle.headingStyle.copyWith(color: Colors.white),
  //     ));
  //   }
  // }

  // Render local video
  Widget _renderLocalVideo() {
    if (isJoined && cameraOn) {
      return const RtcLocalView.SurfaceView();
    } else {
      return const Center(child: CircularProgressIndicator());
    }
  }

  // Render remote video
  Widget _renderRemoteVideo() {
    if (isRemoteJoined) {
      return RtcRemoteView.SurfaceView(
        uid: remoteUid,
        channelId: widget.channelName,
      );
    } else {
      return const Center(
        child: Text(
          'Waiting for a remote user to join...',
          textAlign: TextAlign.center,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: Text(
          'Video Call',
          style: AppTextStyle.headingStyle,
        ),
        actions: [
          IconButton(
            icon: Icon(cameraOn ? Icons.videocam : Icons.videocam_off),
            onPressed: _toggleCamera,
          ),
          IconButton(
            icon: Icon(enableSpeakerphone ? Icons.volume_up : Icons.volume_off),
            onPressed: () {
              setState(() {
                enableSpeakerphone = !enableSpeakerphone;
              });
              _engine.setEnableSpeakerphone(enableSpeakerphone);
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Center(child: _renderRemoteVideo()),
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              width: 120,
              height: 160,
              margin: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: _renderLocalVideo(),
              ),
            ),
          ),
          Positioned(
            top: 16,
            right: 16,
            child: ValueListenableBuilder(
              valueListenable: talkTime,
              builder: (context, int value, child) {
                return Chip(
                  label: Text(
                    _formatTime(value),
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.blueAccent,
                );
              },
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _switchCamera,
                  child: const Icon(Icons.switch_camera),
                ),
                ElevatedButton(
                  onPressed: _endCall,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Icon(Icons.call_end),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}
