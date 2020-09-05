import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud/modal_progress_hud.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/HTTP/POST_HTTP.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';

const flex1 = 8;
const flex2 = 1;
bool manual = false;
bool _loading = false;

//TODO: Cellular Subpage design
class CellularSubPage extends StatefulWidget {
  @override
  _CellularSubPageState createState() => _CellularSubPageState();
}

class _CellularSubPageState extends State<CellularSubPage> {
  @override
  Widget build(BuildContext context) {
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
                      child: FlatButton(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.0)),
                        color: Color(0xFFFF9800),
                        textColor: Colors.white,
                        disabledColor: Colors.grey,
                        disabledTextColor: Colors.black,
                        padding: EdgeInsets.all(8.0),
                        splashColor: Color(0xFFFFE0B2),
                        onPressed: () async {
                          setState(() {
                            manual = false;
                            _loading = true;
                          });
                          debugPrint('=====POSTING=====');
                          String token =
                              Provider.of<Token>(context, listen: false)
                                  .tokenString;
                          bool enabled = Provider.of<RepeaterStatus>(context,
                                  listen: false)
                              .enabled;
                          if (enabled == true) {
                            String ssid = Provider.of<RepeaterStatus>(context,
                                    listen: false)
                                .ssid;
                            await POST()
                                .repeaterEnable(
                                    token: token, ssid: ssid, enable: false)
                                .then((RepeaterEnable httpCall) {
                              debugPrint(
                                  '==================REPEATER ENABLE RESPONSE CODE: ${httpCall.code.toString()}');
                            });
                          }
                          await POST()
                              .autoModem(
                                  token:
                                      Provider.of<Token>(context, listen: false)
                                          .tokenString)
                              .then((AutoModem httpCall) {
                            debugPrint('============');
                            debugPrint(
                                'AUTO MODEM RESPONSE CODE: ${httpCall.code}');
                            debugPrint('============');
                          });
                          Navigator.of(context).pop();
                          _loading = false;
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
                      ),
                    ),
                    Expanded(
                      flex: flex2,
                      child: Container(),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 80.0),
                      child: FlatButton(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.0)),
                        disabledColor: Colors.grey,
                        disabledTextColor: Colors.black,
                        padding: EdgeInsets.all(8.0),
                        splashColor: Color(0xFFFFE0B2),
                        onPressed: () async {
                          setState(() {
                            manual = true;
                          });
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
                      ),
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
