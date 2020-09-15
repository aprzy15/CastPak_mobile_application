import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:modal_progress_hud/modal_progress_hud.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:castpak_application/HTTP/UpdateCalls.dart';
import 'package:castpak_application/HTTP/POST_HTTP.dart';
import 'package:shared_preferences/shared_preferences.dart';


bool _loading = false;

class Login extends StatefulWidget {
  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    String password = '';
    debugPrint('On Login  page');
    return SafeArea(
      child: Scaffold(
        body: ModalProgressHUD(
          inAsyncCall: _loading,
          opacity: 0.15,
          color: Color(0xFFFF9800),
          child: Padding(
            padding: const EdgeInsets.all(40.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    width: 85.0,
                    child: Hero(
                      tag: 'logo',
                      child: Image.asset(
                          'assets/images/logo_only_transparent.png',
                          fit: BoxFit.contain),
                    ),
                  ),
                  SizedBox(height: 30.0),
                  Text(
                    'Login',
                    style: kSettingsTitleTextStyle.copyWith(fontSize: 25),
                  ),
                  SizedBox(height: 25.0),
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
                  SizedBox(height: 25.0),
                  FlatButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    color: Theme.of(context).accentColor,
                    textColor: Colors.white,
                    padding: EdgeInsets.all(12.0),
                    splashColor: Colors.white.withOpacity(0.35),
                    onPressed: () {
                      setState(() {
                        _loading = true;
                      });
                      POST().loginPWD(password).then((LoginPWD httpCall) async {
                        var tokenString =
                            Provider.of<Token>(context, listen: false);
                        debugPrint('Results from Login POST');
                        debugPrint('CODE: ${httpCall.code.toString()}');
                        if (httpCall.code == 0) {
                          tokenString.update(httpCall);
                          //await getRouterInfo(context: context);
                          UpdateCalls(context: context).once();
                          Future.delayed(const Duration(seconds: 1), () {
                            NetworkCard().updateNetworkCard(context);
                            Future.delayed(const Duration(seconds: 1), () async {
                              SharedPreferences prefs = await SharedPreferences.getInstance();
                              await prefs.setString('loginPWD', password);
                              debugPrint('*****SETTING PWD IN MEMORY TO: $password*****');
                              Navigator.pushReplacementNamed(context, '/home');
                              _loading = false;
                            });
                          });

                        } else if (httpCall.code == -9 || httpCall.code == -4) {
                          ///Show Error Dialog box
                          _showMyDialog(
                              context: context,
                              titleString: 'Incorrect Password',
                              bodyString:
                                  'The password you entered is incorrect. Please try again.',
                              buttonText: 'OK');
                        }
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 40, right: 40),
                      child: Text(
                        'Apply',
                        style: TextStyle(
                          fontFamily: 'OpenSans',
                          fontSize: 18.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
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
    );
  }
}

Future<void> _showMyDialog(
    {context, titleString, bodyString, buttonText}) async {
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
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
