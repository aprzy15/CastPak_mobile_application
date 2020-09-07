import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:provider/provider.dart';


///Current page
class CurrentPage extends ChangeNotifier {
  String _currentPage;

  void updateCurrentPage(String page) {
    _currentPage = page;
    notifyListeners();
  }

  String get currentPage => _currentPage;
}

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

///Returns info for homepage network card
class NetworkCard extends ChangeNotifier{
  String _type;
  String _network;
  String _status;
  void updateNetworkCard(context){
    debugPrint('UPDATING NETWORK CARD');
    var modemStatus = Provider.of<ModemStatus>(context, listen: false);
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    debugPrint('    NETWORK CARD reachable: ${repeaterStatus.reachable}');
    debugPrint('    NETWORK CARD enabled repeater: ${repeaterStatus.enabled}');
    debugPrint('    NETWORK CARD ssid: ${repeaterStatus.ssid}');
    debugPrint('    NETWORK CARD modem: ${modemStatus.up}'); //TODO : Yields 'connected' when in the process of connecting, create a loading indicator on the network card
    if (repeaterStatus.reachable == 'Disconnected'){
      debugPrint('      UPDATING NETWORK CARD: DISCONNECTED');
      _type = 'N/A';
      _network = 'N/A';
      _status = 'Disconnected';
    }else{
      if(repeaterStatus.enabled==true){
        debugPrint('      UPDATING NETWORK CARD: WIFI');
        _type = 'Wi-Fi';
        _network = repeaterStatus.ssid;
        _status = 'Connected';
      }else{
        if(modemStatus.up == 'on'){
          debugPrint('      UPDATING NETWORK CARD: CELLULAR');
          _type = 'Cell';
          _network = modemStatus.carrier;
          _status = 'Connected';
        }else{
          if(modemStatus.up == 'connecting'){
            _type = 'Cell';
            _network = modemStatus.carrier;
            _status = 'Connecting';
          }
        }
      }
    }
    notifyListeners();
  }

  String get type => _type;
  String get network => _network;
  String get status => _status;
}

///Returns Network repeater status
class RepeaterStatus extends ChangeNotifier {
  String _reachable;
  String _ssid;
  bool _enabled;
  bool _connected;
  String _encrypt;
  String _mac;
  String _ip;

  void updateSSID({String ssid}) {
    _ssid = ssid;
    notifyListeners();
  }

  void updateReachable({String reachable}) {
    _reachable = reachable;
    notifyListeners();
  }

  void updateStatus({bool enabled, bool connected, String encrypt, String mac, String ip}) {
    _enabled = enabled;
    _connected = connected;
    _encrypt = encrypt;
    _mac = mac;
    _ip = ip;
    notifyListeners();
  }

  String get reachable => _reachable;
  String get ssid => _ssid;
  bool get enabled => _enabled;
  bool get connected => _connected;
  String get encrypt => _encrypt;
  String get mac => _mac;
  String get ip => _ip;
}

class ModemStatus extends ChangeNotifier {
  // ignore: non_constant_identifier_names
  int _SIM_status;
  // ignore: non_constant_identifier_names
  String _IMEI;
  int _signal;
  String _carrier;
  String _up;

  // ignore: non_constant_identifier_names
  void updateModemStatus({int SIM_status, String IMEI, int signal, String carrier, String up}) {
    //debugPrint('UPDATING SSID with: $ssid');
    _SIM_status = SIM_status;
    _IMEI = IMEI;
    _signal = signal;
    _carrier = carrier;
    _up = up;
    notifyListeners();
  }

  // ignore: non_constant_identifier_names
  int get SIM_status => _SIM_status;
  // ignore: non_constant_identifier_names
  String get IMEI => _IMEI;
  int get signal => _signal;
  String get carrier => _carrier;
  String get up => _up;
}

///----------------------------------------------///
///             Encoder Notifiers                ///
///----------------------------------------------///

///Returns Encoder Status
class EncoderStatus extends ChangeNotifier {
  String _resolution;
  String _videoQuality;
  double _videoQualityDouble;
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

  void updateDestination({String host, String type, String streamingStatus}) {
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
