import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:flutter/material.dart';
import 'package:castpak_application/Widgets/SettingsCard.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/HTTP/UpdateCalls.dart';
import 'package:castpak_application/Widgets/AlertDialogs.dart';

int homeBuildCounter = 0;
// ignore: non_constant_identifier_names
String SSID;

double topBoxHeight =  130;

class Homepage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      var currentPage = Provider.of<CurrentPage>(context, listen: false);
      currentPage.updateCurrentPage('home');
    });
    debugPrint('Media query height  = ${MediaQuery.of(context).size.height.toString()}');
    double bottomBoxHeight = MediaQuery.of(context).size.height - topBoxHeight;
    homeBuildCounter = homeBuildCounter + 1;
    debugPrint('# of build of homepage: ${homeBuildCounter.toString()}');
    debugPrint(
        'PROVIDER OF: ${Provider.of<RepeaterStatus>(context, listen: false).ssid}');
    SSID = Provider.of<RepeaterStatus>(context, listen: false).ssid;
    debugPrint('SSID: $SSID');
    String token = Provider.of<Token>(context, listen: false).tokenString;
    if (token != null) {
      UpdateCalls(context: context).once();
      if (homeBuildCounter == 1) {
        UpdateCalls(context: context).start();
      }
    }
    //Periodic Update calls
    debugPrint('On Home Page');
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Stack(
        alignment: Alignment.topCenter,
        children: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Container(
                height: topBoxHeight,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal:13.0,vertical: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                          PopupMenuButton(
                            icon: Icon(
                              Icons.more_vert,
                              color: Colors.white,
                              size: 30.0,
                            ),
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 1,
                                child: Text('Change Wifi Password'),
                              ),
                              PopupMenuItem(
                                value: 2,
                                child: Text('Change Admin Password'),
                              ),
                              PopupMenuItem(
                                value: 3,
                                child: Text('Change Network Name'),
                              ),
                              PopupMenuItem(
                                value: 4,
                                child: Text('Help'),
                              ),
                            ],
                            onSelected: (selected) {
                              switch (selected) {
                                case 1:
                                  {
                                    showWifiPasswordDialog(context);
                                  }
                                  break;
                                case 2:
                                  {
                                    showAdminPasswordDialog(context);
                                  }
                                  break;
                                case 3:
                                  {
                                    showNetworkNameDialog(context);
                                  }
                                  break;
                                case 4:
                                  {
                                    showWifiPasswordDialog(context);
                                  }
                                  break;
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: NotificationListener<OverscrollIndicatorNotification>(
                  onNotification: (OverscrollIndicatorNotification overScroll) {
                    overScroll.disallowGlow();
                    return false;
                  },
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    physics: ClampingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: bottomBoxHeight,
                      ),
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
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 25,horizontal: 5),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'Device Settings',
                                  style: TextStyle(
                                    fontFamily: 'OpenSans',
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black54,
                                  ),
                                ),
                                SizedBox(height: 5.0),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      SettingsCard(
                                        onTap: () {
                                          Navigator.pushNamed(context, '/network');
                                        },
                                        title: 'Network Settings',
                                        subtitle1: 'Type',
                                        subtitle2: 'Network',
                                        subtitle3: 'Status',
                                        subAns1: Consumer<NetworkCard>(
                                          builder: (context, networkCard, child) {
                                            return Text(networkCard.type ?? 'N/A',
                                                style: kSettingsIDTextStyle);
                                          },
                                        ),
                                        subAns2: Consumer<NetworkCard>(
                                          builder: (context, networkCard, child) {
                                            return Text(
                                                networkCard.network ?? 'N/A',
                                                style: kSettingsIDTextStyle);
                                          },
                                        ),
                                        subAns3: Consumer<NetworkCard>(
                                          builder: (context, networkCard, child) {
                                            return Text(networkCard.status ?? 'N/A',
                                                style: kSettingsIDTextStyle);
                                          },
                                        ),
                                        configured: Consumer<RepeaterStatus>(
                                            builder:
                                                (context, repeaterStatus, child) {
                                          return (repeaterStatus.reachable ==
                                                  'Connected')
                                              ? Container(color: Color(0xFF14D800))
                                              : Container(color: Color(0xFFFF0000));
                                        }),
                                      ), //Network Settings
                                      SizedBox(height: 5.0),
                                      SettingsCard(
                                        onTap: () {
                                          Navigator.pushNamed(context, '/stream');
                                        },
                                        title: 'Stream Setting',
                                        subtitle1: 'Resolution',
                                        subtitle2: 'Quality',
                                        subtitle3: 'Status',
                                        subAns1: Consumer<EncoderStatus>(
                                          builder: (context, encoderStatus, child) {
                                            return Text(
                                                encoderStatus.resolution ?? 'N/A',
                                                style: kSettingsIDTextStyle);
                                          },
                                        ),
                                        subAns2: Consumer<EncoderStatus>(
                                          builder: (context, encoderStatus, child) {
                                            return Text(
                                                encoderStatus.videoQuality ?? 'N/A',
                                                style: kSettingsIDTextStyle);
                                          },
                                        ),
                                        subAns3: Consumer<EncoderStatus>(
                                          builder: (context, encoderStatus, child) {
                                            return Text(
                                                encoderStatus.status ?? 'Disconnected',
                                                style: kSettingsIDTextStyle);
                                          },
                                        ),
                                        configured: Consumer<EncoderStatus>(
                                          builder: (context, encoderStatus, child) {
                                            return (encoderStatus.status ==
                                                    'Connected')
                                                ? Container(
                                                    color: Color(0xFF14D800))
                                                : Container(
                                                    color: Color(0xFFFF0000));
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 5.0),
                                      SettingsCard(
                                        onTap: () {
                                          Navigator.pushNamed(
                                              context, '/destination');
                                        },
                                        title: 'Destination Settings',
                                        subtitle1: 'Type',
                                        subtitle2: 'Host',
                                        subtitle3: 'Status',
                                        subAns1: Consumer<EncoderStatus>(
                                          builder: (context, encoderStatus, child) {
                                            return Text(encoderStatus.type ?? 'N/A',
                                                style: kSettingsIDTextStyle);
                                          },
                                        ),
                                        subAns2: Consumer<EncoderStatus>(
                                          builder: (context, encoderStatus, child) {
                                            return Text(encoderStatus.host ?? 'N/A',
                                                style: kSettingsIDTextStyle);
                                          },
                                        ),
                                        subAns3: Consumer<EncoderStatus>(
                                          builder: (context, encoderStatus, child) {
                                            return Text(
                                                encoderStatus.streamingStatus ??
                                                    'N/A',
                                                style: kSettingsIDTextStyle);
                                          },
                                        ),
                                        configured: Consumer<EncoderStatus>(
                                          builder: (context, encoderStatus, child) {
                                            return (encoderStatus.streamingStatus ==
                                                    'Streaming')
                                                ? Container(
                                                    color: Color(0xFF14D800))
                                                : Container(
                                                    color: Color(0xFFFF0000));
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
                top: 120.0, left: 13.0, right: 13.0, bottom: 10),
            child: null//StreamStatusCard(),
            ///Stream Status card
          ), //Card
        ],
      ),
    );
  }
}
//Text(subAns1, style: kSettingsIDTextStyle),\
