import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'GET_HTTP.dart';
import 'POST_HTTP.dart';

Future<void> getRouterInfo({context}) async {
  GET()
      .repeaterInfo(
          token: Provider.of<Token>(context, listen: false).tokenString)
      .then((RepeaterInfoCall httpCall) {
    debugPrint('FROM NETWORKCALLS: ${httpCall.connected.toString()}');
    if (httpCall.code == 0) {
      var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
      repeaterStatus.updateSSID(ssid: httpCall.ssid);
      //Navigator.pushReplacementNamed(context, '/home');
    }
  });
}

class AccessPoint {
  void changeWifiPassword({@required context, @required newPwd}) async {
    await POST()
        .apUpdatePwd(
            token: Provider.of<Token>(context, listen: false).tokenString,
            key: newPwd)
        .then((ApUpdatePwd httpCall) {
      debugPrint(
          '==================AP Update PWD RESPONSE CODE: ${httpCall.code.toString()}');
    });
  }

  void changeNetworkName({@required context, @required newName}) async {
    debugPrint(
        '                   ===============================AP Update Network Name : $newName');
    await POST()
        .apUpdateSsid(
            token: Provider.of<Token>(context, listen: false).tokenString,
            ssid: newName)
        .then((ApUpdateSsid httpCall) {
      debugPrint(
          '==================AP Update Network Name RESPONSE CODE: ${httpCall.code.toString()}');
    });
  }

  void changeAdminPassword(
      {@required context, @required oldPwd, @required newPwd}) async {
    debugPrint(
        '                   ===============================AP admin password  Name : $newPwd');
    await POST()
        .changeAdminPwd(
            token: Provider.of<Token>(context, listen: false).tokenString,
            oldPwd: oldPwd,
            newPwd: newPwd)
        .then((ChangeAdminPwd httpCall) {
      debugPrint(
          '==================Change admin password RESPONSE CODE: ${httpCall.code.toString()}');
    });
  }
}

class Repeater {
  void enable({@required context, @required ssid, @required enabled}) async {
    await POST()
        .repeaterEnable(
            token: Provider.of<Token>(context, listen: false).tokenString,
            ssid: ssid,
            enable: enabled)
        .then((RepeaterEnable httpCall) {
      debugPrint(
          '==================REPEATER ENABLE RESPONSE CODE: ${httpCall.code.toString()}');
    });
  }

  void wifiJoin(
      {@required context, @required network, @required password}) async {
    await POST()
        .wifiJoin(
            network: network,
            password: password,
            token: Provider.of<Token>(context, listen: false).tokenString)
        .then((WifiJoinCall httpCall) {
      debugPrint('setting loading to false');

      debugPrint('code is ${httpCall.code}');
      if (httpCall.code == 0) {
        var repeaterStatus =
            Provider.of<RepeaterStatus>(context, listen: false);
        repeaterStatus.updateReachable(reachable: 'Connected');
        repeaterStatus.updateSSID(ssid: network.ssid);

        debugPrint('Successfully connected');
      }
    });
  }
}

class Modem {
  void autoSetup({@required context}) async {
    await POST()
        .autoModem(
            token: Provider.of<Token>(context, listen: false).tokenString)
        .then((AutoModem httpCall) {
      debugPrint('============');
      debugPrint('AUTO MODEM RESPONSE CODE: ${httpCall.code}');
      debugPrint('============');
    });
  }

  void enable({@required context, @required bool disable}) async {
    await POST()
        .enableModem(
            token: Provider.of<Token>(context, listen: false).tokenString,
            disable: disable)
        .then((EnableModem httpCall) {
      debugPrint('============');
      debugPrint('ENABLE MODEM RESPONSE CODE: ${httpCall.code}');
      debugPrint('============');
    });
  }

  void set({@required context, @required String apn}) async {
    await POST()
        .setModem(
        token: Provider.of<Token>(context, listen: false).tokenString,
        apn: apn)
        .then((SetModem httpCall) {
      debugPrint('============');
      debugPrint('SET MODEM RESPONSE CODE: ${httpCall.code}');
      debugPrint('============');
    });
  }
}

///Classes=======================================
class Network {
  String mac;
  String ssid;
  String type;
  int signal;
  int channel;
  Image signalImage;
  String encrypt;
  Icon securityIcon;
  String device;
  Network(
      {this.mac,
      this.ssid,
      this.type,
      this.signal,
      this.encrypt,
      this.signalImage,
      this.securityIcon,
      this.channel,
      this.device});
}

Image getSignalImage(int signal) {
  int imageNum;
  if (signal <= 60) {
    imageNum = 4;
  } else if (signal <= 63 && signal > 60) {
    imageNum = 3;
  } else if (signal <= 66 && signal > 63) {
    imageNum = 2;
  } else if (signal <= 69 && signal > 66) {
    imageNum = 1;
  } else if (signal > 69) {
    imageNum = 0;
  }
  return Image.asset('assets/images/ic_signal_wifi_${imageNum}_bar_48px.png',
      height: 30.0, width: 30.0);
}
