import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/HTTP.dart';

///RouterStatus Change notifier updates configuration and connection status
class RouterStatus extends ChangeNotifier {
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

///TokenString is the token needed for the current session
class Token extends ChangeNotifier {
  String _tokenString;

  void update(LoginPWD httpCall) {
    _tokenString = (httpCall.tokenString);
    notifyListeners();
  }

  String get tokenString => _tokenString;
}
