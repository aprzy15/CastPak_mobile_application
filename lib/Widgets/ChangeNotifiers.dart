import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:castpak_application/HTTP/NetworkCalls.dart';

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

///Returns the proper sub screen for the network settings page
class NetworkSubScreen extends ChangeNotifier {
  Widget _widgetName;
  void update(Widget widgetName) {
    _widgetName = widgetName;
    notifyListeners();
  }

  Widget get widgetName => _widgetName;
}

///Returns Network repeater status
class RepeaterStatus extends ChangeNotifier {
  String _status;
  String _ssid;

  void updateSSID({String ssid}) {
    debugPrint('UPDATING SSID with: $ssid');
    _ssid = ssid;
    notifyListeners();
  }
  void updateStatus({String status }) {
    _status = status;
    notifyListeners();
  }

  String get status => _status;
  String get ssid => _ssid;
}

///----------------------------------------------///
///             Encoder Notifiers                ///
///----------------------------------------------///

///Returns Encoder Status
class EncoderStatus extends ChangeNotifier {
  String _resolution;
  String _videoQuality;
  double  _videoQualityDouble;
  String _status;

  void updateRes({String resolution}) {
    _resolution = resolution;
    notifyListeners();
  }
  void updateQuality({String videoQuality, double videoQualityDouble}) {
    _videoQuality = videoQuality;
    _videoQualityDouble = videoQualityDouble;
    notifyListeners();
  }
  void updateStatus({String status}) {
    _status = status;
    notifyListeners();
  }
  double get videoQualityDouble => _videoQualityDouble;
  String get resolution => _resolution;
  String get videoQuality => _videoQuality;
  String get status => _status;
}