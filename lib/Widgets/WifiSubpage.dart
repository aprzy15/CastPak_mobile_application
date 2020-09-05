import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:modal_progress_hud/modal_progress_hud.dart';
import 'package:castpak_application/screens/WifiJoin.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:castpak_application/HTTP/NetworkCalls.dart';
import 'package:castpak_application/HTTP/GET_HTTP.dart';
import 'package:castpak_application/HTTP/PUT_HTTP.dart';
import 'package:castpak_application/HTTP/POST_HTTP.dart';

List<Network> networkList = <Network>[];
List<String> wifiSSIDs = <String>[];
List<Icon> securities = <Icon>[];
List<Image> signals = <Image>[];

bool _loading = false;
bool _wifiLoading = false;

int tileSelected;
bool rescan;
int buildCounter;

//TODO: Unable to Connect to network dialog

class WifiSubPage extends StatefulWidget {
  @override
  _WifiSubPageState createState() => _WifiSubPageState();
}

class _WifiSubPageState extends State<WifiSubPage> {
  void initState() {
    buildCounter = 0;
    rescan = false;
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    //String status = repeaterStatus.status;
    //debugPrint('SSID is: ${repeaterStatus.ssid.toString()}');
    //debugPrint('State of Rescan: $rescan');
    if (repeaterStatus.enabled == false || rescan == true || repeaterStatus.enabled == null) {
      debugPrint('DISCONNECTED: SCANNING FOR NETWORKS');
      Future.delayed(const Duration(milliseconds: 700), () async {
        networkList.clear();
        setState(() {
          _loading = true;
        });
        debugPrint('begin get networks');
        await WifiList(context: context, networkList2: networkList)
            .getNetworks();
        debugPrint('done getting networks');
        setState(() {
          _loading = false;
        });
      });
    } else {
      debugPrint('CONNECTED: NOT SCANNING FOR NETWORKS');
      _loading = false;
    }

    super.initState();
  }

  bool connected;
  @override

  /// BUILD METHOD================================
  Widget build(BuildContext context) {
    buildCounter = buildCounter + 1;
    debugPrint('Build count on wifisubpage: ${buildCounter.toString()}');
    //debugPrint('rescan on wifisubpage: ${rescan.toString()}');
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    //debugPrint('SSID on wifisubpage: ${repeaterStatus.ssid.toString()}');
    Future.delayed(const Duration(milliseconds: 100), () {
      if (repeaterStatus.enabled == true && rescan == false && buildCounter == 1) {
        debugPrint('conditions met');
        //_connectedWifiDialog(context: context,SSID:repeaterStatus.ssid.toString());
        showDialog<bool>(
          context: context,
          barrierDismissible: false, // user must tap button!
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Already Connected'),
              content: SingleChildScrollView(
                child: ListBody(
                  children: <Widget>[
                    Text(
                        'You are already connected to ${repeaterStatus.ssid.toString()}. Would you like to connect to a different network?'),
                  ],
                ),
              ),
              actions: <Widget>[
                FlatButton(
                  child: Text('No'),
                  onPressed: () {
                    Navigator.pop(context, true);
                  },
                ),
                FlatButton(
                  child: Text('Yes'),
                  onPressed: () {
                    //buildCounter = 0;
                    Navigator.pop(context, false);
                  },
                ),
              ],
            );
          },
        ).then((val) {
          if (val == true) {
            Navigator.of(context).pop();
          } else {
            rescan = true;
            repeaterStatus.updateSSID(ssid: null);
            repeaterStatus.updateReachable(reachable: null);
            Future.delayed(const Duration(milliseconds: 700), () async {
              networkList.clear();
              setState(() {
                _loading = true;
              });
              debugPrint('begin get networks');
              await WifiList(
                context: context,
                networkList2: networkList,
              ).getNetworks();
              debugPrint('done getting networks');
              setState(() {
                _loading = false;
              });
            });

            //Navigator.of(context).pushReplacementNamed('/network');
          }
        });
      }
    });
    //debugPrint('SSID list from Scan: ${repeaterStatus.ssid}');
    return  ModalProgressHUD(
            inAsyncCall: _wifiLoading,
            opacity: 0.15,
            color: Color(0xFFFF9800),
            child: WifiList(
                networkList2: networkList,
                context: context,
                onPWDSubmit3: (network, pwd) async {
                  debugPrint('setting loading to true');
                  setState(() {
                    _wifiLoading = true;
                  });
                  debugPrint('Posting encrypted password');
                  //TODO: Disconnect modem before connecting to Wifi network
                  await POST()
                      .wifiJoin(
                          network: network,
                          password: password,
                          token: Provider.of<Token>(context, listen: false)
                              .tokenString)
                      .then((WifiJoinCall httpCall) {
                    debugPrint('setting loading to false');
                    setState(() {
                      _wifiLoading = false;
                    });
                    debugPrint('code is ${httpCall.code}');
                    if (httpCall.code == 0 || httpCall.code == 300) {
                      var repeaterStatus =
                          Provider.of<RepeaterStatus>(context, listen: false);
                      repeaterStatus.updateReachable(reachable: 'Connected');
                      repeaterStatus.updateSSID(ssid: network.ssid);
                      Navigator.popAndPushNamed(context, '/home');
                      debugPrint('Successfully connected');
                    }
                  });
                },
                onSubmit3: (network) async{
                  debugPrint('setting loading to true');
                  setState(() {
                    _wifiLoading = true;
                  });
                  debugPrint('Posting nonencrypted password');
                  await POST()
                      .wifiJoin(
                      network: network,
                      password: '',
                      token: Provider.of<Token>(context, listen: false)
                          .tokenString)
                      .then((WifiJoinCall httpCall) {
                    debugPrint('setting loading to false');
                    setState(() {
                      _wifiLoading = false;
                    });
                    debugPrint('code is ${httpCall.code}');
                    if (httpCall.code == 0 || httpCall.code == 300) {
                      var repeaterStatus =
                      Provider.of<RepeaterStatus>(context, listen: false);
                      repeaterStatus.updateReachable(reachable: 'Connected');
                      repeaterStatus.updateSSID(ssid: network.ssid);
                      Navigator.popAndPushNamed(context, '/home');
                      debugPrint('Successfully connected to nonencrypted network');
                    }
                  });
                },
                onReload: () {
                  setState(() {});
                }),
          );

  }
}

