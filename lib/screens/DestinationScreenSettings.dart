import 'package:flutter/material.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';

import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

String _dropDownSelection = 'RTMP';
String _streamKey;
String _streamURL;
bool _loading = false;
bool _switchVal = true;
bool _readOnly = false;
String _currentDropDown = 'NEW';
List<String> _presetUrlKey;
String _presetStreamURL;
String _presetStreamKey;
String _presetName;
Set<String> presetKeys;
List<DropdownMenuItem> presetList = [
  DropdownMenuItem(
    child: Text("Add New..."),
    value: 'NEW',
  ),
];

List<String> urlKey = new List(2);

void startPresetList() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  //prefs.clear();//TODO: Remover clear, purely for test purposes
  presetKeys = prefs.getKeys();
  debugPrint('KEYS : ${presetKeys.toString()}');
  presetKeys.forEach((element) {
    if(presetList.contains(element)){}else{
      presetList.add(DropdownMenuItem(
        child: Text(element),
        value: element,
      ));
    }
  });
}

Future<void> getPresetList() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  //prefs.clear();//TODO: Remover clear, purely for test purposes
  presetKeys = prefs.getKeys();
  debugPrint('KEYS : ${presetKeys.toString()}');
  debugPrint('KEY LIST : ${presetList.toString()}');
}

void addToPresetList(String key) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  //prefs.clear();//TODO: Remover clear, purely for test purposes
  presetKeys = prefs.getKeys();
  debugPrint('KEYS : ${presetKeys.toString()}');
  presetList.add(DropdownMenuItem(
    child: Text(key),
    value: key,
  ));
}

class DestinationScreenSettings extends StatefulWidget {
  @override
  _DestinationScreenSettingsState createState() =>
      _DestinationScreenSettingsState();
}

class _DestinationScreenSettingsState extends State<DestinationScreenSettings> {
  void initState() {
    startPresetList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //getPresetList();
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Column(
        children: <Widget>[
          Container(
            height: 150,
            child: Padding(
              padding: const EdgeInsets.all(13.0),
              child: Row(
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
                    'Destination Settings',
                    style: TextStyle(
                      fontFamily: 'OpenSans',
                      fontWeight: FontWeight.w400,
                      fontSize: 24.0,
                      color: Colors.white,
                    ),
                  ),
                  //Expanded(child: SizedBox()),
                  IconButton(
                    icon: Icon(
                      Icons.more_vert,
                      color: Colors.white,
                      size: 30.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            //START OF MAIN PAGE==================================
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 35.0, vertical: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  // mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Padding(
                          padding: EdgeInsets.only(bottom: 10.0),
                          child: Text(
                            'Stream Destination',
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
                          value: _dropDownSelection,
                          items: [
                            DropdownMenuItem(
                              child: Text("Generic RTMP"),
                              value: 'RTMP',
                            ),
                            DropdownMenuItem(
                              child: Text("Blank"),
                              value: 'TEST',
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _dropDownSelection = value;
                            });
                          },
                        )
                      ],
                    ),
                    Expanded(
                      flex: 10,
                      child: Container(
                        child: GetDestPage(
                          type: _dropDownSelection,
                          update: () {
                            setState(() {});
                          },
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 60),
                      child: FlatButton(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(3.0)),
                        color: Color(0xFFFF9800),
                        textColor: Colors.white,
                        disabledColor: Colors.grey,
                        disabledTextColor: Colors.black,
                        padding: EdgeInsets.all(12.0),
                        splashColor: Color(0xFFFFE0B2),
                        onPressed: () async {
                          //TODO: PUT CALL TO START STREAM
                          String address = _streamURL + '/' + _streamKey;
                          setState(() {
                            _loading = true;
                          });
                          await PUT()
                              .updateDestSettings(true, address)
                              .then((UpdateDestSettings httpCall) async {
                            debugPrint(
                                'DEST CODE: ${httpCall.code.toString()}');
                            debugPrint(
                                'DEST RESPONSE: ${httpCall.response.toString()}');
                          });
                          setState(() {
                            _loading = false;
                          });
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          "Start Stream",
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
    );
  }
}

class GetDestPage extends StatelessWidget {
  final Function update;
  final String type;
  GetDestPage({@required this.update, @required this.type});
  @override
  Widget build(BuildContext context) {
    switch (type) {
      case 'RTMP':
        {
          return RTMP_Page(
            update: () {
              update();
            },
          );
        }
    }
    return Container();
  }
}

// ignore: camel_case_types
class RTMP_Page extends StatelessWidget {
  final Function update;
  RTMP_Page({@required this.update});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(bottom: 10.0),
              child: Text(
                'RTMP Preset',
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
              value: (presetList.where((DropdownMenuItem<dynamic> item) {
                return item.value == _currentDropDown;
              }).length == 1)?_currentDropDown:'NEW',
              items: presetList,
              onChanged: (value) async {
                _currentDropDown = value;
                SharedPreferences prefs = await SharedPreferences.getInstance();
                _presetUrlKey = prefs.getStringList(value);
                debugPrint('PRESETURLKEY: ${_presetUrlKey.toString()}');
                if (_presetUrlKey == null) {
                  _readOnly = false;
                } else {
                  _streamURL = _presetUrlKey[0];
                  _streamKey = _presetUrlKey[1];
                  _readOnly = true;
                }
                update();
              },
            )
          ],
        ),

        TextField(
          onChanged: (text) {
            _streamKey = text;
          },
          obscureText: false,
          enabled: !_readOnly,
          readOnly: _readOnly,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: (_readOnly) ? _streamKey : 'Stream Key',
          ),
        ),
        //SizedBox(height: 80.0),
        TextField(
          onChanged: (text) {
            _streamURL = text;
          },
          enabled: !_readOnly,
          obscureText: false,
          readOnly: _readOnly,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: (_readOnly) ? _streamURL : 'Stream URL',
          ),
        ),
        (_currentDropDown == 'NEW')
            ? SavablePreset(update: () {
                update();
              })
            : DeletePreset(update: () {
                update();
              }),
      ],
    );
  }
}

