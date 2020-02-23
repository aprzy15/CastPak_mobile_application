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
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Container(
                  height: 150,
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
                Expanded(
                  child: Container(
                    color: Theme.of(context).primaryColor,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 13.0, right: 13.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(height: 60.0),
                          Text(
                            'Device Settings',
                            style: TextStyle(
                              fontFamily: 'OpenSans',
                              fontSize: 16.0,
                              fontWeight: FontWeight.w700,
                              color: Colors.black54,
                            ),
                          ),
                          SizedBox(height: 10.0),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                SettingsCard(
                                  title: 'Network Settings',
                                  subtitle1: 'Type',
                                  subtitle2: 'Network',
                                  subtitle3: 'Status',
                                  subAns1: 'Wi-Fi',
                                  subAns2: 'ARRIS-28C',
                                  subAns3: 'Disconnected',
                                ), //Network Settings
                                SizedBox(height: 30.0),
                                SettingsCard(
                                  title: 'Stream Settings',
                                  subtitle1: 'Resolution',
                                  subtitle2: 'Quality',
                                  subtitle3: 'Status',
                                  subAns1: '1080p',
                                  subAns2: '100%',
                                  subAns3: 'Disconnected',
                                ),
                                SizedBox(height: 30.0),
                                SettingsCard(
                                  title: 'Destination Settings',
                                  subtitle1: 'Host',
                                  subtitle2: 'Account Name',
                                  subtitle3: 'Status',
                                  subAns1: 'YouTube',
                                  subAns2: 'aprzy15',
                                  subAns3: 'Disconnected',
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 50.0),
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
                top: 120.0, left: 13.0, right: 13.0, bottom: 10),
            child: StreamStatusCard(),
          ), //Card
        ],
      ),
    );
  }
}
