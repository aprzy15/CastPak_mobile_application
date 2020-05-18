import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/GET.dart';
import 'package:castpak_application/Widgets/WifiSubpage.dart';
import 'package:castpak_application/Widgets/CellularSubpage.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:provider/provider.dart';

class InitScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    initCalls(context);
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

  void initCalls(context) {
    var routerStatus = Provider.of<RouterStatus>(context);
    //var routerStatus = RouterStatus();
    Get().fetchHello().then((Hello httpCall) {
      //debugPrint(routerStatus.connectedStatus.toString());
      if (httpCall.connected == true) {
        if (httpCall.configured == true) {
          //Goto login scree
          Navigator.pushReplacementNamed(context, '/login');
          routerStatus.update(httpCall);
        } else {
          //Goto init pwd
          Navigator.pushReplacementNamed(context, '/initpwd');
          routerStatus.update(httpCall);
        }
      } else {
        //Dialog box
        Navigator.pushReplacementNamed(context, '/home');
        routerStatus.update(httpCall);
      }
    });
  }
}

class RouterStatus extends ChangeNotifier {
  RouterStatus();
  bool _connected;
  bool _configured;

  Future<void> update(Hello httpCall) async {
    _connected = httpCall.connected;
    _configured = httpCall.configured;
    debugPrint(_connected.toString());
    notifyListeners();
  }

  bool get connected => _connected;
  bool get configured => _configured;
}
