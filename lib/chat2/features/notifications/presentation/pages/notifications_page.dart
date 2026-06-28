import 'package:sjdvs/chat2/config/utils/constants.dart';

import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsPage extends StatefulWidget {
  static const String routeName = "notifications";
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
      ),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
        if (state is NotificationsLoaded) {
          final list = state.notificationsEntity.data;
          return ListView.builder(
              itemCount: list?.length,
              itemBuilder: (contextn, index) {
                return Container(
                  margin: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 6, vertical: 10),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      color: Constants.darkAccent.withOpacity(0.8),
                      borderRadius: SmoothBorderRadius(
                          cornerRadius: MediaQuery.of(context).size.width * 3),
                      border: Border.all(color: Constants.accentColor)),
                  child: ListTile(
                    title: Text(
                      list?[index].title ?? "Notifcation Title",
                      style: CustomStyles.titleTextStyle,
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          list?[index].body ?? "Notification Body",
                          style: CustomStyles.smallTitleTextStyle,
                        ),
                        Text(
                          "from ${list?[index].sender ?? "Astro Gange"}",
                          style: CustomStyles.regularBodyTextStyle,
                        ),
                      ],
                    ),
                  ),
                );
              });
        } else {
          return Center(
            child: buttonLoading(),
          );
        }
      }),
    ));
  }
}
