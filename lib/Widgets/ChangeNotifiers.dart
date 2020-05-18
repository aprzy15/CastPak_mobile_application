import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/GET.dart';

class RouterStatus extends ChangeNotifier {
  //RouterStatus();
  String _connected;
  bool _configured;

  void update(Hello httpCall) {
    _connected = (httpCall.connected == true) ? 'Connected' : 'Disconnected';
    _configured = httpCall.configured;
    notifyListeners();
  }

  String get connected => _connected;
  bool get configured => _configured;
}
