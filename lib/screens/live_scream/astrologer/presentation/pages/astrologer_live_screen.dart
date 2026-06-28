// Path: lib/screens/live_scream/astrologer/presentation/pages/astrologer_live_screen.dart
import 'package:agora_rtc_engine/rtc_engine.dart';
import 'package:agora_rtc_engine/rtc_local_view.dart' as RtcLocalView;
import 'package:agora_rtc_engine/rtc_remote_view.dart' as RtcRemoteView;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/chat2/config/utils/agora_config.dart' as config;
import 'package:sjdvs/screens/live_scream/astrologer/presentation/provider/astrologer_live_provider.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/images.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

const appId = "9e3d2779cb8f4d86873103a29b90f563";
String token = "";

class AstrologerLiveScreen extends StatefulWidget {
  final String astrologerId;
  final String astrologerName;
  final String astrologerImage;
  final String channelName;
  final String title;
  final String description;
  final String liveStreamId;
  final int id;

  const AstrologerLiveScreen(
      {super.key,
      required this.astrologerImage,
      required this.astrologerId,
      required this.astrologerName,
      required this.channelName,
      required this.title,
      required this.id,
      required this.description,
      required this.liveStreamId});

  @override
  State<AstrologerLiveScreen> createState() => _AstrologerLiveScreenState();
}

class _AstrologerLiveScreenState extends State<AstrologerLiveScreen> {
  late RtcEngine _engine;
  bool _joined = false;
  int? _remoteUid;
  bool _localVideoMuted = false;
  bool _localAudioMuted = false;
  bool _showChat = false;

  final TextEditingController _msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  int _userCount = 0; // Tracks users joined via Agora
  int _commentCount = 0; // Tracks total comments

  static const List<String> giftImages = [
    Images.chocklates,
    Images.gift,
    Images.gemstone,
    Images.heart,
    Images.rose,
    Images.sweet,
  ];

  @override
  void initState() {
    super.initState();
    // _addDummyUsersForTesting();
    // sendDummyMessagesToFirestore();
    _initFirebaseAndAgora();
    // Initialize comment count listener
    _firestore
        .collection('channels')
        .doc(widget.channelName)
        .collection('messages')
        .snapshots()
        .listen((snapshot) {
      if (mounted) {
        setState(() {
          _commentCount = snapshot.docs.length;
        });
      }
    });
  }

  Future<void> _initFirebaseAndAgora() async {
    await Firebase.initializeApp();
    await initAgora();
  }

  Future<void> initAgora() async {
    try {
      token = config.getAgoratoken(widget.channelName);
    } catch (e) {
      token = "";
    }

    await [Permission.microphone, Permission.camera].request();
    _engine = await RtcEngine.create(appId);

    _engine.setEventHandler(RtcEngineEventHandler(
      joinChannelSuccess: (String channel, int uid, int elapsed) {
        setState(() => _joined = true);
        print("Joined channel: $channel, uid: $uid");
        // Initial user is the broadcaster (astrologer)
        _userCount = 1;
      },
      userJoined: (int uid, int elapsed) {
        setState(() {
          _remoteUid = uid;
          _userCount++;
        });
      },
      userOffline: (int uid, UserOfflineReason reason) {
        setState(() {
          _remoteUid = null;
          // Note: In a real app, 'userCount' should track all joined viewers,
          // not just the 'remoteUid' which is often the last user who joined.
          // For simplicity here, we use a basic counter.
          // A proper solution would maintain a Set of unique UIDs.
          _userCount = (_userCount > 0 ? _userCount - 1 : 0);
        });
      },
      error: (err) {
        print("RTC Error: $err");
      },
    ));

    await _engine.enableVideo();
    await _engine.setChannelProfile(ChannelProfile.LiveBroadcasting);
    await _engine.setClientRole(ClientRole.Broadcaster);
    await _engine.joinChannel(token, widget.channelName, null, 0);
  }

