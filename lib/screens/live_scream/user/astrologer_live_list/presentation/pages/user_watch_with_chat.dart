import 'package:agora_rtc_engine/rtc_engine.dart';
import 'package:agora_rtc_engine/rtc_remote_view.dart' as RtcRemoteView;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sjdvs/chat2/config/utils/agora_config.dart' as config;
import 'package:sjdvs/chat2/features/home/presentation/pages/payment_screen.dart';
import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/data/user_live_repository.dart';
import 'package:sjdvs/screens/live_scream/widget/like_animation_custom_widget.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/images.dart';

const appId = "9e3d2779cb8f4d86873103a29b90f563";
String token = "";

class UserWatchWithChat extends StatefulWidget {
  final String channelName;
  final String userId;
  final String astroId;
  final String astrologerName;
  final String astrologerImage;
  final String userName;
  final String? userImage;

  const UserWatchWithChat({
    super.key,
    required this.channelName,
    required this.userId,
    required this.userName,
    this.userImage,
    required this.astroId,
    required this.astrologerName,
    required this.astrologerImage,
  });

  @override
  State<UserWatchWithChat> createState() => _UserWatchWithChatState();
}

class GiftItem {
  final String image;
  final String title;
  final int price;

  GiftItem({required this.image, required this.title, required this.price});
}

