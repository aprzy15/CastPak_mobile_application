import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/GET.dart';
import 'package:castpak_application/Widgets/WifiSubpage.dart';
import 'package:castpak_application/Widgets/CellularSubpage.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:provider/provider.dart';

class InitScreen extends StatefulWidget {
  @override
  _InitScreenState createState() => _InitScreenState();
}

class _InitScreenState extends State<InitScreen> {
  @override
  void initState() {
    initCalls(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
    fetchHello().then((Hello val) {
      if (val.connected == true) {
        if (val.configured == true) {
          //Goto login scree
          Navigator.pushNamed(context, '/login');
        } else {
          //Goto init pwd
          Navigator.pushNamed(context, '/initpwd');
        }
      } else {
        //Dialog box
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Cannot Connect'),
              content: Text(
                  'Make sure you are connected to the CastPak network and try again'),
              actions: <Widget>[
                FlatButton(
                  child: Text('Retry'),
                  onPressed: () {
                    Navigator.of(context).pop();
                    setState(() {
                      initCalls(context);
                    });
                    //Navigator.of(context).pop();
                  },
                ),
                FlatButton(
                  child: Text('Close'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            );
          },
        );
      }
    });
  }
}
