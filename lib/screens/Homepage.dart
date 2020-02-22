import 'package:flutter/material.dart';
import 'package:castpak_application/Widgets/StreamStatusCard.dart';
import 'package:castpak_application/Widgets/SettingsCard.dart';
import 'package:castpak_application/Design_Elements/constants.dart';

class Homepage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Container(
            color: Theme.of(context).primaryColor,
            child: Column(
              children: <Widget>[
                Expanded(
                  flex: 185,
                  child: Material(
                    elevation: 5.0,
                    child: Container(
                      decoration: kBackgroundGradient,
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 13.0, right: 13.0, top: 50.0),
                        child: Column(
                          children: <Widget>[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Text(
                                  'Dashboard',
                                  style: TextStyle(
                                    fontFamily: 'OpenSans',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 24.0,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.more_vert,
                                      color: Theme.of(context).primaryColor,
                                      size: 30.0),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 35,
                ),
                Expanded(
                  flex: 485,
                  child: Container(
                    color: Theme.of(context).primaryColor,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 13.0, right: 13.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          SizedBox(height: 45.0),
                          Text(
                            'Device Settings',
                            style: TextStyle(
                              fontFamily: 'OpenSans',
                              fontSize: 16.0,
                              fontWeight: FontWeight.w700,
                              color: Colors.black54,
                            ),
                          ),
                          SizedBox(height: 7.0),
                          SettingsCard(), //Network Settings
                          SizedBox(height: 20.0),
                          SettingsCard(),
                          SizedBox(height: 20.0),
                          SettingsCard(),
                          SizedBox(
                            height: 10.0,
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                top: 112.0, left: 13.0, right: 13.0, bottom: 540),
            child: StreamStatusCard(),
          ), //Card
        ],
      ),
    );
  }
}
