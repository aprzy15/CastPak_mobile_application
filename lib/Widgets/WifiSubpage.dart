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
import 'package:castpak_application/screens/WifiJoin.dart';

List<Network> networkList = <Network>[];
List<String> wifiSSIDs = <String>[];
List<Icon> securities = <Icon>[];
List<Image> signals = <Image>[];

bool _loading = false;

int tileSelected;
bool rescan;

class WifiSubPage extends StatefulWidget {
  @override
  _WifiSubPageState createState() => _WifiSubPageState();
}

class _WifiSubPageState extends State<WifiSubPage> {
  void initState() {
    rescan = false;
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    //String status = repeaterStatus.status;
    debugPrint('SSID is: ${repeaterStatus.ssid.toString()}');
    debugPrint('State of Rescan: $rescan');
    if(repeaterStatus.ssid == null || rescan==true){
      debugPrint('DISCONNECTED: SCANNING FOR NETWORKS');
      Future.delayed(const Duration(milliseconds: 700), () async {
        networkList.clear();
        setState(() {
          _loading = true;
        });
        debugPrint('begin get networks');
        await getNetworks(context: context, networkListCall: networkList);
        debugPrint('done getting networks');
        setState(() {
          _loading = false;
        });

    });}else{
      debugPrint('CONNECTED: NOT SCANNING FOR NETWORKS');
      _loading = false;
    }

    super.initState();
  }

  bool connected;
  @override
  /// BUILD METHOD================================
  Widget build(BuildContext context) {
    var repeaterStatus = Provider.of<RepeaterStatus>(context, listen: false);
    Future.delayed(const Duration(milliseconds: 300), ()  {
      if(repeaterStatus.ssid != null && rescan==false){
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
                    Text('You are already connected to ${repeaterStatus.ssid.toString()}. Would you like to connect to a different network?'),
                  ],
                ),
              ),
              actions: <Widget>[
                FlatButton(
                  child: Text('No'),
                  onPressed: () {
                    Navigator.pop(context,true);
                  },
                ),
                FlatButton(
                  child: Text('Yes'),
                  onPressed: () {
                    //buildCounter = 0;
                    Navigator.pop(context,false);
                  },
                ),
              ],
            );
          },
        ).then((val){
          if(val==true) {
            Navigator.of(context).pop();
          }else{
            rescan=true;
            Future.delayed(const Duration(milliseconds: 700), () async {
              networkList.clear();
              setState(() {
                _loading = true;
              });
              //TODO: Disconnect from current network before scanning
              debugPrint('begin get networks');
              await getNetworks(context: context, networkListCall: networkList);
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
    //TODO: Disconnect from current network before scanning
    return (repeaterStatus.ssid == null)?wifiList():Container();
  }

//TODO: When already connected to a network GET().wifis returns null
  Future<void> getNetworks({context, networkListCall}) async {
    List<dynamic> wifis = <dynamic>[];
    debugPrint('SCANNING FOR NETWORKS');
    await GET()
        .wifis(token: Provider.of<Token>(context, listen: false).tokenString)
        .then((Wifis httpCall) {
      wifis = httpCall.wifis;
      debugPrint('RESULT OF WIFI SCAN, CODE: ${httpCall.code}');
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
      setState(() {});
    });
    debugPrint('Done with getNetworks');
  }
  Widget wifiList(){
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
                        onTap: (){_wifiDialog(context: context,network: networkList[index]);}
                    );
                  },
                ),
                onRefresh: () async {
                  networkList.clear();
                  debugPrint('Setting State');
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


}
Future<void> _wifiDialog({BuildContext context, Network network}) async {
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
            ? nonEncryptedLogin(context: context,network: network)
            : encryptedLogin(context: context, network: network),
      );
    },
  );
}
Widget nonEncryptedLogin({BuildContext context, Network network}) {
  return Column(
    children: <Widget>[
      SizedBox(height: 10),
      FlatButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        color: Theme.of(context).accentColor,
        textColor: Colors.white,
        padding: EdgeInsets.all(8.0),
        splashColor: Colors.white.withOpacity(0.35),
        onPressed: () {
          debugPrint('Posting non encrypted password');
          //TODO: Loading symbol while network is posted
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 1),
          child: Text(
            'Connect',
            style: kSettingsIDTextStyle.copyWith(
                color: Colors.white, fontSize: 18.0),
          ),
        ),
      ),
      SizedBox(height: 20),
    ],
  );
}
Widget encryptedLogin({BuildContext context, Network network}) {
  return SizedBox(
    height: 250.0,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        Expanded(
          flex: 16,
          child: Padding(
            padding: const EdgeInsets.only(left:20.0,right: 20.0,top:20.0,bottom: 10.0),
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
            padding: const EdgeInsets.only(left:20.0,right: 20.0,top:10.0,bottom: 20.0),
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
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20.0),bottomRight: Radius.circular(20.0)),
            ),
            color: Theme.of(context).accentColor,
            textColor: Colors.white,
            splashColor: Colors.white.withOpacity(0.35),
            onPressed: () async {
              debugPrint('Posting encrypted password');
              await POST()
                  .wifiJoin(
                  network: network,
                  password: password,
                  token:
                  Provider.of<Token>(context, listen: false).tokenString)
                  .then((WifiJoinCall httpCall) {
                debugPrint('code is ${httpCall.code}');
                if (httpCall.code == 0 || httpCall.code == 300) {
                  //TODO: handle code = 300 which is a null response which means that the router is most likely already connected to that network.
                  //TODO: pressing done on the keyboard should be the same as pressing apply
                  //TODO: Loading screen after applying password
                  var repeaterStatus =
                  Provider.of<RepeaterStatus>(context, listen: false);
                  repeaterStatus.updateStatus(status: 'Connected');
                  repeaterStatus.updateSSID(ssid: network.ssid);
                  Navigator.popAndPushNamed(context, '/home');
                  debugPrint('Successfully connected');
                }
              });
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