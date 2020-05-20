import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:castpak_application/HTTP/HTTP.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';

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
        body: Padding(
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
                    POST().loginPWD(password).then((LoginPWD httpCall) {
                      var tokenString =
                          Provider.of<Token>(context, listen: false);
                      if (httpCall.code == 0) {
                        tokenString.update(httpCall);
                        Navigator.pushReplacementNamed(context, '/home');
                      } else {
                        ///Show Error Dialog box
                        //TODO: InitPWD error dialog box
                        //try again or reset the router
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
    );
  }
}
