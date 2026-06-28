// // user_watch_with_chat.dart
// import 'package:agora_rtc_engine/rtc_engine.dart';
// import 'package:agora_rtc_engine/rtc_remote_view.dart' as RtcRemoteView;
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:sjdvs/chat2/config/utils/agora_config.dart' as config;

// const appId = "9e3d2779cb8f4d86873103a29b90f563";
// String token = ""; // filled at runtime

// class UserWatchWithChat extends StatefulWidget {
//   final String channelName;
//   final String userId; // e.g. "user123"
//   final String userName; // "Amit"

//   const UserWatchWithChat({
//     super.key,
//     required this.channelName,
//     required this.userId,
//     required this.userName,
//   });
//   @override
//   State<UserWatchWithChat> createState() => _UserWatchWithChatState();
// }

// class _UserWatchWithChatState extends State<UserWatchWithChat> {
//   late RtcEngine _engine;
//   int? _remoteUid;
//   bool _isLoading = true;
//   bool _isShowChat = false;

//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final TextEditingController _messageController = TextEditingController();
//   final ScrollController _scrollController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _initFirebaseAndAgora();
//   }

//   Future<void> _initFirebaseAndAgora() async {
//     await Firebase.initializeApp();
//     await initAgora();
//   }

//   Future<void> initAgora() async {
//     try {
//       token = config.getAgoratoken(widget.channelName);
//     } catch (e) {
//       token = "";
//     }

//     await [Permission.camera, Permission.microphone].request();

//     _engine = await RtcEngine.create(appId);
//     _engine.setEventHandler(RtcEngineEventHandler(
//       joinChannelSuccess: (String channel, int uid, int elapsed) {
//         debugPrint('Joined as audience: $channel');
//         setState(() {
//           _isLoading = false;
//         });
//       },
//       userJoined: (int uid, int elapsed) {
//         debugPrint('Astrologer joined: $uid');
//         setState(() => _remoteUid = uid);
//       },
//       userOffline: (int uid, UserOfflineReason reason) {
//         debugPrint('Astrologer left: $uid');
//         setState(() => _remoteUid = null);
//       },
//       error: (ErrorCode code) {
//         debugPrint('Agora error: $code');
//         setState(() => _isLoading = false);
//       },
//     ));

//     await _engine.enableVideo();
//     await _engine.setChannelProfile(ChannelProfile.LiveBroadcasting);
//     await _engine.setClientRole(ClientRole.Audience);
//     await _engine.joinChannel(token, widget.channelName, null, 0);
//   }

//   Future<void> _leaveChannel() async {
//     await _engine.leaveChannel();
//     setState(() {
//       _remoteUid = null;
//     });
//     // ignore: use_build_context_synchronously
//     Navigator.of(context).pop();
//   }

//   Future<void> _sendMessageAsUser(String text) async {
//     if (text.trim().isEmpty) return;
//     final msg = {
//       'senderId': widget.userId,
//       'senderName': widget.userName,
//       'message': text.trim(),
//       'timestamp': FieldValue.serverTimestamp(),
//       'role': 'user',
//     };
//     await _firestore
//         .collection('channels')
//         .doc(widget.channelName)
//         .collection('messages')
//         .add(msg);
//     _messageController.clear();
//     _scrollToBottom();
//   }

//   void _scrollToBottom() {
//     Future.delayed(const Duration(milliseconds: 150), () {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 200),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }

//   Widget _messagesList() {
//     final col = _firestore
//         .collection('channels')
//         .doc(widget.channelName)
//         .collection('messages')
//         .orderBy('timestamp', descending: false);

