import 'package:flutter/material.dart';
import 'package:castpak_application/Widgets/Buttons.dart';

final List<String> wifiSSIDs = <String>[
  'A',
  'B',
  'C',
  'D',
];

class WifiSubPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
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
