import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'dart:async';

const oneSec = const Duration(seconds: 10);
bool end;

class UpdateCalls {
  final context;
  UpdateCalls({@required this.context});

  start() {
    debugPrint('STARTING PERIODIC UPDATE CALLS');
    end = false;
    new Timer.periodic(oneSec, (Timer t) async {
      debugPrint('PERIODIC CALL-----------------------------------');
      await makeCalls(context);
      if (end == true) {
        t.cancel();
      }
    });
  }

  once() async {
    debugPrint('SINGLE CALL-----------------------------------');
    await makeCalls(context);
  }

  stop() {
    end = true;
  }
}

Future<void> makeCalls(context) async {
  /*
  GET().hello().then((Hello httpCall) {
    var routerStatus = Provider.of<RouterStatus>(context, listen: false);
    debugPrint('Router connected: ${httpCall.connected.toString()}');
    debugPrint('Router configured: ${httpCall.configured.toString()}');
    String connected = (httpCall.connected)
        ? 'Connected'
        : 'Disconnected';
    debugPrint('PERIODIC CONNECTED STATUS: $connected');
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    repeaterStatus.updateStatus(status: connected);
    if(httpCall.connected == true && httpCall.configured == true){
      repeaterStatus.updateReady(ready: true);
    }else{
      repeaterStatus.updateReady(ready: false);
    }
  });
*/
  GET()
      .repeaterInfo(
          token: Provider.of<Token>(context, listen: false).tokenString)
      .then((RepeaterInfoCall httpCall) {
    //var routerStatus = Provider.of<RouterStatus>(context, listen: false);
    //debugPrint('RepeaterInfo Call Code: ${httpCall.code.toString()}');
    debugPrint('Repeater SSID: ${httpCall.ssid.toString()}');
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    repeaterStatus.updateSSID(ssid: httpCall.ssid);
  });
  GET()
      .internetReachable(
          token: Provider.of<Token>(context, listen: false).tokenString)
      .then((InternetReachable httpCall) {
    //var routerStatus = Provider.of<RouterStatus>(context, listen: false);
    //debugPrint('RepeaterInfo Call Code: ${httpCall.code.toString()}');
    debugPrint('Internet Reachable?: ${httpCall.reachable.toString()}');
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    repeaterStatus.updateStatus(status: httpCall.reachable);
  });
}