//     return StreamBuilder<QuerySnapshot>(
//       stream: col.snapshots(),
//       builder: (context, snap) {
//         if (snap.hasError) return const Center(child: Text('Chat error'));
//         if (!snap.hasData) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         final docs = snap.data!.docs;
//         return ListView.builder(
//           controller: _scrollController,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//           itemCount: docs.length,
//           itemBuilder: (context, index) {
//             final d = docs[index].data() as Map<String, dynamic>;
//             final isMe = d['senderId'] == widget.userId;
//             final time = d['timestamp'] != null
//                 ? (d['timestamp'] as Timestamp).toDate()
//                 : null;
//             return Container(
//               margin: const EdgeInsets.symmetric(vertical: 6),
//               child: Row(
//                 mainAxisAlignment:
//                     isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
//                 children: [
//                   if (!isMe) ...[
//                     CircleAvatar(child: Text(d['senderName']?[0] ?? 'A')),
//                     const SizedBox(width: 8),
//                   ],
//                   Flexible(
//                     child: Column(
//                       crossAxisAlignment: isMe
//                           ? CrossAxisAlignment.end
//                           : CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 12, vertical: 10),
//                           decoration: BoxDecoration(
//                             color: isMe
//                                 ? Colors.blue.shade100
//                                 : Colors.grey.shade200,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Text(d['message'] ?? ''),
//                         ),
//                         if (time != null)
//                           Padding(
//                             padding: const EdgeInsets.only(top: 4),
//                             child: Text(
//                               '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
//                               style: const TextStyle(
//                                   fontSize: 10, color: Colors.grey),
//                             ),
//                           )
//                       ],
//                     ),
//                   ),
//                   if (isMe) ...[
//                     const SizedBox(width: 8),
//                     CircleAvatar(child: Text(widget.userName[0])),
//                   ],
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   @override
//   void dispose() {
//     _messageController.dispose();
//     _scrollController.dispose();
//     try {
//       _engine.leaveChannel();
//       _engine.destroy();
//     } catch (_) {}
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Watching ${widget.channelName}"),
//         backgroundColor: Colors.purple,
//         actions: [
//           IconButton(icon: const Icon(Icons.close), onPressed: _leaveChannel),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Video area
//           Expanded(
//               flex: 3,
//               child: _isLoading
//                   ? const Center(child: CircularProgressIndicator())
//                   : Stack(
//                       children: [
//                         _remoteUid != null
//                             ? Positioned.fill(
//                                 child: RtcRemoteView.SurfaceView(
//                                   uid: _remoteUid!,
//                                   channelId: widget.channelName,
//                                 ),
//                               )
//                             : const Center(
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Icon(Icons.live_tv,
//                                         size: 64, color: Colors.grey),
//                                     SizedBox(height: 12),
//                                     Text(
//                                         'Waiting for astrologer to start live...'),
//                                   ],
//                                 ),
//                               ),
//                         if (!_isShowChat)
//                           Positioned(
//                             bottom: 0,
//                             right: 0,
//                             child: IconButton(
//                                 onPressed: () {
//                                   setState(() {
//                                     _isShowChat = true;
//                                   });
//                                   _scrollToBottom();
//                                 },
//                                 icon: const Icon(
//                                   Icons.chat,
//                                   size: 20,
//                                   color: Colors.black,
//                                 )),
//                           ),
//                       ],
//                     )),

//           // Chat area
//           if (_isShowChat)
//             Expanded(
//               flex: 2,
//               child: Stack(
//                 children: [
//                   Column(
//                     children: [
//                       const Divider(
//                         height: 2,
//                       ),

//                       // if(_isShowChat)
//                       Expanded(child: _messagesList()),
//                       SafeArea(
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 8, vertical: 6),
//                           color: Colors.white70,
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 child: TextField(
//                                   controller: _messageController,
//                                   textInputAction: TextInputAction.send,
//                                   onSubmitted: (v) => _sendMessageAsUser(v),
//                                   decoration: const InputDecoration(
//                                     hintText: 'Type a message...',
//                                     border: OutlineInputBorder(),
//                                     isDense: true,
//                                     contentPadding: EdgeInsets.symmetric(
//                                         horizontal: 12, vertical: 10),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               ElevatedButton(
//                                 onPressed: () =>
//                                     _sendMessageAsUser(_messageController.text),
//                                 child: const Text('Send'),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                   Positioned(
//                     top: 10,
//                     right: 10,
//                     child: Align(
//                       alignment: Alignment.centerRight,
//                       child: IconButton(
//                           color: Colors.black,
//                           onPressed: () {
//                             setState(() {
//                               _isShowChat = false;
//                             });
//                           },
//                           icon: const Icon(
//                             Icons.clear,
//                             size: 20,
//                             color: Colors.black,
//                           )),
//                     ),
//                   ),
//                 ],
//               ),
//             )
//         ],
//       ),
//     );
//   }
// }
