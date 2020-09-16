import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'dart:async';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'GET_HTTP.dart';
import 'POST_HTTP.dart';
import 'package:castpak_application/HTTP/GET_HTTP.dart';
import 'package:castpak_application/HTTP/POST_HTTP.dart';
import 'package:castpak_application/screens/InitScreen.dart';

bool isDialog = false;

List<String> encResolutions = [
  'RES_PASSTHROUGH',
  'RES_640X360',
  'RES_720X480',
  'RES_1280X720',
  'RES_1920X1080'
];
List<String> actResolutions = ['Camera', '360', '480p', '720p', '1080p'];

Map<String, String> videoResolutions =
    Map.fromIterables(encResolutions, actResolutions);
String qualityPercent;
double qualityPercentDouble;

const oneSec = const Duration(seconds: 3);
bool end;

String getVideoQuality(int bitrate) {
  return qualityPercent =
      (((bitrate.toDouble() - 250) / (kMaxBitrate - 250)) * 100)
              .round()
              .toString() +
          '%';
}

double getVideoQualityDouble(int bitrate) {
  return qualityPercentDouble =
      (((bitrate.toDouble() - 250) / (kMaxBitrate.toDouble() - 250)) * 100);
}

int buildCounter = 0;

class UpdateCalls {
  final context;
  UpdateCalls({@required this.context});

  start() {
    debugPrint('STARTING PERIODIC UPDATE CALLS');
    end = false;
    new Timer.periodic(oneSec, (Timer t) async {
      debugPrint('+ ');
      debugPrint(
          'PERIODIC CALL--------------------------------------------------END: ${end.toString()}');
      debugPrint('+');
      await makeCalls(context: context,isOnce: false);
      if (end == true) {
        t.cancel();
      }
    });
  }

  once() async {
    debugPrint('SINGLE CALL-----------------------------------');
    await makeCalls(context: context,isOnce: true);
  }

  stop() {
    end = true;
    debugPrint('END: $end');
  }
}

