import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:image_fade/image_fade.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/features/notifications/admin_notification/admin_notification_model.dart';
import 'package:sjdvs/services/base_client.dart';
import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:http/http.dart' as http;

class NotificationScreenExa extends StatefulWidget {
   static const String routeName = "notification";
  const NotificationScreenExa({super.key});

  @override
  State<NotificationScreenExa> createState() => _NotificationScreenExaState();
}

class _NotificationScreenExaState extends State<NotificationScreenExa> {
  @override
  void initState() {
    // TODO: implement initState

    getNotifiaction();
    super.initState();
  }

  dynamic notificationData;
  getNotification() {
    getApi(
      url: '${Constants.baseUrl}get_user_notification',
      onSuccess: (data) {
        notificationData = json.decode(json.encode(data));
        setState(() {});
      },
    );
  }

  bool isLoading = true;
  BaseClient baseClient = BaseClient();
  NotificationDataModel? notiList;

  getNotifiaction() async {
    setState(() {});
    var response = await baseClient.get(
        true, Constants.baseUrl, Constants.getNotifciationsUrl);

    notiList = notificationDataModelFromJson(response);

    isLoading = false;
    setState(() {});
  }

  getNotifiaction2() async {
    setState(() {});
    var response = await baseClient.get(
        true, Constants.baseUrl, Constants.getNotifciationsUrl);

    notiList = notificationDataModelFromJson(response);

    setState(() {});
  }

  Future<void> fetchData(String type, String id) async {
    var headers = {
      'Authorization': 'Bearer ${cons.Constants.box.read("access_token")}',
    };
    var uri = Uri.parse(Constants.baseUrl + Constants.getNotificationReadUrl);
    var request = http.MultipartRequest('POST', uri);

    // Add form fields to the request
    request.fields.addAll({
      'type': '$type',
      'n_id': '$id',
    });

    // Add headers to the request
    request.headers.addAll(headers);

    // Send the request and await the response
    http.StreamedResponse response = await request.send();

    // Check the response status code
    if (response.statusCode == 200) {
      getNotifiaction2();
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: const Text('Notifications'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : notiList!.success == false
              ? Center(
                  child: Text(
                    "No Notification",
                    style: CustomStyles.titleTextStyle,
                  ),
                )
              : ListView.builder(
                  itemCount: notiList!.data!.notifications!.length,
                  itemBuilder: (BuildContext context, int index) {
                    var data =
                        notiList!.data!.notifications![index].notification;

                    return CustomExpansionTile(
                      onTap: () {
                       
                        fetchData(
                            "${notiList!.data!.notifications![index].data!.type}",
                            notiList!.data!.notifications![index].id
                                .toString());
                      },
                      title: data!.title ?? '',
                      imageUrl: cons.Constants.imageBaseUrl + data.image! ?? '',
                      subtitle: data.body ?? '',
                      time:
                          "${notiList!.data!.notifications![index].data!.dateTime!}" ??
                              '2024-03-17 16:45:06',
                      read: notiList!.data!.notifications![index].read!,
                    );
                  },
                ),
    ));
  }
}

