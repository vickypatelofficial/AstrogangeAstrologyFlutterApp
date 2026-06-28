// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// // import 'package:sjdvs/chat2/config/utils/constants.dart' as cons;
// import 'package:sjdvs/chat2/config/utils/constants.dart';
// import 'package:sjdvs/chat2/config/utils/diamention.dart';
// import 'package:sjdvs/chat2/config/utils/assets.dart';
// import 'package:sjdvs/chat2/config/utils/enums.dart';
// // ignore_for_file: use_build_context_synchronously

// import 'package:sjdvs/chat2/config/utils/constants.dart';
// import 'package:sjdvs/chat2/config/utils/diamention.dart';

// import 'package:sjdvs/chat2/config/utils/text_styles.dart';
// import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
// import 'package:sjdvs/chat2/config/widgets/helpers.dart';
// import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
// import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
// import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:figma_squircle/figma_squircle.dart';
// import 'package:flutter/material.dart';
// import 'package:sjdvs/screens/live_scream/user_watch_live_screen.dart';
// import 'package:sjdvs/widgets/custom_safe_area.dart';
// import 'package:uuid/uuid.dart';

// import 'package:sjdvs/utils/constents.dart' as cons;

// String generateUUID() {
//   var uuid = Uuid();
//   return uuid.v4(); // Generate a v4 (random) UUID
// }

// class ProfileLiveWidget extends StatefulWidget {
//   final AstrologerEntity data;
//   const ProfileLiveWidget({super.key, required this.data});

//   @override
//   State<ProfileLiveWidget> createState() => _ProfileLiveWidgetState();
// }

// class _ProfileLiveWidgetState extends State<ProfileLiveWidget> {
//   final userBox = UserEntityDataSource();

//   @override
//   Widget build(BuildContext context) {
//     final bool astrologerAvailable =
//         widget.data.isOnline != null && widget.data.isOnline == 1;

//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12.withOpacity(0.05),
//             blurRadius: 10,
//             spreadRadius: 2,
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // --- Top Section with Image + Live Indicator ---
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
//                 child: CachedNetworkImage(
//                   imageUrl: cons.Constants.imageBaseUrl +
//                       widget.data.image.toString(),
//                   height: 180,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               if (astrologerAvailable)
//                 Positioned(
//                   top: 10,
//                   right: 10,
//                   child: Container(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                     decoration: BoxDecoration(
//                       color: Colors.redAccent,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Row(
//                       children: [
//                         Icon(Icons.circle, size: 8, color: Colors.white),
//                         SizedBox(width: 4),
//                         Text(
//                           "LIVE",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//               Positioned(
//                 bottom: 10,
//                 left: 10,
//                 child: Container(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: Colors.black54,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text(
//                     "${widget.data.rating ?? ""} ⭐",
//                     style: const TextStyle(color: Colors.white, fontSize: 14),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           // --- Info Section ---
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   widget.data.name ?? "",
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Constants.secondaryColor,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   "Experience: ${widget.data.experience} years+",
//                   style: TextStyle(fontSize: 14, color: Colors.grey[700]),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   "Skills: ${widget.data.skills?.join(', ') ?? ''}",
//                   style: TextStyle(fontSize: 14, color: Colors.grey[800]),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 10),

//                 // Languages chips
//                 Wrap(
//                   spacing: 6,
//                   runSpacing: 6,
//                   children: widget.data.languages!
//                       .map((lang) => Chip(
//                             label: Text(lang),
//                             backgroundColor: Colors.blue[50],
//                             labelStyle: const TextStyle(
//                               fontWeight: FontWeight.w500,
//                               color: Colors.black87,
//                             ),
//                           ))
//                       .toList(),
//                 ),
//                 const SizedBox(height: 16),

//                 // --- Watch Live / Offline Button ---
//                 Center(
//                   child: ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor:
//                           astrologerAvailable ? Colors.redAccent : Colors.grey,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 24, vertical: 12),
//                     ),
//                     icon:
//                         const Icon(Icons.play_circle_fill, color: Colors.white),
//                     label: Text(
//                       astrologerAvailable ? "Watch Live" : "Offline",
//                       style: const TextStyle(color: Colors.white, fontSize: 16),
//                     ),
//                     onPressed: astrologerAvailable
//                         ? () {
//                           print('channel${widget.data.id.toString()}');
//                             // Navigate to live watching screen
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) =>   UserWatchWithChat(
//                                           channelName:
//                                               'channel${widget.data.id.toString()}',
//                                                userId: 'dummy_userId', userName: 'Dummy User Name'
//                                           // channelName: 'channel1', userId: '11', userName: 'user11'
//                                         )));
//                             //UserWatchLiveScreen
//                           }
//                         : null,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
