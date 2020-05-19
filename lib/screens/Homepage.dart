import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/Widgets/StreamStatusCard.dart';
import 'package:castpak_application/Widgets/SettingsCard.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Stack(
        alignment: Alignment.topCenter,
        children: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Container(
                height: 150,
                child: Padding(
                  padding: EdgeInsets.all(13.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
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
                              color: Colors.white,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.more_vert,
                                color: Colors.white, size: 30.0),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.0),
                      topRight: Radius.circular(20.0),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 13.0, right: 13.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(height: 50.0),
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
                                subAns3: Consumer<RouterStatus>(
                                    builder: (context, routerStatus, child) {
                                  return Text(routerStatus.connected,
                                      style: kSettingsIDTextStyle);
                                }),
                                routeName: '/network',
                              ), //Network Settings
                              SizedBox(height: 10.0),
                              SettingsCard(
                                title: 'Stream Settings',
                                subtitle1: 'Resolution',
                                subtitle2: 'Quality',
                                subtitle3: 'Status',
                                subAns1: '1080p',
                                subAns2: '100%',
                                subAns3:
                                    Text('Test', style: kSettingsIDTextStyle),
                                routeName: '/stream',
                              ),
                              SizedBox(height: 10.0),
                              SettingsCard(
                                title: 'Destination Settings',
                                subtitle1: 'Host',
                                subtitle2: 'Account Name',
                                subtitle3: 'Status',
                                subAns1: 'YouTube',
                                subAns2: 'aprzy15',
                                subAns3:
                                    Text('Test', style: kSettingsIDTextStyle),
                                routeName: '/destination',
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 25.0),
                      ],
                    ),
                  ),
                ),
              )
            ],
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
