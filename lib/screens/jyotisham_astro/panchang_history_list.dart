import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:sjdvs/models/kundli_history_modal.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/histtory_card.dart';
import 'package:sjdvs/utils/constents.dart';

class PanchangHoraScreen extends StatefulWidget {
  final String apiName;

  const PanchangHoraScreen({super.key, required this.apiName});
  @override
  _PanchangHoraScreenState createState() => _PanchangHoraScreenState();
}

class _PanchangHoraScreenState extends State<PanchangHoraScreen> {
  bool isLoading = true;
  Map<String, dynamic>? responseData;
  String? errorMessage;
  late KundliHistoryModal kundliHistoryModal;
  @override
  void initState() {
    kundliHistoryModal = KundliHistoryModal();
    super.initState();
    fetchData();
  }

Future<void> fetchData() async {
  setState(() {
    isLoading = true;
    errorMessage = null;
  });

  try {
    var headers = {
      'Authorization': 'Bearer ${Constants.box.read("access_token")}',
    };

    print("=widget.apiName==${widget.apiName}=");
    print("==${headers}===");

    var url = Uri.parse(
      '${Constants.baseUrl}jyotisham_astro_api?api_name=${widget.apiName}',
    );

    print("===url=======$url");

    // ✅ Use simple GET request instead of MultipartRequest
    var request = http.Request('GET', url);
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    print("==history=response.statusCode==${response.statusCode}==");

    if (response.statusCode == 200) {
      final responseString = await response.stream.bytesToString();
      final data = jsonDecode(responseString);

      setState(() {
        responseData = data;
        kundliHistoryModal = kundliHistoryModalFromJson(responseString);
      });
    } else {
      setState(() {
        errorMessage = response.reasonPhrase ?? "Unknown error occurred";
      });
    }
  } catch (e) {
    setState(() {
      errorMessage = "Failed to load data: $e";
    });
  } finally {
    setState(() {
      isLoading = false;
    });
  }
}


  Future<void> deleteAstroItem({
    required BuildContext context,
    required String id,
  }) async {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      var headers = {
        'Authorization': 'Bearer ${Constants.box.read("access_token")}',
      };

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('${Constants.baseUrl}delete_jyotisham_astro_api'),
      );
      print("url   ${Constants.baseUrl}delete_jyotisham_astro_api?id=$id");
      request.fields['id'] = id;
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      Navigator.of(context).pop(); // Close loading dialog

      if (response.statusCode == 200) {
        var body = await response.stream.bytesToString();
        print("===body==$body====");
        var jsonResponse = jsonDecode(body);
        fetchData();
        Fluttertoast.showToast(
          backgroundColor: Colors.green,
          msg: jsonResponse['message'] ?? 'Deleted successfully',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      } else {
        Fluttertoast.showToast(
          msg: 'Error: ${response.reasonPhrase}',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } catch (e) {
      Navigator.of(context).pop(); // Close loading dialog
      Fluttertoast.showToast(
        msg: 'Something went wrong: $e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator())
        : errorMessage != null
            ? Center(
                child: Text(
                  errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
              )
            : responseData != null
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      children: kundliHistoryModal.data!.map((entry) {
                        final Map<String, dynamic> details =
                            json.decode(entry.description!);

                        // Check if it is a matching card or single kundli
                        final isMatching = details.containsKey('boyName') &&
                            details.containsKey('girlName');

                        if (isMatching) {
                          return KundliMatchingCard(
                            boyName: details['boyName'],
                            boyDob: details['boyDob'],
                            boyTob: details['boyTob'],
                            boyPlace: details['boyPlace'],
                            girlName: details['girlName'],
                            girlDob: details['girlDob'],
                            girlTob: details['girlTob'],
                            girlPlace: details['girlPlace'],
                            onDelete: () {
                              deleteAstroItem(
                                  id: "${entry.id}", context: context);
                            },
                            latitude: details['boyLat'],
                            longitude:  details['boyLong'],
                            girllatitude:  details['girlLat'],
                            girllongitude:  details['girlLong'],
                          );
                        } else {
                          return KundliCard(
                            name: details['name'],
                            dob: details['dob'],
                            tob: details['tob'],
                            latitude: details['latitude'],
                            longitude: details['longitude'],
                            place: details['place'],
                            onDelete: () {
                              deleteAstroItem(
                                  id: "${entry.id}", context: context);
                            },
                          );
                        }
                      }).toList(),
                    ),
                  )
                : const Center(child: Text('No data available'));
  }
}
