import 'package:flutter/material.dart';
import 'package:castpak_application/JSONRPC/authentification.dart';

final List<String> wifiSSIDs = <String>[
  'A',
  'B',
  'C',
  'D',
];

class WifiSubPage extends StatelessWidget {
  Future<Auth> auth;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox(
          width: 200,
          child: FlatButton(
            child: Text(
              'Scan',
              style: TextStyle(
                fontFamily: 'OpenSans',
                fontSize: 18,
              ),
            ),
            color: Colors.blue,
            textColor: Colors.white,
            disabledColor: Colors.grey,
            disabledTextColor: Colors.black,
            padding: EdgeInsets.all(8.0),
            splashColor: Colors.blueAccent,
            onPressed: () {
              print('pressed');
              print(auth);
              //TODO: Add wifi scan JSON RPC functionality
              auth = fetchAuth();
              print(auth);
            },
          ),
        ),
        Container(
          height: 200.0,
          child: ListView.separated(
            scrollDirection: Axis.vertical,
            padding: const EdgeInsets.all(8),
            itemCount: wifiSSIDs.length,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                height: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      wifiSSIDs[index],
                      style: TextStyle(
                        fontSize: 18.0,
                      ),
                    ),
                    Expanded(child: SizedBox()),
                    Icon(Icons.lock),
                    SizedBox(width: 30.0),
                    Icon(Icons.network_wifi)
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
