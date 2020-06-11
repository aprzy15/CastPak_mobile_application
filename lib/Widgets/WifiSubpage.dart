import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:modal_progress_hud/modal_progress_hud.dart';
import 'package:castpak_application/screens/WifiJoin.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:castpak_application/HTTP/NetworkCalls.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';

List<Network> networkList = <Network>[];
List<String> wifiSSIDs = <String>[];
List<Icon> securities = <Icon>[];
List<Image> signals = <Image>[];

bool _loading = false;

int tileSelected;

class WifiSubPage extends StatefulWidget {
  @override
  _WifiSubPageState createState() => _WifiSubPageState();
}

class _WifiSubPageState extends State<WifiSubPage> {
  void initState() {
    Future.delayed(const Duration(milliseconds: 700), () async {
      if (networkList.length == 0) {
        setState(() {
          _loading = true;
        });
        debugPrint('begin get networks');
        await getNetworks(context: context, networkListCall: networkList);
        debugPrint('done getting networks');
        setState(() {
          _loading = false;
        });
      }
    });
    super.initState();
  }

  bool connected;

  @override
  Widget build(BuildContext context) {
    debugPrint('Building...');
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
                    return ExpansionTile(
                      key: GlobalKey(),
                      title: Text(
                        networkList[index].ssid,
                        style: kSettingsIDTextStyle,
                      ),
                      initiallyExpanded: (index == tileSelected) ? true : false,
                      onExpansionChanged: ((newState) {
                        if (newState)
                          setState(() {
                            Duration(seconds: 20000);
                            tileSelected = index;
                          });
                        else
                          setState(() {
                            tileSelected = -1;
                          });
                      }),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          networkList[index].securityIcon,
                          SizedBox(width: 5.0, height: 30.0),
                          networkList[index].signalImage,
                        ],
                      ),
                      children: <Widget>[
                        WifiJoin(network: networkList[index], key: GlobalKey(),wifiContext: context,),
                      ],
                    );
                  },
                ),
                onRefresh: () async {
                  networkList.clear();
                  setState(() {});
                  return getNetworks(
                      context: context, networkListCall: networkList);
                },
              ),
              inAsyncCall: _loading,
            ),
          ),
        ),
      ],
    );
  }

//TODO: When already connected to a network GET().wifis returns null
  Future<void> getNetworks({context, networkListCall}) async {
    List<dynamic> wifis = <dynamic>[];
    debugPrint('SCANNING');
    await GET()
        .wifis(token: Provider.of<Token>(context, listen: false).tokenString)
        .then((Wifis httpCall) {
      wifis = httpCall.wifis;
      if (wifis == null){
        debugPrint('Is Null');
        _showMyDialogWifi(
            context: context,
            titleString: "Can't Find Networks",
            bodyString:
            'Could not find any networks to connect to. Ensure that you are connected to the CastPak network and retry',
            leftButton: 'Ignore',
            rightButton: 'Retry');
      }else
      {
        for (int i = 0; i < wifis.length; i++) {
          if (int.parse(wifis[i]['signal']).abs() < 75) {
            networkListCall.add(Network(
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
        networkList.sort((y, x) => y.signal.compareTo(x.signal));
      }
      setState(() {});
    });
    debugPrint('Done with getNetworks');
  }
}

Future<void> _showMyDialogWifi(
    {context, titleString, bodyString, leftButton, rightButton}) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(titleString),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Text(bodyString),
            ],
          ),
        ),
        actions: <Widget>[
          FlatButton(
            child: Text(leftButton),
            onPressed: () {
              Navigator.of(context).popAndPushNamed('/home');
            },
          ),
          FlatButton(
            child: Text(rightButton),
            onPressed: () {
              Navigator.of(context).pushReplacementNamed('/network');
            },
          ),
        ],
      );
    },
  );
}
