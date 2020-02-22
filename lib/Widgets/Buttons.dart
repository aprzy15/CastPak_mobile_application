import 'package:flutter/material.dart';

class StreamStatusButton extends StatelessWidget {
  const StreamStatusButton({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ButtonTheme(
      height: 36.0,
      minWidth: 141.0,
      child: FlatButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18.0),
        ),
        color: Colors.red,
        textColor: Colors.white,
        splashColor: Colors.red,
        padding: EdgeInsets.all(8.0),
        onPressed: () {},
        child: Text(
          'Not Connected',
          style: TextStyle(fontSize: 10.0),
        ),
      ),
    );
  }
}
