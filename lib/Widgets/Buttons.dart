import 'package:flutter/material.dart';

class ThemeFlatButton extends StatelessWidget {
  ThemeFlatButton({@required this.buttonText});
  final String buttonText;
  final double buttonHeight = 50;
  @override
  Widget build(BuildContext context) {
    return ButtonTheme(
      height: buttonHeight,
      child: FlatButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(buttonHeight / 2),
        ),
        color: Theme.of(context).accentColor,
        textColor: Colors.white,
        padding: EdgeInsets.all(8.0),
        onPressed: () {},
        child: Padding(
          padding: const EdgeInsets.only(left: 50, right: 50),
          child: Text(
            buttonText,
            style: TextStyle(
              fontFamily: 'OpenSans',
              fontSize: 18.0,
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
