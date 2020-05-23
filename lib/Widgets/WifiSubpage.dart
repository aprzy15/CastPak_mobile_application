import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/HTTP.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:modal_progress_hud/modal_progress_hud.dart';
import 'package:castpak_application/screens/WifiJoin.dart';
import 'package:provider/provider.dart';

List<Network> networkList = <Network>[];
List<String> wifiSSIDs = <String>[];
List<Icon> securities = <Icon>[];
List<Image> signals = <Image>[];

List<dynamic> wifis = <dynamic>[];
bool _loading = false;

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
        await getNetworks();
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
    var subScreen = Provider.of<NetworkSubScreen>(context);
    debugPrint('building');
    return Column(
      children: <Widget>[
        Expanded(
          child: Container(
            child: ModalProgressHUD(
              opacity: 0,
              child: RefreshIndicator(
                child: ListView.separated(
                  scrollDirection: Axis.vertical,
                  padding: const EdgeInsets.all(15),
                  itemCount: networkList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                      onTap: () {
                        debugPrint('You tapped ${networkList[index].ssid}');
                        //TODO:Send Network info to WifiJoin------------------------------
                        subScreen.update(WifiJoin(network: networkList[index]));
                      },
                      child: Container(
                        height: 50,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(networkList[index].ssid,
                                style: TextStyle(fontSize: 18.0)),
                            Expanded(child: SizedBox()),
                            networkList[index].securityIcon,
                            SizedBox(width: 30.0),
                            networkList[index].signalImage,
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) =>
                      const Divider(),
                ),
                onRefresh: () async {
                  networkList.clear();
                  setState(() {});
                  return getNetworks();
                },
              ),
              inAsyncCall: _loading,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> getNetworks() async {
    debugPrint('SCANNING');
    await GET()
        .wifis(Provider.of<Token>(context, listen: false).tokenString)
        .then((Wifis httpCall) {
      wifis = httpCall.wifis;

      for (int i = 0; i < wifis.length; i++) {
        if (int.parse(wifis[i]['signal']).abs() < 73) {
          networkList.add(Network(
            mac: wifis[i]['mac'],
            channel: wifis[i]['channel'],
            device: wifis[i]['device'],
            ssid: wifis[i]['ssid'],
            type: wifis[i]['type'],
            signal: int.parse(wifis[i]['signal']).abs(),
            encrypt: wifis[i]['encrypt'],
            signalImage: getSignalImage(int.parse(wifis[i]['signal']).abs()),
            securityIcon:
                Icon((wifis[i]['encrypt'] == 'none') ? null : Icons.lock),
          ));
        }
      }
      networkList.sort((y, x) => y.signal.compareTo(x.signal));
      setState(() {});
    });
    debugPrint('Done with getNetworks');
  }
}

class Network {
  String mac;
  String ssid;
  String type;
  int signal;
  Image signalImage;
  String encrypt;
  int channel;
  String device;
  Icon securityIcon;
  Network(
      {this.mac,
      this.ssid,
      this.type,
      this.signal,
      this.encrypt,
      this.signalImage,
      this.securityIcon,
      this.channel,
      this.device});
}

Image getSignalImage(int signal) {
  int imageNum;
  if (signal <= 60) {
    imageNum = 4;
  } else if (signal <= 63 && signal > 60) {
    imageNum = 3;
  } else if (signal <= 66 && signal > 63) {
    imageNum = 2;
  } else if (signal <= 69 && signal > 66) {
    imageNum = 1;
  } else if (signal > 69) {
    imageNum = 0;
  }
  return Image.asset('assets/images/ic_signal_wifi_${imageNum}_bar_48px.png',
      height: 30.0, width: 30.0);
}
