import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';

Future<void> getRouterInfo({context}) async {
  GET()
      .repeaterInfo(
          token: Provider.of<Token>(context, listen: false).tokenString)
      .then((RepeaterInfoCall httpCall) {
    debugPrint(httpCall.code.toString());
    if (httpCall.code == 0) {
      var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
      repeaterStatus.update(
          ssid: httpCall.ssid,
          status: (httpCall.connected == true) ? 'Connected' : 'Disconnected');
      //Navigator.pushReplacementNamed(context, '/home');
    }
  });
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
