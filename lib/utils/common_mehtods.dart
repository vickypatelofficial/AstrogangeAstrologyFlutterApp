// import 'package:flutter/material.dart';
// import 'package:sjdvs/widgets/custom_safe_area.dart';
// import 'package:intl/intl.dart';
// import 'package:googleapis_auth/auth_io.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:sjdvs/utils/constents.dart';

// class CommonMethods {
//   static final String _baseUrl =
//       '${Constants.baseUrl}jyotisham_astro_api';

//   static Future<String?> getAccessToken() async {
//     try {
//       // Define the service account credentials
//       var serviceAccountCredentials = {
//         "type": "service_account",
//         "project_id": "sjdvs-279be",
//         "private_key_id": "8cbad6c5b074d110c79d4d6dd2b8088d9ecdc3fa",
//         "private_key":
//             "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQDevd113X20GDRt\nToWVfNcw9pv/Qz4ln90B6+grODyYUhw7IOffcpsubSzhpdUzVSJHoZMg+bJf5bk6\nbnDJeeEo518AkfC1S7pgx/g5LmT78i+qRSGzE190ErKJoNWhD2rGoLKjuOZ3UZOK\nas9Tvp7qpnVVqF4oKh8rjRZV5hZzDfiDSIuO4ylE5VGsVCgcfP9fG1yoGUdzC5yT\niI/chNHq0EAyUdEpmsLfHhNsv8Jkmm2M+5/wNMZjj4eAR3ObfjVKsDe6e4Bp48Gq\nzB99WOGpTq3KhTvkiII8o414fYacLUN7FYRx2hJvtSzq17ljq1GLnK0xCNMQozGu\nR5pKfxyFAgMBAAECggEAMhjZ+mx6nUrkX8FNYjXV4HlW1K63B5dRCeGZMj9PwaKW\nHuZjwGnyZRrBAW9e6FC5iQraIIyIhfERHAdC7s2uyphfUa2BSgViQeo39gRtSg1K\nky1BSxmMWnrqFPJLmhHxngL+qrwneaarXHJxdxBkhboyobVgmAABSrZM070QR4ft\na4l8fFFL/gyAJq01oIcjVMxjt3foS+OQpRy+KnO6U6m69UVAW/a86r+RwkQ158wM\nYa7UzpLhttx7q6MMA+FFAP7hvfrAPRfS2ZHI3Uv0FtURZXaGoeg0n4+Uh+G7OY/9\nyR6wAfe9bVunhGCxAxyoE9BclEMrGRS3J5NQAJ9UgQKBgQD1o5giqOCfXIMGJgAI\ngg1YdAFnUjxrPx3YYDXEhKWBs8Mw74tGGnhBZNPuZQhA46gA8He70RcpKItHs7jz\nHslAu9Jbn6a2qZE3hn/MsNU8D2gdu3sXqGIzTTmvCqAq/OYh1k3lGL6PTFPietU5\nBEiv+SFMnq6IozX8GLirxeI0bQKBgQDoIwZ71SrBxg6LYfjDl/3KsmsFmBMwwJwP\nN5tD0dSIJk67xjXyM8L31IYW04KQ7RRA4ljYbRE+TZi73zJ1h4WhXLXvnHSIT/ys\nts0Uf9+r8bEQ8+C8OsfIuLyJnVfrgi7lvZKYvKneVZay2gTFFSlU8A0wjnd6xlo9\nXCHwdt6JeQKBgAecxUc1sphdtpXHMbMRzLYUCkMYclTkhNlCygfIEJT/bColEkze\n3yEvrb2yldnk9DzrNtq0NSKKZh6XvECUkKoX6AH85Z69jImK+oTuaf1NgO2C9OKb\nzkdGumXpT2NlqQAdcxaJeMZaGDNpmRgGQPZrIxQLyt7jJ/YjEf4IyOTVAoGAWmIQ\nyzRTYoEn9pMd1aIfOcXAL7xndGr6GF6xQHW5h41KyIfDR1tqBS6lSsvtoVn9scmv\niAznUtfJqRSdQ++RUyOS3wmOwehK3ECMlve28e63337lOMS2Nuve1MIDknnsopzu\nMDP8+8ldVKPYiZfUsPKKYCaIVLBYQF3YBRVzThkCgYBK4KozC4mttlI0AdOsslym\nmtamRYj2Btmlw02eC4AIBm54/Z9HQY8ZPPcHbCt5L7a5X3jXP9qwwBNkQBhwjNT+\nRiLLvUP6znpwRQIe98WZ5ZxseYtqUjNgN5MAC2GQS4wYfU7RMO0tNQNToS31gl50\nEW3DJ97rOZ8/PWlUc2sM7g==\n-----END PRIVATE KEY-----\n",
//         "client_email": "astrosane@sjdvs-279be.iam.gserviceaccount.com",
//         "client_id": "104617427995406639098",
//         "auth_uri": "https://accounts.google.com/o/oauth2/auth",
//         "token_uri": "https://oauth2.googleapis.com/token",
//         "auth_provider_x509_cert_url":
//             "https://www.googleapis.com/oauth2/v1/certs",
//         "client_x509_cert_url":
//             "https://www.googleapis.com/robot/v1/metadata/x509/astrosane%40sjdvs-279be.iam.gserviceaccount.com",
//         "universe_domain": "googleapis.com"
//       };