class CustomExpansionTile extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final int read;
  final String subtitle;
  final String time;
  final String imageUrl;

  CustomExpansionTile({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.imageUrl,
    required this.onTap,
    required this.read,
  });

  @override
  Widget build(BuildContext context) {
    DateTime dateTime = DateTime.parse(time);
    String formattedDate = formatDateTime(dateTime);

    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
          child: Card(
            color: read == 0 ? Colors.green.shade300 : Colors.white,
            child: Theme(
              data: ThemeData(
                  dividerColor:
                      read == 0 ? Colors.green.shade300 : Colors.transparent),
              child: ExpansionTile(
                trailing: SizedBox(
                  height: 0,
                  width: 0,
                ),
                onExpansionChanged: (value) {
                  read == 0 ? onTap() : null;
                },
                dense: false,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title),
                    Text(subtitle),
                  ],
                ),
                children: imageUrl.isEmpty
                    ? []
                    : [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: ImageFade(
                                height: 150,
                                width: MediaQuery.of(context).size.width * .8,
                                image: NetworkImage(imageUrl),
                                placeholder: Container(
                                  color: Colors.white,
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.photo,
                                    color: Colors.white30,
                                    size: 58.0,
                                  ),
                                ),

                                // shows progress while loading an image:
                                loadingBuilder:
                                    (context, progress, chunkEvent) => Center(
                                        child: CircularProgressIndicator(
                                  value: progress,
                                  color: Colors.grey,
                                )),
                                errorBuilder: (context, error) => Container(
                                  color:
                                      const Color(0xFF6F6D6A).withOpacity(.1),
                                  alignment: Alignment.center,
                                  // child: Icon(Icons.warning,
                                  //     color: Colors.black26, size: error_icon_size ?? 50.0),
                                ),
                              )),
                        ),
                        height30()
                      ],
              ),
            ),
          ),
        ),
        Positioned(
            right: 20,
            top: 20,
            child: Text(
              formattedDate,
              style: TextStyle(fontSize: 12),
            ))
      ],
    );
  }
}

String formatDateTime(DateTime dateTime) {
  DateTime now = DateTime.now();
  Duration difference = now.difference(dateTime);
  if (difference.inDays == 0) {
    return 'Today';
  } else if (difference.inDays == 1) {
    return '1d ago';
  } else {
    return '${difference.inDays}d ago';
  }
}

Widget height30() {
  return const SizedBox(
    height: 10,
  );
}

Future<void> getApi(
    {required String url,
    Map<String, String>? header,
    bool? loader,
    Function(dynamic)? onSuccess,
    Function(dynamic)? onFailed,
    Function()? onException,
    BuildContext? context,
    bool? isShowErrorMessageToast,
    bool? isShowMessageToast}) async {
  try {
    //  show loading if loading
    if (loader ?? false) {}
    var headers = header ??
        {
          'Content-Type': 'application/json',
          "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
        };
    var request = http.Request('GET', Uri.parse(url));
    request.headers.addAll(headers);
    http.StreamedResponse response =
        await request.send().timeout(const Duration(seconds: 15));
    var finallRes = await getFinalResponse(response);
    if (isSuccess(response.statusCode)) {
      onSuccess!(finallRes) ?? () {};
    } else {
      onFailed!(finallRes) ?? () {};
    }
    if (isShowMessageToast ?? true) {
      showMessageToast(finallRes);
    }
    // hide loading if loading
  } on Exception catch (error, stackTrace) {
    if (isShowErrorMessageToast ?? false) showToast(message: error.toString());
    onException!() ?? () {};
  }
}

showMessageToast(finallRes) {
  if (finallRes['message'] == null) {
    return;
  }
  if (finallRes['message'].runtimeType == String) {
    Fluttertoast.showToast(msg: finallRes['message']);
  } else {
    Fluttertoast.showToast(msg: finallRes['message'][0].toString());
  }
}

showToast(
    {required String message,
    Color? textColor,
    Color? backgroundColor,
    ToastGravity? gravity,
    Toast? toastLength,
    double? fontSize}) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: toastLength ?? Toast.LENGTH_SHORT,
      gravity: gravity ?? ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      backgroundColor: backgroundColor ?? Colors.black,
      textColor: textColor ?? Colors.white,
      fontSize: fontSize ?? 16.0);
}

isSuccess(int statusCode){
  if (statusCode == 201 || statusCode == 200) {
    return true;
  } else {
    return false;
  }
}

getFinalResponse(http.StreamedResponse response) async {
  String result = await response.stream.bytesToString();
  return jsonDecode(result);
}

Widget width10() {
  return const SizedBox(
    width: 10,
  );
}
