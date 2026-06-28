// import 'package:flutter/material.dart';
// import 'user_watch_live_screen.dart';

// class AstrologerListScreen extends StatelessWidget {
//   const AstrologerListScreen({super.key});

//   final List<Map<String, String>> astrologers = const [
//     {"id": "astro1", "name": "Pandit Rajesh", "channel": "astro_channel_1"},
//     {"id": "astro2", "name": "Guru Mehta", "channel": "astro_channel_2"},
//   ];

//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       appBar: AppBar(title: const Text("Live Astrologers")),
//       body: ListView.builder(
//         itemCount: astrologers.length,
//         itemBuilder: (context, index) {
//           final astro = astrologers[index];
//           return Card(
//             margin: const EdgeInsets.all(8),
//             child: ListTile(
//               leading: const Icon(Icons.person, color: Colors.deepPurple),
//               title: Text(astro['name'] ?? ''),
//               trailing: const Icon(Icons.live_tv, color: Colors.red),
//               onTap: () {
//                 // Navigator.push(
//                 //   context,
//                 //   MaterialPageRoute(
//                 //     builder: (_) => UserWatchWithChat(channelName: astro['channel']!, userId: '1', userName: '',),
//                 //   ),
//                 // );
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