class WifiList extends StatelessWidget {
  final List<Network> networkList2;
  final Function(Network, String) onPWDSubmit3;
  final Function(Network) onSubmit3;
  final VoidCallback onReload;
  final BuildContext context;
  WifiList(
      {@required this.networkList2,
      @required this.context,
      this.onPWDSubmit3,
      this.onReload,
      this.onSubmit3});
  Future<void> getNetworks() async {
    List<dynamic> wifis = <dynamic>[];
    debugPrint('SCANNING FOR NETWORKS');

    await GET()
        .wifis(token: Provider.of<Token>(context, listen: false).tokenString)
        .then((Wifis httpCall) {
      wifis = httpCall.wifis;
      debugPrint('RESULT OF WIFI SCAN, CODE: ${httpCall.code}');
      for (int i = 0; i < wifis.length; i++) {
        if (int.parse(wifis[i]['signal']).abs() < 75) {
          networkList2.add(Network(
            device: wifis[i]['device'],
            channel: wifis[i]['channel'],
            mac: wifis[i]['mac'],
            ssid: wifis[i]['ssid'],
            type: wifis[i]['type'],
            signal: int.parse(wifis[i]['signal']).abs(),
            encrypt: wifis[i]['encrypt'],
            signalImage: getSignalImage(int.parse(wifis[i]['signal']).abs()),
            securityIcon: Icon(
              (wifis[i]['encrypt'] == 'none') ? null : Icons.lock,
              color: Colors.black,
            ),
          ));
        }
      }
      networkList2.sort((y, x) => y.signal.compareTo(x.signal));
      networkList = networkList2;
      debugPrint('before reload');
    });

    debugPrint('Done with getNetworks');
    //onReload();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
          child: Container(
            child: ModalProgressHUD(
              opacity: 0,
              child: RefreshIndicator(
                child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  padding: const EdgeInsets.all(15),
                  itemCount: networkList.length,
                  itemBuilder: (BuildContext context, int index) {

                    //debugPrint(
                    //  'SSID: ${networkList[index].ssid} and signal: ${networkList[index].signal}');
                    return ListTile(
                        key: GlobalKey(),
                        title: Text(
                          networkList[index].ssid,
                          style: kSettingsIDTextStyle,
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,

                          children: <Widget>[
                            networkList[index].securityIcon,
                            SizedBox(width: 5.0, height: 30.0),
                            networkList[index].signalImage,
                          ],
                        ),
                        onTap: () {
                          //_wifiDialog(context: context,network: networkList[index]);
                          WifiDialog(
                            context: context,
                            network: networkList[index],
                            onPWDSubmit2: (network, pwd) {
                              debugPrint('onPWDSubmit3');
                              onPWDSubmit3(network, pwd);
                            },
                            onSubmit2: (network){
                              onSubmit3(network);
                            },
                          )._showWifiDialog();
                        });
                  },
                ),
                onRefresh: () async {
                  networkList.clear();
                  debugPrint('Setting State');
                  onReload();
                  await getNetworks();
                  onReload();
                },
              ),
              inAsyncCall: _loading,
            ),
          ),
        ),
      ],
    );
  }
}

