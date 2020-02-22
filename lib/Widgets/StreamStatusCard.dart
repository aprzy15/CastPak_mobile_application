import 'package:flutter/material.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:castpak_application/Widgets/Buttons.dart';

class StreamStatusCard extends StatelessWidget {
  const StreamStatusCard({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8.0,
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(left: 5.0, right: 5.0),
              child: Row(
                children: <Widget>[
                  Image.asset(
                    'assets/images/logo_only_transparent.png',
                    height: 36.0,
                  ),
                  SizedBox(width: 12.0),
                  Text(
                    "Andrew's CastPak",
                    style: TextStyle(
                      fontFamily: 'OpenSans',
                      fontSize: 18.0,
                    ),
                  ),
                ],
              ),
            ),
            CPDividerLine(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                StreamStatusButton(),
                StreamStatusButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
