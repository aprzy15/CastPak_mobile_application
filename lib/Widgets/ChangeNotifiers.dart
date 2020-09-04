import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';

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
  int _index;
  void update(Widget widgetName, int index) {
    _widgetName = widgetName;
    _index = index;
    notifyListeners();
  }

  Widget get widgetName => _widgetName;
  int get index => _index;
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

class ModemStatus extends ChangeNotifier {
  // ignore: non_constant_identifier_names
  int _SIM_status;
  // ignore: non_constant_identifier_names
  String _IMEI;
  int _signal;
  String _carrier;

  // ignore: non_constant_identifier_names
  void updateModemStatus({int SIM_status, String IMEI, int signal, String carrier}) {
    //debugPrint('UPDATING SSID with: $ssid');
    _SIM_status = SIM_status;
    _IMEI = IMEI;
    _signal = signal;
    _carrier = carrier;
    notifyListeners();
  }

  // ignore: non_constant_identifier_names
  int get SIM_status => _SIM_status;
  // ignore: non_constant_identifier_names
  String get IMEI => _IMEI;
  int get signal => _signal;
  String get carrier => _carrier;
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
  String _host;
  String _type;
  String _streamingStatus;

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
  void updateDestination({String host, String type, String streamingStatus}){
    _type = type;
    _host = host;
    _streamingStatus = streamingStatus;
    notifyListeners();
  }

  String get streamingStatus => _streamingStatus;
  String get type => _type;
  String get host => _host;
  double get videoQualityDouble => _videoQualityDouble;
  String get resolution => _resolution;
  String get videoQuality => _videoQuality;
  String get status => _status;
}