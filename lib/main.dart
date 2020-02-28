import 'package:castpak_application/screens/NetworkSettingScreen.dart';
import 'package:flutter/material.dart';
import 'screens/Homepage.dart';
import 'screens/DestinationScreenSettings.dart';
import 'screens/StreamSettingsScreen.dart';

void main() => runApp(CastPakApp());

class CastPakApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData().copyWith(
        primaryColor: Color(0xFFFF9800), //Colors.white,
        primaryColorDark: Color(0xFFF57C00),
        primaryColorLight: Color(0xFFFFE0B2),
        accentColor: Colors.blueAccent, // Color(0xCCed8f03),
        primaryTextTheme: TextTheme(
          body1: TextStyle(
            color: Color(0xFF212121),
          ),
          subtitle: TextStyle(
            color: Color(0xFF757575),
          ),
        ),
        dividerColor: Color(0xFFBDBDBD),
        iconTheme: IconThemeData(
          color: Color(0xFF212121),
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: '/home',
      routes: {
        '/home': (context) => Homepage(),
        '/network': (context) => NetworkSettingsScreen(),
        '/destination': (context) => DestinationScreenSettings(),
        '/stream': (context) => StreamSettingsScreen(),
      },
    );
  }
}
