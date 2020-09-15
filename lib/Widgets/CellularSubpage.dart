import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud/modal_progress_hud.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/HTTP/NetworkCalls.dart';
import 'package:flutter/cupertino.dart';
import 'dart:async';


const flex1 = 8;
const flex2 = 1;
bool manual = false;
bool _loading = false;
String apn;

class CellularSubPage extends StatefulWidget {
  @override
  _CellularSubPageState createState() => _CellularSubPageState();
}

class _CellularSubPageState extends State<CellularSubPage> {
  @override
  Widget build(BuildContext context) {
    if (ModalRoute.of(context).isCurrent == true) {
      var currentPage = Provider.of<CurrentPage>(context, listen: false);
      currentPage.updateCurrentPage('cell');
    }
    // _loading = false;
    final double boxHeight = MediaQuery.of(context).size.height - 300;
    debugPrint('On Cellular Subpage');
    return ModalProgressHUD(
      inAsyncCall: _loading,
      opacity: 0.15,
      color: Color(0xFFFF9800),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.0),
            topRight: Radius.circular(20.0),
          ),
        ),
        child: NotificationListener<OverscrollIndicatorNotification>(
          onNotification: (OverscrollIndicatorNotification overScroll) {
            overScroll.disallowGlow();
            return false;
          },
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            physics: ClampingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 40),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: boxHeight,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(bottom: 10.0),
                            child: Text(
                              'Carrier',
                              style: TextStyle(
                                fontFamily: 'OpenSans',
                                fontSize: 16.0,
                                fontWeight: FontWeight.w700,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                          Consumer<ModemStatus>(
                            builder: (context, modemStatus, child) {
                              return TextField(
                                onChanged: (text) {
                                  debugPrint('changing');
                                },
                                enabled: false,
                                obscureText: false,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(),
                                  labelText: modemStatus.carrier,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: flex1,
                      child: Container(),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(bottom: 10.0),
                            child: Text(
                              'IMEI',
                              style: TextStyle(
                                fontFamily: 'OpenSans',
                                fontSize: 16.0,
                                fontWeight: FontWeight.w700,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                          Consumer<ModemStatus>(
                            builder: (context, modemStatus, child) {
                              return TextField(
                                onChanged: (text) {
                                  debugPrint('changing');
                                },
                                enabled: false,
                                obscureText: false,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(),
                                  labelText: modemStatus.IMEI,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: flex1,
                      child: Container(),
                    ),
                    (manual == true)
                        ? Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                Padding(
                                  padding: EdgeInsets.only(bottom: 10.0),
                                  child: Text(
                                    'APN',
                                    style: TextStyle(
                                      fontFamily: 'OpenSans',
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ),
                                TextField(
                                  onChanged: (text) {
                                    apn = text;
                                    debugPrint('changing');
                                  },
                                  enabled: true,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    labelText: 'Access Point Name',
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Container(),
                    Expanded(
                      flex: flex1,
                      child: Container(),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: (manual == false)?AutoMajorButton(update: (bool manualBool, bool loadingBool){
                        setState(() {
                          manual = manualBool;
                          _loading = loadingBool;
                        });
                      },
                      pop: (){
                        Navigator.of(context).pop();
                      },):ManMajorButton(update: (bool manualBool, bool loadingBool){
                        setState(() {
                          manual = manualBool;
                          _loading = loadingBool;
                        });
                      },
                      pop: (){
                        Navigator.of(context).pop();
                      },),
                    ),
                    Expanded(
                      flex: flex2,
                      child: Container(),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 80.0),
                      child: (manual == false)?AutoMinorButton(update: (){
                        setState(() {
                          manual = true;
                        });
                      },):ManMinorButton(update: (){
                        setState(() {
                          manual = false;
                        });
                      },),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AutoMajorButton extends StatelessWidget {
  final Function update;
  final Function pop;
  AutoMajorButton({@required this.update, @required this.pop});
  @override
  Widget build(BuildContext context) {
    return FlatButton(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7.0)),
      color: Color(0xFFFF9800),
      textColor: Colors.white,
      disabledColor: Colors.grey,
      disabledTextColor: Colors.black,
      padding: EdgeInsets.all(8.0),
      splashColor: Color(0xFFFFE0B2),
      onPressed: () async {
        /// ====== AUTO SETUP MODEM
        update(false, true);
        debugPrint('=====POSTING=====');
        bool enabled = Provider.of<RepeaterStatus>(context,
            listen: false)
            .enabled;
        if (enabled == true) {
          String ssid = Provider.of<RepeaterStatus>(context,
              listen: false)
              .ssid;
          Repeater().enable(
              context: context, ssid: ssid, enabled: false);
          Future.delayed(const Duration(seconds: 2), () {
            Modem().autoSetup(context: context);
          });
        } else {
          Modem().autoSetup(context: context);
        }
        Future.delayed(const Duration(seconds: 15), () {
          pop();
          _loading = false;
        });
      },
      child: Text(
        "Auto Setup",
        style: TextStyle(
          fontFamily: 'OpenSans',
          fontWeight: FontWeight.w400,
          fontSize: 22.0,
          color: Colors.white,
        ),
      ),
    );
  }
}

class ManMajorButton extends StatelessWidget {
  final Function update;
  final Function pop;
  ManMajorButton({@required this.update, @required this.pop});
  @override
  Widget build(BuildContext context) {
    return FlatButton(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7.0)),
      color: Color(0xFFFF9800),
      textColor: Colors.white,
      disabledColor: Colors.grey,
      disabledTextColor: Colors.black,
      padding: EdgeInsets.all(8.0),
      splashColor: Color(0xFFFFE0B2),
      onPressed: () async {
        /// ====== MANUAL SETUP MODEM
        update(false, true);
        debugPrint('=====POSTING=====');
        bool enabled = Provider.of<RepeaterStatus>(context,
            listen: false)
            .enabled;
        if (enabled == true) {
          String ssid = Provider.of<RepeaterStatus>(context,
              listen: false)
              .ssid;
          Repeater().enable(
              context: context, ssid: ssid, enabled: false);
          Future.delayed(const Duration(seconds: 2), () {
            Modem().set(context: context, apn: apn); //Manual
          });
        } else {
          debugPrint('SETTING MODEM');
          Modem().set(context: context, apn: apn);
        }
        Future.delayed(const Duration(seconds: 15), () {
          debugPrint('POPPING');
          pop();
          _loading = false;
        });
      },
      child: Text(
        "Apply",
        style: TextStyle(
          fontFamily: 'OpenSans',
          fontWeight: FontWeight.w400,
          fontSize: 22.0,
          color: Colors.white,
        ),
      ),
    );
  }
}

class AutoMinorButton extends StatelessWidget {
  final Function update;
  AutoMinorButton({this.update});
  @override
  Widget build(BuildContext context) {
    return FlatButton(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7.0)),
      disabledColor: Colors.grey,
      disabledTextColor: Colors.black,
      padding: EdgeInsets.all(8.0),
      splashColor: Color(0xFFFFE0B2),
      onPressed: () async {
        //TODO: Manual Modem on pressed
        //Modem().set(context: context, apn: apn);
        update();
      },
      child: Text(
        "Manual Setup",
        style: TextStyle(
          fontFamily: 'OpenSans',
          fontWeight: FontWeight.w400,
          fontSize: 18.0,
          color: Color(0xFFFF9800),
        ),
      ),
    );
  }
}

class ManMinorButton extends StatelessWidget {
  final Function update;
  ManMinorButton({this.update});
  @override
  Widget build(BuildContext context) {
    return FlatButton(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7.0)),
      disabledColor: Colors.grey,
      disabledTextColor: Colors.black,
      padding: EdgeInsets.all(8.0),
      splashColor: Color(0xFFFFE0B2),
      onPressed: () async {
        //TODO: Manual Modem on pressed
        //Modem().set(context: context, apn: apn);
        update();
      },
      child: Text(
        "Auto Setup",
        style: TextStyle(
          fontFamily: 'OpenSans',
          fontWeight: FontWeight.w400,
          fontSize: 18.0,
          color: Color(0xFFFF9800),
        ),
      ),
    );
  }
}