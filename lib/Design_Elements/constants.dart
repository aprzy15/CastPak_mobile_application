import 'package:flutter/material.dart';

const kMaxBitrate = 5000;

const kBackgroundGradient = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xCCed8f03), Color(0xBFffb75e)],
  ),
);

const kSettingsTitleTextStyle = TextStyle(
  fontFamily: 'OpenSans',
  fontSize: 20.0,
  fontWeight: FontWeight.w400,
  color: Colors.black87,
);

const kSettingSubTitleTextStyle = TextStyle(
  fontFamily: 'OpenSans',
  fontSize: 10.0,
  fontWeight: FontWeight.w400,
  color: Colors.black54,
);

const kSettingsIDTextStyle = TextStyle(
  fontFamily: 'OpenSans',
  fontSize: 17.0,
  fontWeight: FontWeight.w400,
  color: Colors.black87,
);

const kToggleButtonStyle = TextStyle(
  fontFamily: 'OpenSans',
  fontSize: 17.0,
  fontWeight: FontWeight.w400,
  color: Colors.black87,
);

class CPDividerLine extends StatelessWidget {
  const CPDividerLine({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 20.0,
      thickness: 2.0,
      color: Colors.grey.withAlpha(70),
    );
  }
}

const kSplashAlpha = 25;


