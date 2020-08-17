import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/Widgets/WifiSubpage.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:castpak_application/Widgets/WifiSubpage.dart';
import 'package:castpak_application/HTTP/NetworkCalls.dart';
import 'package:modal_progress_hud/modal_progress_hud.dart';

double colSpace = 20.0;
String password = '';
bool _loading = false;

class WifiJoin extends StatefulWidget {
  final Key key;
  final Network network;
  WifiJoin({@required this.network, @required this.key});

  @override
  _WifiJoinState createState() => _WifiJoinState();
}

class _WifiJoinState extends State<WifiJoin> {
  @override
  Widget build(BuildContext context) {
    debugPrint('On WifiJoin Page with ${widget.network.ssid}');
    return ModalProgressHUD(
      inAsyncCall: _loading,
      opacity: 0.15,

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: (widget.network.encrypt == 'none')
          ? nonEncryptedLogin(context)
          : encryptedLogin(context),
      ),
    );
  }

  Widget nonEncryptedLogin(context) {
    return Column(
      children: <Widget>[
        SizedBox(height: 10),
        FlatButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          color: Theme.of(context).accentColor,
          textColor: Colors.white,
          padding: EdgeInsets.all(6.0),
          splashColor: Colors.white.withOpacity(0.35),
          onPressed: () {
            //TODO: Loading for non encrypted password
            debugPrint('Posting non encrypted password');
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 1),
            child: Text(
              'Connect',
              style: kSettingsIDTextStyle.copyWith(
                  color: Colors.white, fontSize: 18.0),
            ),
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }

  Widget encryptedLogin(context) {
    return Column(
      children: <Widget>[
        SizedBox(height: colSpace),
        TextField(
          onChanged: (text) {
            password = text;
          },
          obscureText: true,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Password',
          ),
        ),
        SizedBox(height: colSpace),
        FlatButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          color: Theme.of(context).accentColor,
          textColor: Colors.white,
          padding: EdgeInsets.all(6.0),
          splashColor: Colors.white.withOpacity(0.35),
          onPressed: () async {
            debugPrint('SENDING PASSWORD');
            setState(() {
              debugPrint('LOADING.............');
              _loading = true;
            });
            debugPrint('Posting non encrypted password');
            await POST()
                .wifiJoin(
                    network: widget.network,
                    password: password,
                    token:
                        Provider.of<Token>(context, listen: false).tokenString)
                .then((WifiJoinCall httpCall) {
              setState(() {
                _loading = false;
              });
              debugPrint('code is ${httpCall.code}');
              if (httpCall.code == 0 || httpCall.code == 300) {
                //TODO: handle code = 300 which is a null response which means that the router is most likely already connected to that network.
                //TODO: pressing done on the keyboard should be the same as pressing apply
                var repeaterStatus =
                    Provider.of<RepeaterStatus>(context, listen: false);
                repeaterStatus.updateSSID(ssid: widget.network.ssid);
                repeaterStatus.updateStatus(status: true);
                Navigator.pushReplacementNamed(context, '/home');
                debugPrint('Successfully connected');
              }
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 1),
            child: Text(
              'Connect',
              style: kSettingsIDTextStyle.copyWith(
                  color: Colors.white, fontSize: 18.0),
            ),
          ),
        ),
        SizedBox(height: colSpace),
      ],
    );
  }
}
