import 'package:flutter/material.dart';
import 'package:castpak_application/screens/Homepage.dart';

void main() => runApp(CastPakApp());

class CastPakApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData().copyWith(
        primaryColor: Colors.white,
        accentColor: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: Homepage(),
    );
  }
}
