import 'package:castpak_application/screens/InitScreen.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/screens/Login.dart';
import 'package:castpak_application/screens/InitPwd.dart';
import 'package:castpak_application/screens/Homepage.dart';
import 'package:castpak_application/screens/NetworkSettingScreen.dart';
import 'package:castpak_application/screens/DestinationScreenSettings.dart';
import 'package:castpak_application/screens/StreamSettingsScreen.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';

void main() => runApp(CastPakApp());

class CastPakApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<RouterStatus>(
            create: (context) => RouterStatus()),
        ChangeNotifierProvider<Token>(create: (context) => Token()),
        ChangeNotifierProvider<NetworkSubScreen>(
            create: (context) => NetworkSubScreen()),
        ChangeNotifierProvider<RepeaterStatus>(
            create: (context) => RepeaterStatus()),
        ChangeNotifierProvider<EncoderStatus>(
            create: (context) => EncoderStatus()),
        ChangeNotifierProvider<ModemStatus>(
            create: (context) => ModemStatus()),
        ChangeNotifierProvider<NetworkCard>(
            create: (context) => NetworkCard()),
        ChangeNotifierProvider<CurrentPage>(
            create: (context) => CurrentPage()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData().copyWith(
          primaryColor: Color(0xFFFF9800), //Colors.white,
          primaryColorDark: Color(0xFFF57C00),
          primaryColorLight: Color(0xFFFFE0B2),
          accentColor: Colors.orange, // Color(0xCCed8f03),
          primaryTextTheme: TextTheme(
            bodyText2: TextStyle(
              color: Color(0xFF212121),
            ),
            subtitle2: TextStyle(
              color: Color(0xFF757575),
            ),
          ),
          dividerColor: Color(0xFFBDBDBD),
          iconTheme: IconThemeData(
            color: Color(0xFF212121),
          ),
          scaffoldBackgroundColor: Colors.white,
        ),
        initialRoute: '/initScreen',
        routes: {
          '/initScreen': (context) => InitScreen(),
          '/login': (context) => Login(),
          '/initpwd': (context) => InitPwd(),
          '/home': (context) => Homepage(),
          '/network': (context) => NetworkSettingsScreen(),
          '/destination': (context) => DestinationScreenSettings(),
          '/stream': (context) => StreamSettingsScreen(),
        },
      ),
    );
  }
}
