import 'package:flutter/material.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:castpak_application/HTTP/UpdateCalls.dart';
import 'package:modal_progress_hud/modal_progress_hud.dart';
import 'package:castpak_application/HTTP/PUT_HTTP.dart';

bool _loading = false;

double _currentSliderValue = 50;
String _audioVal = 'hdmi';
String _videoVal = 'RES_1920X1080';

class StreamSettingsScreen extends StatefulWidget {
  @override
  _StreamSettingsScreenState createState() => _StreamSettingsScreenState();
}

//TODO: Unable to apply settings not connected dialog
class _StreamSettingsScreenState extends State<StreamSettingsScreen> {
  int _currentBitrate;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: ModalProgressHUD(
        inAsyncCall: _loading,
        opacity: 0.15,
        color: Color(0xFFFF9800),
        child: Column(
          children: <Widget>[
            Container(
              height: 150,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 13.0, vertical: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 30.0,
                          ),
                        ),
                        Text(
                          'Stream Settings',
                          style: TextStyle(
                            fontFamily: 'OpenSans',
                            fontWeight: FontWeight.w400,
                            fontSize: 24.0,
                            color: Colors.white,
                          ),
                        ),
                        //Expanded(child: SizedBox()),
                        SizedBox(width: 30)
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.0),
                    topRight: Radius.circular(20.0),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 30.0, right: 30.0, top: 50.0, bottom: 80),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Padding(
                              padding: EdgeInsets.only(bottom: 10.0),
                              child: Text(
                                'Audio Input',
                                style: TextStyle(
                                  fontFamily: 'OpenSans',
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                            DropdownButton(
                              isExpanded: true,
                              focusColor: Color(0xFFFF0000),
                              style: kToggleButtonStyle.copyWith(
                                  fontSize: 20, color: Color(0xFF696969)),
                              value: _audioVal,
                              items: [
                                DropdownMenuItem(
                                  child: Text("HDMI/Camera"),
                                  value: 'hdmi',
                                ),
                                DropdownMenuItem(
                                  child: Text('Auxillary/3.5mm port'),
                                  value: 'hdmi_3p5mm_audio',
                                ),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  _audioVal = value;
                                });
                              },
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Padding(
                              padding: EdgeInsets.only(bottom: 10.0),
                              child: Text(
                                'Video Resolution',
                                style: TextStyle(
                                  fontFamily: 'OpenSans',
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                            DropdownButton(
                              isExpanded: true,
                              focusColor: Color(0xFFFF0000),
                              style: kToggleButtonStyle.copyWith(
                                  fontSize: 20, color: Color(0xFF696969)),
                              value: _videoVal,
                              items: [
                                DropdownMenuItem(
                                  child: Text("Camera Passthrough"),
                                  value: 'RES_PASSTHROUGH',
                                ),
                                DropdownMenuItem(
                                  child: Text("1080p (Full HD)"),
                                  value: 'RES_1920X1080',
                                ),
                                DropdownMenuItem(
                                  child: Text("720p (HD)"),
                                  value: 'RES_1280X720',
                                ),
                                DropdownMenuItem(
                                  child: Text("480p (SD)"),
                                  value: 'RES_720X480',
                                ),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  _videoVal = value;
                                });
                              },
                            )
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(
                                bottom: 10.0, left: 20.0, right: 20.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  'Video Quality',
                                  style: TextStyle(
                                    fontFamily: 'OpenSans',
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  _currentSliderValue.round().toString() + '%',
                                  style: TextStyle(
                                    fontFamily: 'OpenSans',
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Slider(
                            activeColor: Color(0xFFFF9800),
                            value: _currentSliderValue,
                            min: 0,
                            max: 100,
                            divisions: 100,
                            label: _currentSliderValue.round().toString() + '%',
                            onChanged: (double value) {
                              debugPrint(
                                  'MATH: ${(((value * (kMaxBitrate - 250)) / 100) + 250)}');
                              setState(() {
                                _currentSliderValue = value;
                              });
                            },
                          )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 80),
                        child: FlatButton(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7.0)),
                          color: Color(0xFFFF9800),
                          textColor: Colors.white,
                          disabledColor: Colors.grey,
                          disabledTextColor: Colors.black,
                          padding: EdgeInsets.all(8.0),
                          splashColor: Color(0xFFFFE0B2),
                          onPressed: () async {
                            setState(() {
                              _loading = true;
                            });
                            _currentBitrate =
                                (((_currentSliderValue * (kMaxBitrate - 250)) /
                                            100) +
                                        250)
                                    .round()
                                    .toInt();
                            debugPrint('Setting audio: $_audioVal');
                            debugPrint('Setting resolution: $_videoVal');
                            debugPrint(
                                'Setting bitrate: ${_currentBitrate.toString()}');
                            await PUT()
                                .updateStreamSettings(
                                    _audioVal, _videoVal, _currentBitrate)
                                .then((UpdateStreamSettings httpCall) async {
                              debugPrint('CODE: ${httpCall.code.toString()}');
                              debugPrint(
                                  'RESPONSE: ${httpCall.response.toString()}');
                            });
                            await UpdateCalls(context: context).once();
                            Future.delayed(const Duration(seconds: 3), () {
                              Navigator.of(context).pop();
                              _loading = false;
                            });
                          },
                          child: Text(
                            "Apply",
                            style: TextStyle(
                              fontFamily: 'OpenSans',
                              fontWeight: FontWeight.w400,
                              fontSize: 22.0,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