Future<void> makeCalls({context,isOnce}) async {
  //String routerStatus;
  //debugPrint('Token String: ${Provider.of<Token>(context, listen: false).tokenString}');
  //print("context.widget.toStringShort: ${context.widget.toStringShort()}");
  GET()
      .repeaterInfo(
          token: Provider.of<Token>(context, listen: false).tokenString)
      .then((RepeaterInfoCall httpCall) {
    bool enabled;
    bool connected;
    String encrypt = httpCall.encrypt;
    String mac = httpCall.mac;
    String ip = httpCall.ip;
    String ssid = httpCall.ssid;
    int code = httpCall.code;
    debugPrint('');
    debugPrint('REPEATER CALLS');
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    if (code == 0) {
      enabled = true;
      connected = true;
      debugPrint('    -REPEATER CODE: ${code.toString()}');
      debugPrint('    -REPEATER enabled: ${enabled.toString()}');
      debugPrint('    -REPEATER connected: ${connected.toString()}');
      debugPrint('    -REPEATER encrypt: ${encrypt.toString()}');
      debugPrint('    -REPEATER mac: ${mac.toString()}');
      debugPrint('    -REPEATER ip: ${ip.toString()}');
      debugPrint('    -REPEATER ssid: ${ssid.toString()}');
      repeaterStatus.updateSSID(ssid: ssid);
      repeaterStatus.updateStatus(
        enabled: enabled,
        connected: connected,
        encrypt: encrypt,
        mac: mac,
        ip: ip,
      );
    } else {
      enabled = false;
      connected = false;
      repeaterStatus.updateStatus(
        enabled: enabled,
        connected: connected,
      );
      debugPrint('!! ERROR WITH GETTING REPEARTER INFO: CODE $code');
      if (code==300){
        debugPrint('isDIALOG = $isDialog');
        var currentPage = Provider.of<CurrentPage>(context, listen: false);
        debugPrint('currentPAGE = ${currentPage.currentPage}');
        if (isDialog ==false && currentPage.currentPage == 'home') {
          _showMyDialogInit(
              context: context,
              titleString: "Can't Connect",
              bodyString:
              'Could not connect to the CastPak. Make sure you are connected to the CastPak Wi-Fi network and retry.',
              leftButton: 'Ignore',
              rightButton: 'Retry');
          isDialog = true;
        }

      }
    }
  });
  GET()
      .internetReachable(
          token: Provider.of<Token>(context, listen: false).tokenString)
      .then((InternetReachable httpCall) {
    //var routerStatus = Provider.of<RouterStatus>(context, listen: false);
    //debugPrint('RepeaterInfo Call Code: ${httpCall.code.toString()}');
    //debugPrint('Internet Reachable?: ${httpCall.reachable.toString()}');
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    bool reachable = httpCall.reachable ?? false;
    String status = reachable ? 'Connected' : 'Disconnected';
    repeaterStatus.updateReachable(reachable: status);
  });

  POST()
      .modemInfo(token: Provider.of<Token>(context, listen: false).tokenString)
      .then((ModemInfo httpCall) {
    int code = httpCall.code;
    debugPrint('');
    debugPrint('MODEM CALLS');
    if (code == 0) {
      // ignore: non_constant_identifier_names
      String IMEI = httpCall.modems[0].IMEI;
      // ignore: non_constant_identifier_names
      int SIMStatus = httpCall.modems[0].SIM_status;
      String carrier = httpCall.modems[0].carrier;
      int signal = httpCall.modems[0].signal;
      String up = httpCall.modems[0].up;
      debugPrint('    ----MODEM CODE: ${code.toString()}');
      debugPrint('    ----MODEM IMEI: $IMEI');
      debugPrint('    ----MODEM SIM STATUS: ${SIMStatus.toString()}');
      debugPrint('    ----MODEM CARRIER: $carrier');
      debugPrint('    ----MODEM SIGNAL: ${signal.toString()}');
      debugPrint('    ----MODEM UP?: ${up.toString()}');
      var modemStatus = Provider.of<ModemStatus>(context, listen: false);
      modemStatus.updateModemStatus(
          IMEI: IMEI,
          SIM_status: SIMStatus,
          carrier: carrier,
          signal: signal,
          up: up);
      if(SIMStatus.toString() == '-3' && up == 'on'){
        var currentPage = Provider.of<CurrentPage>(context, listen: false);
        if (isDialog ==false && currentPage.currentPage == 'home') {
          _cellSignalDialog(
              context: context,
              titleString: "No Signal",
              bodyString:
              'No cellular signal. Make sure the antennas are connected and retry.',
              buttonText: 'OK',);
          isDialog = true;
        }
      }
    } else {
      debugPrint('!! ERROR WITH GETTING MODEM INFO: CODE 300');
    }
  });
  if(isOnce==false){
    var networkCard = Provider.of<NetworkCard>(context, listen: false);
    networkCard.updateNetworkCard(context);
  }


  GET().encSystemID().then((EncSystemID httpCall) {
    debugPrint('');
    debugPrint('ENCODER CALLS');
    if (httpCall.id != null) {
      debugPrint('Encoder ID: ${httpCall.id}');
    } else {
      debugPrint('!! ERROR WITH GETTING ENCODER ID');
      var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
      encoderStatus.updateStatus(status: 'Disconnected');
    }
  });
  GET().encSystemSettings().then((EncComponents httpCall) {
    //debugPrint('Encoder valid? : ${httpCall.valid}');
    if (httpCall.valid == true) {
      var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
      String valid = (httpCall.valid == true) ? 'Connected' : 'Disconnected';
      debugPrint('    --Encoder connected? : $valid');
      encoderStatus.updateStatus(status: valid);
    } else {
      var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
      encoderStatus.updateStatus(status: 'Disconnected');
      debugPrint('!! ERROR WITH GETTING ENCODER SYSTEM SETTINGS');
    }
  });
  GET().encConfig().then((EncConfig httpCall) {
    if (httpCall.bitrate != null) {
      debugPrint(
          '    --Encoder Bitrate %: ${getVideoQuality(httpCall.bitrate)}');
      debugPrint(
          '    --Encoder Resolution: ${videoResolutions[httpCall.resolution]}');
      var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
      encoderStatus.updateRes(
          resolution: videoResolutions[httpCall.resolution]);
      encoderStatus.updateQuality(
          videoQuality: getVideoQuality(httpCall.bitrate ?? 2000),
          videoQualityDouble: getVideoQualityDouble(httpCall.bitrate ?? 2000));
    } else {
      debugPrint(
          '!! ERROR WITH GETTING ENCODER CONFIG: CODE ${httpCall.code.toString()}');
      var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
      encoderStatus.updateStatus(status: 'Disconnected');
    }
  });
  GET().destSettings().then((DestSettings httpCall) {
    if (httpCall.active != null) {
      debugPrint(
          '    ----Destination Host: ${httpCall.service[0].toUpperCase() + httpCall.service.substring(1)}');
      debugPrint('    ----Destination Account: ${httpCall.type.toString()}');
      debugPrint('    ----Destination Status: ${httpCall.active.toString()}');
      var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
      String type = httpCall.type.toUpperCase();
      String host =
          httpCall.service[0].toUpperCase() + httpCall.service.substring(1);
      String status = (httpCall.active) ? 'Streaming' : 'Disconnected';
      encoderStatus.updateDestination(
          type: type, host: host, streamingStatus: status);
    } else {
      debugPrint(
          '!! ERROR WITH GETTING DESTINATION INFO FROM ENCODER: CODE ${httpCall.code.toString()}');
    }
  });
}

Future<void> _showMyDialogInit(
    {@required context,@required titleString,@required bodyString,@required leftButton,@required rightButton}) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(titleString),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Text(bodyString),
            ],
          ),
        ),
        actions: <Widget>[
          FlatButton(
            child: Text(leftButton),
            onPressed: () {
              isDialog = false;
              Navigator.of(context).pop();
            },
          ),
          FlatButton(
            child: Text(rightButton),
            onPressed: () {
              isDialog = false;
              setBuildCounter(0);
              Navigator.of(context).popAndPushNamed('/initScreen');
            },
          ),
        ],
      );
    },
  );
}

Future<void> _cellSignalDialog(
    {@required context,@required titleString,@required bodyString,@required buttonText}) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(titleString),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Text(bodyString),
            ],
          ),
        ),
        actions: <Widget>[
          FlatButton(
            child: Text(buttonText),
            onPressed: () {
              isDialog = false;
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
