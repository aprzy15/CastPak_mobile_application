import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/Widgets/WifiSubpage.dart';

//TODO: Finish WifiJoin Design and functionality
class WifiJoin extends StatelessWidget {
  final Network network;
  WifiJoin({@required this.network});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(60.0),
        child: Container(
          color: Colors.white,
        ),
      ),
    );
  }
}