//       // Create ServiceAccountCredentials object
//       var credentials = ServiceAccountCredentials.fromJson(
//           jsonEncode(serviceAccountCredentials));
//       const scopes = ['https://www.googleapis.com/auth/cloud-platform'];

//       // Get authenticated client and fetch access token
//       var client = await clientViaServiceAccount(credentials, scopes);
//       return client.credentials.accessToken.data;
//     } catch (e) {
//       print('Error retrieving access token: $e');
//       return null;
//     }
//   }

//   String getCurrentDate() {
//     try {
//       DateTime now = DateTime.now();
//       String formattedDate =
//           "${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}";
//       return formattedDate;
//     } on FormatException {
//       return '01/01/2024';
//     }
//   }

//   String getCurrentYear() {
//     try {
//       final DateTime currentDateTime = DateTime.now();
//       final year = DateFormat('yyyy').format(currentDateTime);
//       return year;
//     } on FormatException {
//       return '2024';
//     }
//   }

//   String getCurrentTime() {
//     try {
//       DateTime now = DateTime.now();
//       String formattedTime =
//           "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
//       return formattedTime;
//     } on FormatException {
//       return '12:12';
//     }
//   }

//   Future<void> showDatePickerDialog(
//       BuildContext context, TextEditingController textController) async {
//     // Show the date picker dialog
//     DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(), // Set the initial date to now
//       firstDate: DateTime(1900), // Allow selecting dates from 1900
//       lastDate: DateTime.now(), // Allow selecting dates up to now
//     );

//     // Check if a date was picked
//     if (pickedDate != null) {
//       try {
//         // Format the picked date
//         String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
//         textController.text =
//             formattedDate; // Set the formatted date to the text controller
//       } catch (e) {
//         print('Error formatting date: $e'); // Handle any formatting errors
//         // Optionally, you can show an error message to the user
//       }
//     }
//   }

//   Future<void> showTimerPickerDialog(
//       BuildContext context, TextEditingController textController) async {
//     TimeOfDay? pickedTime = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );

//     if (pickedTime != null) {
//       final format = DateFormat('hh:mm a');
//       String formattedTime = format
//           .format(DateTime(2022, 1, 1, pickedTime.hour, pickedTime.minute));
//       textController.text = formattedTime;
//     }
//   }

//   String convertTimeInputVedic(String time) {
//     // Trim any leading or trailing whitespace
//     time = time.trim();

//     try {
//       // Attempt to parse the time string into a DateTime object
//       DateFormat format = DateFormat("hh:mm a");
//       DateTime dateTime = format.parse(time);

//       // Format the DateTime object to HH:mm
//       String formattedTime = DateFormat("HH:mm").format(dateTime);
//       return formattedTime;
//     } catch (e) {
//       // Handle parsing errors gracefully
//       print('Error parsing time: $e');
//       return ''; // Return an empty string or a default value
//     }
//   }

//   static String convert24To12(String time24) {
//     // Split the input into hours and minutes
//     List<String> parts = time24.split(':');
//     int hours = int.parse(parts[0]);
//     String minutes = parts[1];

//     // Determine if it's AM or PM
//     String period = hours >= 12 ? 'PM' : 'AM';

//     // Convert to 12-hour format
//     hours = hours % 12;
//     hours = hours == 0 ? 12 : hours; // Handle midnight case

//     // Return the formatted time
//     return '${hours.toString().padLeft(2, '0')}:$minutes $period';
//   }

//   static Future<String?> sendData(String apiName, String description) async {
//     try {
//       var request = http.MultipartRequest('POST', Uri.parse(_baseUrl));
//        var headers = {
//         'Authorization': 'Bearer ${Constants.box.read("access_token")}',
//       };

//       print("==${headers}===");


// print("==${apiName}===");

//       // Add fields to the request
//       request.fields.addAll({
//         'api_name': apiName,
//         'description': description,
//       });

//       // Add headers to the request
//       request.headers.addAll(headers);

//       // Send the request
//       http.StreamedResponse response = await request.send();
//       print("=response.statusCode=====${response.statusCode}======");
//       var data = await response.stream.bytesToString();

//       print("=res==statusCode====data======$data======");
//       // Check response status
//       if (response.statusCode == 200) {
//         print("=res==statusCode====data======$data======");
//         // Read the response stream and return the result
//         return data;
//       } else {
//         print('Error: ${response.reasonPhrase}');
//         return null;
//       }
//     } catch (e) {
//       print('Exception: $e');
//       return null;
//     }
//   }
// }