class _UserWatchWithChatState extends State<UserWatchWithChat>
    with WidgetsBindingObserver {
  late RtcEngine _engine;
  int? _remoteUid;
  bool _joined = false;
  bool _isLoading = true;
  bool _showChat = false;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final TextEditingController _msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initFirebaseAndAgora();
  }

  static final List<GiftItem> gifts = [
    GiftItem(image: Images.heart, title: "Heart", price: 11),
    GiftItem(image: Images.rose, title: "Rose", price: 21),
    GiftItem(image: Images.chocklates, title: "Chocolate", price: 101),
    GiftItem(image: Images.sweet, title: "Sweet", price: 501),
    GiftItem(image: Images.gift, title: "Gift", price: 1100),
    GiftItem(image: Images.gemstone, title: "Gemstone", price: 5100),
  ];

  int? selectedGiftIndex;
  bool isSendingGift = false;

  void showGiftBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.55,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(26),
                  topRight: Radius.circular(26),
                ),
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),

                  const Text(
                    "Dakshina",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: gifts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.75,
                      ),
                      itemBuilder: (context, index) {
                        final item = gifts[index];

                        return InkWell(
                          onTap: () {
                            // IMPORTANT — BottomSheet UI update
                            setModalState(() {
                              selectedGiftIndex = index;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white.withOpacity(0.1),
                                    border: selectedGiftIndex == index
                                        ? Border.all(
                                            color: AppColors.appThemColorColor,
                                            width: 2)
                                        : null,
                                  ),
                                  child: Image.asset(
                                    item.image,
                                    height: 48,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(item.title,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 14)),
                                Text("₹${item.price}",
                                    style: const TextStyle(
                                        color: Colors.white70, fontSize: 12)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // SEND / RECHARGE BUTTONS
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                                context, PaymentScreen.routeName);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              "Recharge",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () async {
                            if (selectedGiftIndex == null) {
                              Fluttertoast.showToast(
                                  msg: "Please select a gift");
                              return;
                            }

                            setModalState(() {
                              isSendingGift = true;
                            });

                            final gift = gifts[selectedGiftIndex!];

                            bool success = await UserLiveRepository().sendGift(
                              userId: widget.userId,
                              astrologerId: widget.astroId,
                              amount: gift.price,
                              talkTime: 0,
                              giftName: gift.title,
                            );

                            setModalState(() {
                              isSendingGift = false;
                            });

                            // Close bottom sheet FIRST
                            if (context.mounted) Navigator.pop(context);

                            // Show toast AFTER closing bottom sheet
                            if (success) {
                              Fluttertoast.showToast(
                                  msg: "${gift.title} Sent Successfully 🎁",
                                  gravity: ToastGravity.BOTTOM);
                            } else {
                              Fluttertoast.showToast(
                                  msg: "Failed to send gift",
                                  gravity: ToastGravity.BOTTOM);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 22, vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: isSendingGift
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  )
                                : const Text(
                                    "Send",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _initFirebaseAndAgora() async {
    await Firebase.initializeApp();
    await _initAgora();
  }

  Future<void> _initAgora() async {
    await [Permission.camera, Permission.microphone].request();
    token = config.getAgoratoken(widget.channelName);
    _engine = await RtcEngine.create(appId);

    _engine.setEventHandler(RtcEngineEventHandler(
      joinChannelSuccess: (_, __, ___) async {
        setState(() {
          _joined = true;
          _isLoading = false;
        });

        //
        await _firestore
            .collection('channels')
            .doc(widget.channelName)
            .collection('joinedUsers')
            .doc(widget.userId)
            .set({
          'userId': widget.userId,
          'userName': widget.userName,
          'userImage': widget.userImage ?? '',
          'joinedAt': FieldValue.serverTimestamp(),
        });
      },
      userJoined: (uid, _) => setState(() => _remoteUid = uid),
      userOffline: (_, __) => setState(() => _remoteUid = null),
    ));

    await _engine.enableVideo();
    await _engine.setChannelProfile(ChannelProfile.LiveBroadcasting);
    await _engine.setClientRole(ClientRole.Audience);
    await _engine.joinChannel(token, widget.channelName, null, 0);
  }

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final msg = {
      'senderId': widget.userId,
      'senderName': widget.userName,
      'senderImage': widget.userImage ?? '', // 👈 Add this line
      'message': text.trim(),
      'timestamp': FieldValue.serverTimestamp(),
    };

    await _firestore
        .collection('channels')
        .doc(widget.channelName)
        .collection('messages')
        .add(msg);

    _msgController.clear();
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  void dispose() {
    //
    _firestore
        .collection('channels')
        .doc(widget.channelName)
        .collection('joinedUsers')
        .doc(widget.userId)
        .delete();
    //

    _msgController.dispose();
    _scrollController.dispose();
    _engine.leaveChannel();
    _engine.destroy();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // final GlobalKey<LiveLikeAnimationState> _likeAnimationKey =  GlobalKey<LiveLikeAnimationState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /////     -----
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 60,
              width: 60,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundImage: NetworkImage(widget.astrologerImage),
                ),
              ),
            ),
            Text(widget.astrologerName,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.red,
                )),
            //  Text(
            //   'Viewers: $_userCount | Comments: $_commentCount',
            //   style: const TextStyle(fontSize: 12, color: Colors.grey),
            // ),
          ],
        ),
        backgroundColor: AppColors.white,
        actions: [
          if (_joined)
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios_sharp),
              color: Colors.red,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
        ],
      ),
      body: Stack(
        children: [
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _remoteUid != null
                  ? RtcRemoteView.SurfaceView(
                      uid: _remoteUid!, channelId: widget.channelName)
                  : const Center(child: Text('Waiting for astrologer...')),
          const SizedBox(),

          Positioned(
            right: 16,
            bottom: 106,
            child: IconButton(
              icon: Icon(Icons.card_giftcard, color: Colors.white, size: 32),
              onPressed: () {
                showGiftBottomSheet(context);
              },
            ),
          ),
          // Positioned.fill(
          //     child: Image.network(
          //   widget.astrologerImage,
          //   height: MediaQuery.of(context).size.height,
          //   width: MediaQuery.of(context).size.width,
          //   fit: BoxFit.cover,
          // )),
          // Floating chat button

          // Positioned(
          //   right: 30,
          //   bottom: 100,
          //   child: LiveLikeAnimation(key: _likeAnimationKey),
          // ),
          if (!_showChat)
            Positioned(
              right: 16,
              bottom: 16,
              child: FloatingActionButton(
                backgroundColor: AppColors.appThemColorColor,
                onPressed: () {
                  setState(() => _showChat = true);
                  _scrollToBottom();
                },
                child: const Icon(Icons.chat, color: Colors.white),
              ),
            ),
          // Chat panel
          if (_showChat)
            Align(
              alignment: Alignment.bottomCenter,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: MediaQuery.of(context).size.height * 0.9,
                  decoration: BoxDecoration(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  child: Stack(
                    children: [
                      SafeArea(
                        child: Column(
                          children: [
                            // const Divider(),
                            Expanded(child: _messagesList()),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.2),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: TextField(
                                        controller: _msgController,
                                        textInputAction: TextInputAction.send,
                                        onSubmitted: _sendMessage,
                                        maxLines: 3,
                                        minLines: 1,
                                        // onEditingComplete: () {
                                        //   _sendMessage(_msgController.text);
                                        // },
                                        onChanged: (value) {
                                          if (_msgController.text.isEmpty) {
                                            setState(() {});
                                          }
                                          if (_msgController.text.length == 1) {
                                            setState(() {});
                                          }
                                        },
                                        decoration: InputDecoration(
                                            hintText: 'Type a message...',
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 10),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              // borderSide: BorderSide(
                                              //     width: 1,
                                              //     style: BorderStyle.none,
                                              //     color: AppColors.appThemColorColor),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              borderSide: BorderSide(
                                                  width: 1,
                                                  style: BorderStyle.solid,
                                                  color: AppColors
                                                      .appThemColorColor
                                                      .withOpacity(.3)),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              borderSide: BorderSide(
                                                  width: 1,
                                                  style: BorderStyle.none,
                                                  color: AppColors
                                                      .appThemColorColor
                                                      .withOpacity(.3)),
                                            )),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 8),
                                  const SizedBox(width: 8),
                                  _msgController.text.isNotEmpty
                                      ? Container(
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  width: 1,
                                                  color: AppColors
                                                      .appThemColorColor),
                                              color:
                                                  AppColors.appThemColorColor),
                                          child: IconButton(
                                            icon: const Icon(Icons.send,
                                                color: AppColors.white),
                                            onPressed: () => _sendMessage(
                                                _msgController.text),
                                          ),
                                        )
                                      : SizedBox()
                                  // SizedBox(
                                  //     height: 40,
                                  //     width: 40,
                                  //     child: LiveLikeAnimation(
                                  //         key: _likeAnimationKey)
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 20,
                        right: 10,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(15),
                          onTap: () => setState(() => _showChat = false),
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: AppColors.grey.withOpacity(.2),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Icon(Icons.close),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _messagesList() {
    final col = _firestore
        .collection('channels')
        .doc(widget.channelName)
        .collection('messages')
        .orderBy('timestamp', descending: false);

    return StreamBuilder(
      stream: col.snapshots(),
      builder: (context, snap) {
        if (!snap.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final docs = snap.data!.docs;

        // 👇 whenever new data (message) comes, scroll to bottom
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToBottom();
        });
        return ListView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.all(8),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data();
            final isMe = data['senderId'] == widget.userId;

            return Align(
              alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
              child: Row(
                // mainAxisAlignment:
                //     isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // if (!isMe) ...[
                  //   CircleAvatar(
                  //     radius: 16,
                  //     backgroundImage: (data['senderImage'] != null &&
                  //             data['senderImage'].toString().isNotEmpty)
                  //         ? NetworkImage(data['senderImage'])
                  //         :
                  //         // const AssetImage(Images.defaultUser)
                  //         const AssetImage('assets/jyotisham/default_user.png')
                  //             as ImageProvider,
                  //   ),
                  //   const SizedBox(width: 6),
                  // ],
                  Flexible(
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        // color:
                        //     isMe ? Colors.purple.shade100 : Colors.grey.shade200,
                        // color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        // crossAxisAlignment: isMe
                        //     ? CrossAxisAlignment.end
                        //     : CrossAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircleAvatar(
                                radius: 16,
                                backgroundImage: (data['senderImage'] != null &&
                                        data['senderImage']
                                            .toString()
                                            .isNotEmpty)
                                    ? NetworkImage(data['senderImage'])
                                    :
                                    // const AssetImage(Images.defaultUser)
                                    const AssetImage(
                                            'assets/jyotisham/default_user.png')
                                        as ImageProvider,
                              ),
                              const SizedBox(width: 10),
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      data['senderName'] ?? '',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                          color: AppColors.white),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      data['message'] ?? '',
                                      style: const TextStyle(
                                          color: AppColors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
