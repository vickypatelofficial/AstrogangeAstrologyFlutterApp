import 'package:agora_token_service/agora_token_service.dart';
import 'package:random_string/random_string.dart';

const appId = '9e3d2779cb8f4d86873103a29b90f563';

final appCertificate = 'd153998de19b4867a1d16ca5ded3be68';

final String uid = "0"; 
final role = RtcRole.subscriber;

final expirationInSeconds = 3600;
final currentTimestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;
final expireTimestamp = currentTimestamp + expirationInSeconds;
 String  getAgoratoken(String channelName){
  return RtcTokenBuilder.build(
  appId: appId,
  appCertificate: appCertificate,
  channelName: channelName,
  uid: uid,
  role: role,
  expireTimestamp: expireTimestamp,
);
}

String generateRandomChannelName() {
  // Generate a random alphanumeric string of 5 characters
  return randomAlphaNumeric(5);
}