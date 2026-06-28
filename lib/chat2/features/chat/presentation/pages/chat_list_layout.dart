import 'package:cached_network_image/cached_network_image.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/config/services/firebase_chat_core.dart';
import 'package:sjdvs/chat2/config/utils/assets.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';

import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/di.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/chat/presentation/pages/chat_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;


class ChatListLayout extends StatefulWidget {
  static const String routeName = "chat_list_layout";
  final bool isUser;
  const ChatListLayout({super.key, required this.isUser});

  @override
  State<ChatListLayout> createState() => _ChatListLayoutState();
}

class _ChatListLayoutState extends State<ChatListLayout> {
  final userBox = UserEntityDataSource();
  UserEntity? user;
  types.Room? room2;
  types.User? otherUser2;
  @override
  void initState() {
    super.initState();
    initBox();
  }

  initBox() async {
    await userBox.init();
    user = userBox.getUserEntity();
    setState(() {});
  }

  

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      appBar: widget.isUser
          ? AppBar(
              title: const Text("Chat History"),
            )
          : null,
      body: BlocProvider<HomeCubit>(
        create: (context) => di.call(),
        child: BlocListener<HomeCubit, HomeState>(
          listener: (context, state) {
            if (state is AstrologerLoaded) {
              Navigator.pushNamed(context, ChatPage.routeName, arguments: {
                "room": room2,
                "astrologer": state.astrologer,
                "history": true,
                "maxDuration": 0
              });
            }
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Dimensions.width3 * 6),
            child: StreamBuilder<List<types.Room>>(
              stream: user == null
                  ? null
                  : FirebaseChatCore.instance
                      .rooms(orderByUpdatedAt: true, userEntity: user),
              initialData: const [],
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Container(
                    alignment: Alignment.center,
                    margin: const EdgeInsets.only(
                      bottom: 200,
                    ),
                    child: const Text('No Chats Found'),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.only(top: 20),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final room = snapshot.data![index];
                    types.User otherUser = room.users
                        .where((element) =>
                            element.id != user?.userMobileNo.toString())
                        .first;

                    return GestureDetector(
                      onTap: () {
                        room2 = snapshot.data![index];
                        otherUser2 = room.users
                            .where((element) =>
                                element.id != user?.userMobileNo.toString())
                            .first;
                        if (!widget.isUser) {
                          Navigator.pushNamed(context, ChatPage.routeName,
                              arguments: {"room": room, "maxDuration": 0});
                        } else {
                          BlocProvider.of<HomeCubit>(context)
                              .getSingleAstrologer(otherUser.id);
                        }
                      },
                      child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                              color: Constants.bg.withOpacity(0.8),
                              borderRadius: SmoothBorderRadius(
                                  cornerRadius: Dimensions.height5 * 3,
                                  cornerSmoothing: 1)),
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            trailing: SizedBox(
                              height: 40,
                              child: FutureBuilder<bool?>(
                                  future: user?.userType == "User"
                                      ? FirebaseChatCore.instance
                                          .getSeenByUser(room.id)
                                      : FirebaseChatCore.instance
                                          .getSeenByAstrologer(room.id),
                                  builder: (c, s) {
                                    if (s.hasData) {
                                      if (s.data == false) {
                                        return Container(
                                          width: Dimensions.width3 * 42,
                                          decoration: BoxDecoration(
                                              borderRadius: SmoothBorderRadius(
                                                  cornerRadius:
                                                      Dimensions.height5 * 2,
                                                  cornerSmoothing: 1),
                                              color: Constants.accentColor),
                                          child: Center(
                                              child: Text(
                                            "New Message",
                                            style: CustomStyles
                                                .mediumBodyTextStyle
                                                .copyWith(
                                                    color:
                                                        Constants.primaryColor),
                                          )),
                                        );
                                      } else {
                                        return const SizedBox.shrink();
                                      }
                                    } else {
                                      return const SizedBox.shrink();
                                    }
                                  }),
                            ),
                            leading: SizedBox(
                              height: 40,
                              child: AspectRatio(
                                aspectRatio: 1,
                                child: Container(
                                  clipBehavior: Clip.hardEdge,
                                  decoration:
                                      BoxDecoration(shape: BoxShape.circle),
                                  child: CachedNetworkImage(
                                    fit: BoxFit.cover,
                                    imageUrl: otherUser.imageUrl != null
                                        ? "${cons.Constants.imageBaseUrl}${otherUser.imageUrl.toString()}"
                                        : Assets.defaultDpFirebase,
                                    errorWidget: (context, url, error) {
                                      return Image.asset(Assets.defaultDp);
                                    },
                                  ),
                                ),
                              ),
                            ),
                            title: Text(otherUser.firstName.toString()),
                          )),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    ));
  }
}
