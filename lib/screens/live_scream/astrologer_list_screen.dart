// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
// import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
// import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_detail_page.dart';
// import 'package:sjdvs/screens/live_scream/widget/profile_live_widget.dart';
// import 'package:sjdvs/widgets/custom_safe_area.dart';
// import 'package:sjdvs/chat2/config/utils/assets.dart';

// class AstrologerListLiveScreen extends StatefulWidget {
//   const AstrologerListLiveScreen({super.key});
//   static const String routeName = "astrologer-list-live";
//   @override
//   State<AstrologerListLiveScreen> createState() =>
//       _AstrologerListLiveScreenState();
// }

// class _AstrologerListLiveScreenState extends State<AstrologerListLiveScreen> {
//   List<AstrologerEntity?> astrologerList = [];

//   @override
//   void initState() {
//     super.initState();
//     BlocProvider.of<HomeCubit>(context).getAllAstrologers("");
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CustomSafeArea(
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text(
//             "Live Astrologers",
//           ),
//           centerTitle: true,
//         ),
//         body: BlocBuilder<HomeCubit, HomeState>(
//           builder: (context, state) {
//             if (state is HomeLoaded) {
//               astrologerList = state.astrologers ?? [];
//               astrologerList
//                   .sort((a, b) => b!.isOnline!.compareTo(a!.isOnline!));

//               if (astrologerList.isEmpty) {
//                 return const Center(child: Text("No astrologers available."));
//               }

//               return ListView.builder(
//                 padding: const EdgeInsets.all(10),
//                 itemCount: astrologerList.length,
//                 itemBuilder: (context, index) {
//                   final data = astrologerList[index]!;
//                   return InkWell(
//                     onTap: () {
//                       Navigator.pushNamed(
//                         context,
//                         AstrologerDetailPage.routeName,
//                         arguments: "${data.id}",
//                       );
//                     },
//                     child: ProfileLiveWidget(data: data),
//                   );
//                 },
//               );
//             } else if (state is HomeLoading) {
//               return Center(
//                 child: Image.asset(
//                   Assets.loader,
//                   height: 60,
//                   width: 60,
//                 ),
//               );
//             } else {
//               return const Center(child: Text("Loading astrologers..."));
//             }
//           },
//         ),
//       ),
//     );
//   }
// }
