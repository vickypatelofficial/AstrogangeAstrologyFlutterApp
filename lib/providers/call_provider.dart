// // call_provider.dart
// import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
// import 'package:flutter_incoming_call/flutter_incoming_call.dart';
// import 'package:uuid/uuid.dart';

// class CallProvider extends ChangeNotifier {
//   final uuid = Uuid();

//   BaseCallEvent? _lastEvent;
//   CallEvent? _lastCallEvent;
//   HoldEvent? _lastHoldEvent;
//   MuteEvent? _lastMuteEvent;
//   DmtfEvent? _lastDmtfEvent;
//   AudioSessionEvent? _lastAudioSessionEvent;

//   BaseCallEvent? get lastEvent => _lastEvent;
//   CallEvent? get lastCallEvent => _lastCallEvent;
//   HoldEvent? get lastHoldEvent => _lastHoldEvent;
//   MuteEvent? get lastMuteEvent => _lastMuteEvent;
//   DmtfEvent? get lastDmtfEvent => _lastDmtfEvent;
//   AudioSessionEvent? get lastAudioSessionEvent => _lastAudioSessionEvent;

//   CallProvider() {
//     FlutterIncomingCall.configure(
//       appName: 'example_incoming_call',
//       duration: 30000,
//       android: ConfigAndroid(
//         vibration: true,
//         ringtonePath: 'default',
//         channelId: 'calls',
//         channelName: 'Calls channel name',
//         channelDescription: 'Calls channel description',
//       ),
//       ios: ConfigIOS(
//         iconName: 'AppIcon40x40',
//         ringtonePath: null,
//         includesCallsInRecents: false,
//         supportsVideo: true,
//         maximumCallGroups: 2,
//         maximumCallsPerCallGroup: 1,
//       ),
//     );

//     FlutterIncomingCall.onEvent.listen((event) {
//       _lastEvent = event;
//       if (event is CallEvent) {
//         _lastCallEvent = event;
//       } else if (event is HoldEvent) {
//         _lastHoldEvent = event;
//       } else if (event is MuteEvent) {
//         _lastMuteEvent = event;
//       } else if (event is DmtfEvent) {
//         _lastDmtfEvent = event;
//       } else if (event is AudioSessionEvent) {
//         _lastAudioSessionEvent = event;
//       }
//       notifyListeners();
//     });
//   }

//   void incomingCall() {
//     final uid = uuid.v4();
//     final name = 'Daenerys Targaryen';
//     final avatar = 'https://scontent.fhel6-1.fna.fbcdn.net/v/t1.0-9/62009611_2487704877929752_6506356917743386624_n.jpg?_nc_cat=102&_nc_sid=09cbfe&_nc_ohc=cIgJjOYlVj0AX_J7pnl&_nc_ht=scontent.fhel6-1.fna&oh=ef2b213b74bd6999cd74e3d5de235cf4&oe=5F6E3331';
//     final handle = 'example_incoming_call';
//     final type = HandleType.generic;
//     final isVideo = true;
//     FlutterIncomingCall.displayIncomingCall(uid, name, avatar, handle, type, isVideo);
//   }

//   void endCurrentCall() {
//     if (_lastEvent != null) {
//       FlutterIncomingCall.endCall(_lastCallEvent!.uuid);
//     }
//   }

//   void endAllCalls() {
//     FlutterIncomingCall.endAllCalls();
//   }
// }
