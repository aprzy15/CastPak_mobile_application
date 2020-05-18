import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/GET.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:provider/provider.dart';

int buildCounter = 0;

class InitScreen extends StatefulWidget {
  @override
  _InitScreenState createState() => _InitScreenState();
}

class _InitScreenState extends State<InitScreen> {
  @override
  Widget build(BuildContext context) {
    buildCounter++;
    debugPrint(buildCounter.toString());
    initCalls(context, buildCounter);
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                'assets/images/logo_only_transparent.png',
                height: 85.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void initCalls(context, buildCounter) {
  if (buildCounter == 1) {
    final _initContext = context;
    Get().fetchHello().then((Hello httpCall) {
      var routerStatus = Provider.of<RouterStatus>(context, listen: false);
      if (httpCall.connected == true) {
        if (httpCall.configured == true) {
          //Goto login screen
          Navigator.pushReplacementNamed(_initContext, '/login');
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
        _showMyDialog(context);
      }
    });
  }
}

//TODO: Finish Dialog box and add retry button to attempt to reconnect
Future<void> _showMyDialog(context) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('AlertDialog Title'),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Text('This is a demo alert dialog.'),
              Text('Would you like to approve of this message?'),
            ],
          ),
        ),
        actions: <Widget>[
          FlatButton(
            child: Text('Approve'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