  Future<void> _leaveChannel() async {
    final provider =
        Provider.of<AstrologerLiveProvider>(context, listen: false);

    await provider.updateLiveStreamStatus(
        title: widget.title,
        description: widget.description,
        status: 0,
        astrologerId: widget.astrologerId,
        userCounts: _userCount,
        userCommentsCount: _commentCount,
        id: widget.id);

    await _deleteChatMessages();

    // 3. Leave Agora channel
    await _engine.leaveChannel();
    setState(() {
      _joined = false;
      _remoteUid = null;
    });

    // 4. Pop the screen
    if (mounted) Navigator.of(context).pop();
  }

  void _toggleLocalVideo() {
    setState(() => _localVideoMuted = !_localVideoMuted);
    _engine.muteLocalVideoStream(_localVideoMuted);
  }

  void _toggleLocalAudio() {
    setState(() => _localAudioMuted = !_localAudioMuted);
    _engine.muteLocalAudioStream(_localAudioMuted);
  }

  Future<void> _sendMessageAsAstrologer(String text) async {
    if (text.trim().isEmpty) return;
    final msg = {
      'senderId': widget.astrologerId,
      'senderName': widget.astrologerName,
      'message': text.trim(),
      'timestamp': FieldValue.serverTimestamp(),
      'role': 'astrologer',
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
    Future.delayed(const Duration(milliseconds: 150), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _msgController.dispose();
    _scrollController.dispose();
    try {
      // Ensure the engine is destroyed if the screen is disposed without calling _leaveChannel
      if (_joined) {
        _engine.leaveChannel();
        _engine.destroy();
      }
    } catch (_) {}
    super.dispose();
  }

  Future<void> _deleteChatMessages() async {
    try {
      final messagesRef = _firestore
          .collection('channels')
          .doc(widget.channelName)
          .collection('messages');

      final snapshots = await messagesRef.get();

      // Use batch delete to remove all docs
      WriteBatch batch = _firestore.batch();

      for (var doc in snapshots.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();
      debugPrint("✅ All chat messages deleted for ${widget.channelName}");
    } catch (e) {
      debugPrint("❌ Error deleting chat messages: $e");
    }
  }

  Future<void> sendDummyMessagesToFirestore() async {
    final dummyMessages = getDummyMessages();

    final messagesRef = _firestore
        .collection('channels')
        .doc(widget.channelName)
        .collection('messages');

    for (var msg in dummyMessages) {
      await messagesRef.add({
        "senderId": msg["senderId"],
        "senderName": msg["senderName"],
        "senderImage": msg["senderImage"],
        "message": msg["message"],
        "role": msg["role"],
        "timestamp": FieldValue.serverTimestamp(), // Firestore timestamp
      });
    }

    debugPrint("✅ Dummy messages added to Firestore!");
  }

  Widget _messagesList() {
    //  sendDummyMessagesToFirestore();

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
          padding: const EdgeInsets.only(bottom: 60, left: 8, right: 8, top: 8),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data();

            return Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Flexible(
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// PROFILE IMAGE
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundImage: (data['senderImage'] !=
                                              null &&
                                          data['senderImage']
                                              .toString()
                                              .isNotEmpty)
                                      ? NetworkImage(data['senderImage'])
                                      : const AssetImage(
                                              'assets/jyotisham/default_user.png')
                                          as ImageProvider,
                                ),
                              ),

                              const SizedBox(width: 10),

                              /// MESSAGE BUBBLE
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.black.withOpacity(.2),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    /// SENDER NAME
                                    Text(
                                      data['senderName'] ?? '',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 2),

                                    /// MESSAGE
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                              .7 -
                                          30,
                                      child: Text(
                                        data['message'] ?? '',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                        ),
                                      ),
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

  // Widget _messagesList() {
  //   final col = [
  //     {
  //       "senderName": "Rohan",
  //       "senderImage": "https://randomuser.me/api/portraits/men/32.jpg",
  //       "message": "Hey Vicky! What's up?",
  //     },
  //     {
  //       "senderName": "Vicky",
  //       "senderImage": "https://randomuser.me/api/portraits/men/75.jpg",
  //       "message": "Everything good bro 😎",
  //     },
  //     {
  //       "senderName": "Amit",
  //       "senderImage": "https://randomuser.me/api/portraits/men/11.jpg",
  //       "message": "Kal meeting hai 10 baje",
  //     },
  //     {
  //       "senderName": "Vicky",
  //       "senderImage": "https://randomuser.me/api/portraits/men/75.jpg",
  //       "message": "Sure bro, ready 👍",
  //     },
  //     {
  //       "senderName": "Rohan",
  //       "senderImage": "https://randomuser.me/api/portraits/men/32.jpg",
  //       "message": "Chalo fir milte hai 👋 ujdhfsuuuuuuuuuuuuuuuuuuuuu fuhsd fuhdfsgfi agfywgyfgwueyg sg sygfyuegyrgergegygd gfydgygdysgfywegygfye yfgyegyf  geygey          rgyegr",
  //     }
  //   ];

  //   // scroll bottom
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     _scrollToBottom();
  //   });

  //   return ListView.builder(
  //     controller: _scrollController,
  //     padding: const EdgeInsets.only(
  //       bottom: 60,
  //       left: 8,
  //       right: 8,
  //       top: 8,
  //     ),
  //     itemCount: col.length,
  //     itemBuilder: (context, index) {
  //       final data = col[index];

  //       return Align(
  //         alignment: Alignment.centerRight,
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.start,
  //           children: [
  //             Flexible(
  //               child: Container(
  //                 margin: const EdgeInsets.symmetric(vertical: 4),
  //                 padding:
  //                     const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
  //                 // decoration: BoxDecoration(
  //                 //   color: Colors.grey.shade200,
  //                 //   borderRadius: BorderRadius.circular(12),
  //                 // ),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     Row(
  //                       mainAxisSize: MainAxisSize.min,
  //                       mainAxisAlignment: MainAxisAlignment.start,
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         Padding(
  //                           padding: const EdgeInsets.only(top: 8),
  //                           child: CircleAvatar(
  //                             radius: 16,
  //                             backgroundImage: data['senderImage'] != null
  //                                 ? NetworkImage(data['senderImage'].toString())
  //                                 : const AssetImage(
  //                                         'assets/jyotisham/default_user.png')
  //                                     as ImageProvider,
  //                           ),
  //                         ),
  //                         const SizedBox(width: 10),
  //                         Container(
  //                           padding: EdgeInsets.all(10),
  //                           decoration: BoxDecoration(
  //                             borderRadius: BorderRadius.circular(12),
  //                             color: AppColors.black.withOpacity(.2)
  //                           ),
  //                           child: Column(
  //                             crossAxisAlignment: CrossAxisAlignment.start,
  //                             children: [
  //                               Text(
  //                                 data['senderName'] ?? '',
  //                                 style: const TextStyle(
  //                                     fontWeight: FontWeight.bold,
  //                                     fontSize: 12,
  //                                     color: AppColors.white),
  //                               ),
  //                               const SizedBox(height: 2),
  //                               SizedBox(
  //                                 width: MediaQuery.of(context).size.width*.7-30,
  //                                 child: Text(
  //                                   data['message'] ?? '',
  //                                   style: const TextStyle(
  //                                       fontSize: 14, color: AppColors.white),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  bool _isJoinedListShown = false;
  Widget _joinedUsersList() {
    // NOTE: we use _isJoinedListShown (state field) and setState()
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('channels')
          .doc(widget.channelName)
          .collection('joinedUsers')
          .orderBy('joinedAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox();
        final allUsers = snapshot.data!.docs;

        return LayoutBuilder(
          builder: (context, constraints) {
            // limit to a sensible maximum height (use available constraints)
            final maxAvailable = constraints.maxHeight == double.infinity
                ? MediaQuery.of(context).size.height * 0.7
                : constraints.maxHeight;
            final targetHeight =
                _isJoinedListShown ? (maxAvailable * 0.95) : 0.0;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header row with toggle
                GestureDetector(
                  onTap: () => setState(() {
                    _isJoinedListShown = !_isJoinedListShown;
                    _showChat = false;
                  }),
                  child: Row(
                    children: [
                      const Icon(Icons.people, color: Colors.white, size: 20),
                      const SizedBox(width: 5),
                      Text(
                        '${allUsers.length} Live Viewers',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        _isJoinedListShown
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.white70,
                        size: 18,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      height: targetHeight,
                      child: targetHeight <= 0.0
                          ? const SizedBox.shrink()
                          : Container(
                              width: MediaQuery.of(context).size.width * .8,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              // color: Colors.black.withOpacity(.15),
                              child: ListView.builder(
                                itemCount: allUsers.length,
                                physics: const BouncingScrollPhysics(),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                itemBuilder: (context, index) {
                                  final data = allUsers[index].data()
                                      as Map<String, dynamic>;

                                  return Container(
                                    // color: Colors.white.withOpacity(0.08),
                                    color: Colors.transparent,
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 6),
                                    // shape: RoundedRectangleBorder(
                                    //   borderRadius: BorderRadius.circular(12),
                                    // ),
                                    child: ListTile(
                                      leading: GestureDetector(
                                        onTap: () => _showProfilePopup(
                                            context, data['userImage']),
                                        child: Hero(
                                          tag: data['userImage'] ??
                                              'user_$index',
                                          child: CircleAvatar(
                                            radius: 18,
                                            backgroundImage: (data[
                                                            'userImage'] !=
                                                        null &&
                                                    data['userImage']
                                                        .toString()
                                                        .isNotEmpty)
                                                ? NetworkImage(
                                                    data['userImage'])
                                                : const AssetImage(
                                                        'assets/jyotisham/default_user.png')
                                                    as ImageProvider,
                                          ),
                                        ),
                                      ),
                                      title: Text(
                                        data['userName'] ?? 'Unknown',
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 14),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showProfilePopup(BuildContext context, String? imageUrl) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: Hero(
            tag: imageUrl ?? 'default_image',
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white24),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: imageUrl != null && imageUrl.isNotEmpty
                      ? Image.network(imageUrl, fit: BoxFit.cover)
                      : Image.asset('assets/jyotisham/default_user.png',
                          fit: BoxFit.cover),
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return ScaleTransition(
          scale: CurvedAnimation(
            parent: anim1,
            curve: Curves.easeOutBack,
          ),
          child: FadeTransition(
            opacity: anim1,
            child: child,
          ),
        );
      },
    );
  }

  Future<void> _addDummyUsersForTesting() async {
    final usersRef = FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelName)
        .collection('joinedUsers');

    final dummyUsers = [
      {
        'userId': 'u1',
        'userName': 'Aman',
        'userImage': 'https://randomuser.me/api/portraits/men/1.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
      {
        'userId': 'u2',
        'userName': 'Sakshi',
        'userImage': 'https://randomuser.me/api/portraits/women/2.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
      {
        'userId': 'u3',
        'userName': 'Vicky',
        'userImage': 'https://randomuser.me/api/portraits/men/3.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
      {
        'userId': 'u4',
        'userName': 'Priya',
        'userImage': 'https://randomuser.me/api/portraits/women/4.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
      {
        'userId': 'u5',
        'userName': 'Rahul',
        'userImage': 'https://randomuser.me/api/portraits/men/5.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
      {
        'userId': 'u6',
        'userName': 'Anjali',
        'userImage': 'https://randomuser.me/api/portraits/women/6.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
      {
        'userId': 'u7',
        'userName': 'Mohit',
        'userImage': 'https://randomuser.me/api/portraits/men/7.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
      {
        'userId': 'u8',
        'userName': 'Neha',
        'userImage': 'https://randomuser.me/api/portraits/women/8.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
      {
        'userId': 'u9',
        'userName': 'Rohit',
        'userImage': 'https://randomuser.me/api/portraits/men/9.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
      {
        'userId': 'u10',
        'userName': 'Sneha',
        'userImage': 'https://randomuser.me/api/portraits/women/10.jpg',
        'joinedAt': FieldValue.serverTimestamp(),
      },
    ];

    // Add all dummy users to Firestore
    for (var user in dummyUsers) {
      await usersRef.doc(user['userId'] as String).set(user);
    }

    debugPrint("✅ Dummy users added successfully for testing!");
  }

  List<Map<String, dynamic>> getDummyMessages() {
    return [
      {
        "senderId": "u1",
        "senderName": "Rohan",
        "senderImage": "https://randomuser.me/api/portraits/men/32.jpg",
        "message": "Hey Vicky! What's up?",
        "timestamp": DateTime.now().subtract(const Duration(minutes: 5)),
        "role": "user",
      },
      {
        "senderId": "u2",
        "senderName": "Vicky",
        "senderImage": "https://randomuser.me/api/portraits/men/75.jpg",
        "message": "Everything good bro 😎",
        "timestamp": DateTime.now().subtract(const Duration(minutes: 4)),
        "role": "user",
      },
      {
        "senderId": "u3",
        "senderName": "Amit",
        "senderImage": "https://randomuser.me/api/portraits/men/11.jpg",
        "message": "Kal meeting hai 10 baje",
        "timestamp": DateTime.now().subtract(const Duration(minutes: 3)),
        "role": "user",
      },
      {
        "senderId": "u2",
        "senderName": "Vicky",
        "senderImage": "https://randomuser.me/api/portraits/men/75.jpg",
        "message": "Sure bro, ready 👍",
        "timestamp": DateTime.now().subtract(const Duration(minutes: 2)),
        "role": "user",
      },
      {
        "senderId": "u1",
        "senderName": "Rohan",
        "senderImage": "https://randomuser.me/api/portraits/men/32.jpg",
        "message":
            "Chalo fir milte hai 👋 ujdhfsuuuuuuuuuuuuuuuuuuuuu fuhsd fuhdfsgfi agfywgyfgwueyg sg sygfyuegyrgergegygd gfydgygdysgfywegygfye yfgyegyf geygey rgyegr",
        "timestamp": DateTime.now().subtract(const Duration(minutes: 1)),
        "role": "user",
      },
    ];
  }

  Future<bool> _onWillPop() async {
    final shouldLeave = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("End Live Stream?"),
        content: const Text(
            "Are you sure you want to end this live session? This action is final."),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            child: const Text(
              "End Stream",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
    if (shouldLeave == true) {
      await _leaveChannel();
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: _onWillPop,
      child: CustomSafeArea(
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(70),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                  )
                ],
              ),
              child: Row(
                children: [
                  // Profile Image
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(widget.astrologerImage ?? ''),
                  ),

                  const SizedBox(width: 10),

                  // Name + viewers + live badge
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Name
                      Text(
                        widget.astrologerName,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 2),

                      // Live + viewers row (like your image)
                      Row(
                        children: [
                          // LIVE badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              "LIVE",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(width: 6),

                          // Viewers count icon + text
                          const Icon(Icons.remove_red_eye,
                              size: 14, color: Colors.black54),
                          const SizedBox(width: 3),
                          Text(
                            _userCount.toString(),
                            style: const TextStyle(
                                fontSize: 12, color: Colors.black87),
                          ),

                          const SizedBox(width: 10),

                          // Comments count icon + text
                          const Icon(Icons.people,
                              size: 14, color: Colors.black54),
                          const SizedBox(width: 3),
                          Text(
                            _commentCount.toString(),
                            style: const TextStyle(
                                fontSize: 12, color: Colors.black87),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Follow button
                  // Container(
                  //   padding:
                  //       const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  //   decoration: BoxDecoration(
                  //     color: Colors.yellow.shade700,
                  //     borderRadius: BorderRadius.circular(6),
                  //   ),
                  //   child: const Text(
                  //     "Follow",
                  //     style: TextStyle(
                  //       color: Colors.black,
                  //       fontSize: 12,
                  //       fontWeight: FontWeight.bold,
                  //     ),
                  //   ),
                  // ),

                  const SizedBox(width: 10),

                  // Close button
                  GestureDetector(
                    onTap: () {
                      _onWillPop();
                    },
                    child: const CircleAvatar(
                      backgroundColor: AppColors.red,
                      radius: 14,
                      child:
                          Icon(Icons.call_end, size: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: Column(
            children: [
              Expanded(
                flex: 3,
                child: _joined
                    ? Stack(
                        children: [
                          const Positioned.fill(
                              child: RtcLocalView.SurfaceView()),
                          // Remote user view (if any)
                          if (_remoteUid != null)
                            Positioned(
                              top: 16,
                              right: 16,
                              width: 120,
                              height: 160,
                              child: RtcRemoteView.SurfaceView(
                                uid: _remoteUid!,
                                channelId: widget.channelName,
                              ),
                            ),
                          // Controls
                          Positioned(
                            top: 16,
                            right: 16,
                            child: Row(
                              children: [
                                IconButton(
                                  icon: Icon(_localVideoMuted
                                      ? Icons.videocam_off
                                      : Icons.videocam),
                                  color: _localVideoMuted
                                      ? Colors.red
                                      : Colors.white,
                                  onPressed: _toggleLocalVideo,
                                ),
                                IconButton(
                                  icon: Icon(_localAudioMuted
                                      ? Icons.mic_off
                                      : Icons.mic),
                                  color: _localAudioMuted
                                      ? Colors.red
                                      : Colors.white,
                                  onPressed: _toggleLocalAudio,
                                ),
                              ],
                            ),
                          ),

                          // Chat panel toggle button
                          Positioned(
                            right: 16,
                            bottom: 16,
                            child: FloatingActionButton(
                              backgroundColor: AppColors.appThemColorColor,
                              onPressed: () {
                                setState(() {
                                  _isJoinedListShown = false;
                                  _showChat = !_showChat;
                                });
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
                                  Future.delayed(const Duration(seconds: 1),
                                      () {
                                    print('hitted');
                                    _scrollToBottom();
                                  });
                                });
                              },
                              child: Icon(
                                _showChat ? Icons.close : Icons.chat,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          Positioned(
                            left: 16,
                            top: 16,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: MediaQuery.of(context).size.width *
                                    0.45, // adjust as needed
                                maxHeight:
                                    MediaQuery.of(context).size.height * 0.75,
                              ),
                              child: _joinedUsersList(),
                            ),
                          ),

                          ///
                          if (_showChat)
                            Positioned(
                              top: MediaQuery.of(context).size.height * .1,
                              left: 10,
                              right: 10,
                              child: SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height * .7,
                                  child: _messagesList()),
                            ),
                          // Chat panel
                          if (_showChat && false)
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  height:
                                      MediaQuery.of(context).size.height * 0.45,
                                  decoration: BoxDecoration(
                                    // color: Colors.white,
                                    // border: Border.all(color: AppColors.grey),
                                    borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(16)),
                                  ),
                                  child: Stack(
                                    children: [
                                      Column(
                                        children: [
                                          if (_commentCount == 0)
                                            const SizedBox(
                                                height: 100,
                                                child: Center(
                                                    child:
                                                        Text('No Comments'))),
                                          Expanded(child: _messagesList()),

                                          // _chatInputField(), // Replaced commented out chat input with a clean widget
                                        ],
                                      ),
                                      Positioned(
                                        top: 20,
                                        right: 10,
                                        child: InkWell(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          onTap: () =>
                                              setState(() => _showChat = false),
                                          child: Container(
                                            height: 30,
                                            width: 30,
                                            decoration: BoxDecoration(
                                              color: AppColors.grey
                                                  .withOpacity(.2),
                                              borderRadius:
                                                  BorderRadius.circular(15),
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
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 12),
                            Text('Starting live...'),
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
