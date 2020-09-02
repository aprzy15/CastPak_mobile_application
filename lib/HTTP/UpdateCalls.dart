import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'dart:async';
import 'dart:convert';
import 'package:castpak_application/Design_Elements/constants.dart';

List<String> encResolutions = ['RES_PASSTHROUGH','RES_640X360','RES_720X480','RES_1280X720','RES_1920X1080'];
List<String> actResolutions = ['Camera','360','480p','720p','1080p'];

Map<String,String> videoResolutions = Map.fromIterables(encResolutions,actResolutions);



const oneSec = const Duration(seconds: 3);
bool end;

String getVideoQuality(int bitrate){
  String qualityPercent;
  return qualityPercent = (((bitrate.toDouble()-250)/(kMaxBitrate-250))*100).round().toString()+'%';
}
double getVideoQualityDouble(int bitrate){
  double qualityPercentDouble;
  return qualityPercentDouble = (((bitrate.toDouble()-250)/(kMaxBitrate.toDouble()-250))*100);
}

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
  String routerStatus;
  debugPrint('TEST 1');
  await GET()
      .repeaterInfo(
          token: Provider.of<Token>(context, listen: false).tokenString)
      .then((RepeaterInfoCall httpCall) {
    debugPrint('TEST 2');

    //var routerStatus = Provider.of<RouterStatus>(context, listen: false);
    //debugPrint('RepeaterInfo Call Code: ${httpCall.code.toString()}');
    debugPrint('-Repeater SSID: ${httpCall.ssid}');
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    repeaterStatus.updateSSID(ssid: httpCall.ssid);
    routerStatus = repeaterStatus.status;
    debugPrint('ROUTERSTATUS = $routerStatus');
  });
  debugPrint('TEST 3');

  await GET()
      .internetReachable(
          token: Provider.of<Token>(context, listen: false).tokenString)
      .then((InternetReachable httpCall) {
    //var routerStatus = Provider.of<RouterStatus>(context, listen: false);
    //debugPrint('RepeaterInfo Call Code: ${httpCall.code.toString()}');
    //debugPrint('Internet Reachable?: ${httpCall.reachable.toString()}');
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    bool reachable = httpCall.reachable??false;
    String status =  reachable?'Connected':'Disconnected';
    debugPrint('-Repeater Status: $status');
    repeaterStatus.updateStatus(status: status);
  });
 debugPrint('ENCODER CALLS');
  GET().encSystemID().then((EncSystemID httpCall) {
    debugPrint('Encoder ID: ${httpCall.id}');

  });
  GET().encSystemSettings().then((EncComponents httpCall) {
    //debugPrint('Encoder valid? : ${httpCall.valid}');
    var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
    String valid = (httpCall.valid==true)?'Connected':'Disconnected';
    debugPrint('--Encoder connected? : $valid');
    encoderStatus.updateStatus(status: valid);
  });
  GET().encConfig().then((EncConfig httpCall) {
    debugPrint('--Encoder Bitrate %: ${getVideoQuality(httpCall.bitrate)}');
    debugPrint('--Encoder Resolution: ${videoResolutions[httpCall.resolution]}');
    var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
    encoderStatus.updateRes(resolution: videoResolutions[httpCall.resolution]);
    encoderStatus.updateQuality(videoQuality: getVideoQuality(httpCall.bitrate??2000),videoQualityDouble: getVideoQualityDouble(httpCall.bitrate??2000));
  });
  GET().destSettings().then((DestSettings httpCall){
    debugPrint('---Destination Host: ${httpCall.service[0].toUpperCase()+httpCall.service.substring(1)}');
    debugPrint('---Destination Account: ${httpCall.type.toString()}');
    debugPrint('---Destination Status: ${httpCall.active.toString()}');
    var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
    String type = httpCall.type.toUpperCase();
    String host = httpCall.service[0].toUpperCase()+httpCall.service.substring(1);
    String status = (httpCall.active)?'Streaming':'Disconnected';
    encoderStatus.updateDestination(type: type,host: host,streamingStatus:status);
  });

}
