import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/presentation/pages/user_watch_with_chat.dart';
import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/presentation/provider/user_live_provider.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:upgrader/upgrader.dart';
import 'package:sjdvs/utils/constents.dart';

class AstrologerLiveListScreen extends StatefulWidget {
  const AstrologerLiveListScreen({super.key});

  @override
  State<AstrologerLiveListScreen> createState() =>
      _AstrologerLiveListScreenState();
}

class _AstrologerLiveListScreenState extends State<AstrologerLiveListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserLiveProvider>().getAstrologers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserLiveProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Live Astrologers",
          style: TextStyle(color: AppColors.white),
        ),
        backgroundColor: AppColors.appThemColorColor,
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.astrologers.isEmpty
              ? const Center(child: Text("No astrologers are live right now."))
              : GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, //
                    crossAxisSpacing: 0,
                    mainAxisSpacing: 0,
                    childAspectRatio: 1,
                  ),
                  itemCount: provider.astrologers.length,
                  itemBuilder: (context, index) {
                    final astro = provider.astrologers[index];
                    final bool isLive = astro.liveStreamsStatus == 1;

                    return InkWell(
                      onTap: isLive
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => UserWatchWithChat(
                                    astroId: astro.id.toString(),
                                    channelName: 'channel${astro.id}',
                                    userId: cons.Constants.box
                                        .read("user_id")
                                        .toString(),
                                    userName:
                                        '${Constants.box.read("name") ?? "Guest"}',
                                    userImage:
                                        "${Constants.imageBaseUrl}${Constants.box.read("image")}",
                                    astrologerName: astro.name ?? '',
                                    astrologerImage:
                                        cons.Constants.imageBaseUrl +
                                            astro.image.toString(),
                                  ),
                                ),
                              );
                            }
                          : null,
                      child: Column(
                        children: [
                          Stack(
                            alignment: Alignment.topCenter,
                            children: [
                              // ⭐ Circular Astrologer Image
                              Container(
                                height: 80,
                                width: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isLive ? Colors.orange : Colors.grey,
                                    width: 2,
                                  ),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      cons.Constants.imageBaseUrl +
                                          astro.image.toString(),
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              // ⭐ LIVE Badge (Green Dot + Yellow Live)
                              if (isLive)
                                Positioned(
                                  bottom: -2,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.yellow[700],
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: Colors.black12,
                                        width: 0.6,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 8,
                                          width: 8,
                                          decoration: const BoxDecoration(
                                            color: Colors.green,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        const Text(
                                          "LIVE",
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          SizedBox(
                            width: 80,
                            child: Text(
                              astro.name ?? "",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}