class WifiDialog {
  final BuildContext context;
  final Network network;
  final String password;
  final Function(Network, String) onPWDSubmit2;
  final Function(Network) onSubmit2;
  WifiDialog(
      {@required this.network,
      this.password,
      @required this.context,
      this.onPWDSubmit2,
      this.onSubmit2});

  Future<void> _showWifiDialog() async {
    debugPrint('buidling _showWifiDialog');
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          elevation: 0.0,
          backgroundColor: Colors.white,
          child: (network.encrypt == 'none')
              ? NonEncryptedLogin(
              network: network,
              onSubmit: (network){
                onSubmit2(network);
              },)
              : EncryptedLogin(
                  network: network,
                  onPWDSubmit: (network, pwd) {
                    debugPrint('onPWDSubmit2');
                    onPWDSubmit2(network, pwd);
                  },
                ),
        );
      },
    );
  }
}

class NonEncryptedLogin extends StatelessWidget {
  final Network network;
  final Function(Network) onSubmit;
  NonEncryptedLogin({@required this.network, this.onSubmit});

  @override
  Widget build(BuildContext context) {
    debugPrint('building nonencrypted login popup');
    return SizedBox(
      height: 150.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Expanded(
            flex: 16,
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 20.0, right: 20.0, top: 20.0, bottom: 20.0),
              child: TextField(
                enabled: false,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: network.ssid,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 10,
            child: FlatButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20.0),
                    bottomRight: Radius.circular(20.0)),
              ),
              color: Theme.of(context).accentColor,
              textColor: Colors.white,
              splashColor: Colors.white.withOpacity(0.35),
              onPressed: () async {
                debugPrint('onPWDSubmit');
                onSubmit(network);
                Navigator.pop(context);
              },
              child: Text(
                'Connect',
                style: kSettingsIDTextStyle.copyWith(
                    color: Colors.white, fontSize: 18.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

}

class EncryptedLogin extends StatelessWidget {
  final Network network;
  final Function(Network, String) onPWDSubmit;
  EncryptedLogin({@required this.network, this.onPWDSubmit});

  @override
  Widget build(BuildContext context) {
    debugPrint('building encrypted login popup');
    return SizedBox(
      height: 250.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Expanded(
            flex: 16,
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 20.0, right: 20.0, top: 20.0, bottom: 10.0),
              child: TextField(
                enabled: false,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: network.ssid,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 16,
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 20.0, right: 20.0, top: 10.0, bottom: 20.0),
              child: TextField(
                onChanged: (text) {
                  password = text;
                },
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
              ),
            ),
          ),
          Expanded(
            flex: 10,
            child: FlatButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20.0),
                    bottomRight: Radius.circular(20.0)),
              ),
              color: Theme.of(context).accentColor,
              textColor: Colors.white,
              splashColor: Colors.white.withOpacity(0.35),
              onPressed: () async {
                debugPrint('onPWDSubmit');
                onPWDSubmit(network, password);
                Navigator.pop(context);
              },
              child: Text(
                'Connect',
                style: kSettingsIDTextStyle.copyWith(
                    color: Colors.white, fontSize: 18.0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
