import 'package:flutter/material.dart';

class StreamStatusCard extends StatelessWidget {
  final width = 350.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      child: Card(
        elevation: 8.0,
        child: ExpansionTile(
          leading: Image.asset(
            'assets/images/logo_only_transparent.png',
            height: 35.0,
          ),
          title: Text("Andrew's CastPak"),
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                children: <Widget>[
                  Container(
                    height: 270.0,
                    width: 360.0,
                    color: Colors.grey,
                    child: Icon(
                      Icons.play_circle_filled,
                      color: Colors.white,
                      size: 90.0,
                    ),
                  ),
                  SizedBox(height: 20.0),
                  FlatButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22.0),
                    ),
                    color: Theme.of(context).accentColor,
                    textColor: Colors.white,
                    splashColor: Colors.green,
                    padding: EdgeInsets.only(
                        top: 8.0, bottom: 8.0, left: 90, right: 90),
                    onPressed: () {},
                    child: Padding(
                      padding: EdgeInsets.all(5.0),
                      child: Text(
                        'Start Streaming',
                        style: TextStyle(fontSize: 15.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
