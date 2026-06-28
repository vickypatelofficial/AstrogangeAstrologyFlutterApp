import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class ChatProvider extends ChangeNotifier {
  List<String> _messages = [];

  List<String> get messages => _messages;

  void addMessage(String message) {
    _messages.add(message);
    notifyListeners();
  }
}