import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/HTTP/GET_HTTP.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'package:castpak_application/HTTP/POST_HTTP.dart';

int buildCounter = 0;

class InitScreen extends StatefulWidget {

  @override

  _InitScreenState createState() => _InitScreenState();
}

class _InitScreenState extends State<InitScreen> {
  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(milliseconds: 700), () {
      buildCounter++;
      debugPrint('BUILD COUNTER: $buildCounter');
      initCalls(context, buildCounter);
    });
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SizedBox(
                width: 85.0,
                child: Image.asset('assets/images/logo_only_transparent.png',
                    fit: BoxFit.contain),
              )
            ],
          ),
        ),
      ),
    );
  }
}
void setBuildCounter(buildNum){
  buildCounter = buildNum;
}

void initCalls(context, buildCounter) {
  if (buildCounter == 1) {
    //UpdateCalls(context: context).once();
    final _initContext = context;
    //debugPrint('FETCHING HELLO');
    GET().hello().then((Hello httpCall) async {
      var routerStatus = Provider.of<RouterStatus>(context, listen: false);
      debugPrint('ROUTER STATUS GET');
      debugPrint('CONNECTED: ${httpCall.connected.toString()}');
      debugPrint('CONFIGURED: ${httpCall.configured.toString()}');
      //String connected = (httpCall.connected)?'Connected':'Disconnected';
      //debugPrint('CONNECTED STATUS: $connected');
      //var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
      //repeaterStatus.updateStatus(status: httpCall.connected);
      if (httpCall.connected == true) {
        if (httpCall.configured == true) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          String _loginPWD = prefs.getString('loginPWD');
          debugPrint('*****ADMIN KEY FROM MEMORY = $_loginPWD*****');
          if (_loginPWD == null) {
            Navigator.pushReplacementNamed(_initContext, '/login');
          } else {
            POST().loginPWD(_loginPWD).then((LoginPWD httpCall) async {
              var tokenString = Provider.of<Token>(context, listen: false);
              debugPrint('Results from Auto Login POST');
              debugPrint('CODE: ${httpCall.code.toString()}');
              if (httpCall.code == 0) {
                tokenString.update(httpCall);
                Navigator.pushReplacementNamed(_initContext, '/home');
              } else {
                Navigator.pushReplacementNamed(_initContext, '/login');
              }
            });
          }
          routerStatus.update(httpCall);
        } else {
          //Goto init pwd
          Navigator.pushReplacementNamed(_initContext, '/initpwd');
          routerStatus.update(httpCall);
        }
      } else {
        //Dialog box
        //debugPrint(_scaffold.currentContext.toString());

        routerStatus.update(httpCall);
        Navigator.pushReplacementNamed(_initContext, '/home');
        _showMyDialogInit(
            context: context,
            titleString: "Can't Connect",
            bodyString:
                'Could not connect to the CastPak. Make sure you are connected to the CastPak Wi-Fi network and retry.',
            leftButton: 'Ignore',
            rightButton: 'Retry');
      }
    });
  }
}

Future<void> _showMyDialogInit(
    {context, titleString, bodyString, leftButton, rightButton}) async {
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
              Navigator.of(context).pop();
            },
          ),
          FlatButton(
            child: Text(rightButton),
            onPressed: () {
              buildCounter = 0;
              Navigator.of(context).popAndPushNamed('/initScreen');
            },
          ),
        ],
      );
    },
  );
}
