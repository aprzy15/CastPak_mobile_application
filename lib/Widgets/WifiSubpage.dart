import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/HTTP.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';

List<Network> networkList = <Network>[];
List<String> wifiSSIDs = <String>[];
List<Icon> securities = <Icon>[];
List<Image> signals = <Image>[];

List<dynamic> wifis = <dynamic>[];

class WifiSubPage extends StatefulWidget {
  @override
  _WifiSubPageState createState() => _WifiSubPageState();
}

class _WifiSubPageState extends State<WifiSubPage> {
  void initState() {
    //TODO: add loading bar
    //TODO: Scan for networks only when networklist length is zero
    debugPrint('SCANNING');
    networkList.clear();
    Future.delayed(const Duration(milliseconds: 700), () {
      GET()
          .wifis(Provider.of<Token>(context, listen: false).tokenString)
          .then((Wifis httpCall) {
        wifis = httpCall.wifis;

        for (int i = 0; i < wifis.length; i++) {
          networkList.add(Network(
              mac: wifis[i]['mac'],
              ssid: wifis[i]['ssid'],
              type: wifis[i]['type'],
              signal: int.parse(wifis[i]['signal']).abs(),
              encrypt: wifis[i]['encrypt'],
              signalImage:
                  getSignalImage(int.parse(wifis[i]['signal']).abs())));
          debugPrint(networkList[i].signal.toString());
        }
        networkList.sort((y, x) => y.signal.compareTo(x.signal));
        setState(() {});
        //TODO: add wifi security to lists
      });
    });
    super.initState();
  }

  bool connected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: 500.0, //TODO: add dynamic listview height via expanded
          //TODO: Add pull to refresh functionality via RefreshIndicator
          child: ListView.separated(
            scrollDirection: Axis.vertical,
            padding: const EdgeInsets.all(15),
            itemCount: networkList.length,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                height: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      networkList[index].ssid,
                      style: TextStyle(
                        fontSize: 18.0,
                      ),
                    ),
                    Expanded(child: SizedBox()),
                    Icon(Icons.lock),
                    SizedBox(width: 30.0),
                    networkList[index].signalImage,
                  ],
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) =>
                const Divider(),
          ),
        ),
      ],
    );
  }
}

class Network {
  String mac;
  String ssid;
  String type;
  int signal;
  Image signalImage;
  String encrypt;
  Network(
      {this.mac,
      this.ssid,
      this.type,
      this.signal,
      this.encrypt,
      this.signalImage});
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