class DeletePreset extends StatelessWidget {
  final Function update;

  DeletePreset({@required this.update});
  @override
  Widget build(BuildContext context) {
    return FlatButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3.0)),
      color: Color(0xFF757575),
      textColor: Colors.white,
      disabledColor: Colors.grey,
      disabledTextColor: Colors.black,
      padding: EdgeInsets.all(10.0),
      splashColor: Color(0xFFFFE0B2),
      onPressed: () async {
        debugPrint('REMOVING PRESET=======================================================================================================');
        SharedPreferences prefs = await SharedPreferences.getInstance();
        debugPrint('DELETING: ${_currentDropDown}');
        prefs.remove(_currentDropDown);
        presetList.forEach((element) {
          debugPrint('ELEMENT : ${element.value}');
        });
        presetList.removeWhere((element) => element.value==_currentDropDown);
        presetList.forEach((element) {
          debugPrint('ELEMENT Post : ${element.value}');
        });
        //presetList.removeWhere((element) => element.value == _currentDropDown);
        debugPrint('NEW PRESET LIST: ${presetList.toString()}');
        getPresetList();
        update();
      },
      child: Text(
        "Delete Preset",
        style: TextStyle(
          fontFamily: 'OpenSans',
          fontWeight: FontWeight.w400,
          fontSize: 14.0,
          color: Colors.white,
        ),
      ),
    );
  }
}

class SavablePreset extends StatelessWidget {
  final Function update;
  SavablePreset({@required this.update});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: <Widget>[
            Switch(
              value: _switchVal,
              activeTrackColor: Color(0xFFFFE0B2),
              activeColor: Color(0xFFFF9800),
              onChanged: (value) {
                _switchVal = value;
                update();
              },
            ),
            Text(
              'Save Preset',
              style: TextStyle(
                fontFamily: 'OpenSans',
                fontSize: 16.0,
                fontWeight: FontWeight.w700,
                color: Colors.black54,
              ),
            ),
          ],
        ),
        Container(
          child: (_switchVal)
              ? PresetName(
                  update: () {
                    update();
                  },
                )
              : Container(),
        ),
      ],
    );
  }
}

class PresetName extends StatelessWidget {
  final Function update;

  PresetName({@required this.update});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          flex: 10,
          child: TextField(
            onChanged: (text) {
              debugPrint('changing');
              _presetName = text;
              update();
            },
            enabled: true,
            obscureText: false,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Preset Name',
            ),
          ),
        ),
        Expanded(
          child: SizedBox(),
          flex: 1,
        ),
        FlatButton(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(3.0)),
          color: Color(0xFF757575),
          textColor: Colors.white,
          disabledColor: Colors.grey,
          disabledTextColor: Colors.black,
          padding: EdgeInsets.all(10.0),
          splashColor: Color(0xFFFFE0B2),
          onPressed: () async {
            debugPrint('SAVING PRESET======================');
            SharedPreferences prefs = await SharedPreferences.getInstance();
            debugPrint('STREAMURL: ${urlKey}');
            if (presetKeys.contains(_presetName) == true) {
              _showMyDialog(
                  context: context,
                  titleString: 'Preset Name Already Exists',
                  bodyString:
                      'That preset name already exists. Please enter a different preset name',
                  buttonText: 'OK');
              debugPrint('ERROR: PRESET NAME ALREADY EXISTS');
            } else {
              urlKey[0] = _streamURL;
              urlKey[1] = _streamKey;
              await prefs.setStringList(_presetName, urlKey);
              addToPresetList(_presetName);
              _currentDropDown = _presetName;
            }
            update();
          },
          child: Text(
            "Save",
            style: TextStyle(
              fontFamily: 'OpenSans',
              fontWeight: FontWeight.w400,
              fontSize: 18.0,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

Future<void> _showMyDialog(
    {context, titleString, bodyString, buttonText}) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: true, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(titleString),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Text(bodyString),
            ],
          ),
        ),
        actions: <Widget>[
          FlatButton(
            child: Text(buttonText),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
