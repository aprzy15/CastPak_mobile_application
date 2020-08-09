import 'dart:ffi';

import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:flutter/material.dart';

class SettingsCard extends StatefulWidget {
  final String title;
  final Widget configured;
  final String subtitle1;
  final String subtitle2;
  final String subtitle3;
  final String subAns1;
  final Widget subAns2;
  final Widget subAns3;
  final VoidCallback onTap;
  SettingsCard({
    @required this.title,
    @required this.subtitle1,
    @required this.subtitle2,
    @required this.subtitle3,
    @required this.subAns1,
    @required this.subAns2,
    @required this.subAns3,
    @required this.configured,
    @required this.onTap,
  });
  @override
  _SettingsCardState createState() {
    return _SettingsCardState(
      title: title,
      subtitle1: subtitle1,
      subtitle2: subtitle2,
      subtitle3: subtitle3,
      subAns1: subAns1,
      subAns2: subAns2,
      subAns3: subAns3,
      configured: configured,
      onTap:(){ onTap();}
    );
  }
}

class _SettingsCardState extends State<SettingsCard> {
  Widget configured;
  String title;
  String subtitle1;
  String subtitle2;
  String subtitle3;
  String subAns1;
  Widget subAns2;
  Widget subAns3;
  final VoidCallback onTap;
  _SettingsCardState(
      {this.title,
      this.subtitle1,
      this.subtitle2,
      this.subtitle3,
      this.subAns1,
      this.subAns2,
      this.subAns3,
      this.configured,
      this.onTap});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        child: Card(
          elevation: 5.0,
          child: InkWell(
            splashColor: Colors.grey.withAlpha(kSplashAlpha),
            onTap: () {
              onTap();
              //Navigator.pushNamed(context, routeName);
            },
            child: Row(
              children: <Widget>[
                SizedBox(
                  width: 10.0,
                  child: configured,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(title, style: kSettingsTitleTextStyle),
                        CPDividerLine(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(subtitle1,
                                    style: kSettingSubTitleTextStyle),
                                Text(subAns1, style: kSettingsIDTextStyle),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(subtitle2,
                                    style: kSettingSubTitleTextStyle),
                                subAns2
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(subtitle3,
                                    style: kSettingSubTitleTextStyle),
                                subAns3,
                              ],
                            ),
                          ],
                        ),
                      ],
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
