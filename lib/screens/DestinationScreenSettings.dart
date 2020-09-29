import 'package:flutter/material.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:castpak_application/HTTP/HTTPClasses.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:castpak_application/HTTP/PUT_HTTP.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';


double barHeight;
String _dropDownSelection = 'RTMP';
String _streamKey;
String _streamURL;
// ignore: unused_element
bool _loading = false;
bool _switchVal = true;
bool _readOnly = false;
bool _streamUp = false;
String _currentDropDown = 'NEW';
List<String> _presetUrlKey;
//String _presetStreamURL;
//String _presetStreamKey;
String _presetName;
Set<String> presetKeys;
List<DropdownMenuItem> presetList = [
  DropdownMenuItem(
    child: Text("Add New..."),
    value: 'NEW',
  ),
];
List<String> urlKey = new List(2);
const double pad1 = 15;
var _keyController = TextEditingController();
var _urlController = TextEditingController();

void startPresetList() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  //prefs.clear();//
  presetKeys = prefs.getKeys();
  debugPrint('MEM KEYS : ${presetKeys.toString()}');
  presetList.forEach((presetItem) {
    debugPrint('VIS KEY : ${presetItem.value.toString()}');
  });

  presetKeys.forEach((prefKey) {
    String presetText;
    bool keyAlreadyInVis = false;
    presetList.forEach((presetItem) {
      /// Visual List
      debugPrint('ELEMENT  from preset list : ${presetItem.value}');
      debugPrint('prefKey  from memory : ${prefKey.toString()}');

      if (prefKey.toString() == presetItem.value.toString() || prefKey.toString()=='loginPWD') {
        /// Memory
        keyAlreadyInVis = true;
      }
      presetText = prefKey.toString();
    });
    if (keyAlreadyInVis == true) {
      debugPrint('[--------------]');
      debugPrint('[---DONT ADD---]');
      debugPrint('[--------------]');
    } else {
      debugPrint('[------------]');
      debugPrint('[---ADDING---]');
      debugPrint('[------------]');
      presetList.add(DropdownMenuItem(
        child: Text(presetText),
        value: presetText,
      ));
    }
  });
}

Future<void> getPresetList() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  presetKeys = prefs.getKeys();
  debugPrint('KEYS : ${presetKeys.toString()}');
  debugPrint('KEY LIST : ${presetList.toString()}');
}

void addToPresetList(String key) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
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
    debugPrint('        INIT STATE');
    startPresetList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    barHeight = 100;
    final double boxHeight = MediaQuery.of(context).size.height - barHeight;
    var encoderStatus = Provider.of<EncoderStatus>(context, listen: false);
    _streamUp = (encoderStatus.streamingStatus=='Streaming')?true:false;
    //getPresetList();
    return Scaffold(
      //resizeToAvoidBottomPadding: false,
      //resizeToAvoidBottomInset: false,
      backgroundColor: Theme.of(context).primaryColor,
      body: Column(
        children: <Widget>[
          Container(
            height: barHeight,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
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
                        'Destination Settings',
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
              child: NotificationListener<OverscrollIndicatorNotification>(
                onNotification: (OverscrollIndicatorNotification overScroll) {
                  overScroll.disallowGlow();
                  return false;
                },
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  physics: ClampingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 35, vertical: 20),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: boxHeight,
                      ),
                      child: Column(
                        //mainAxisAlignment: MainAxisAlignment.center,
                        //mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Container(
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 4.0),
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
                          ),
                          Container(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: DropdownButton(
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
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    _dropDownSelection = value;
                                  });
                                },
                              ),
                            ),
                          ),
                          Expanded(flex: 10, child: Container()),

                          ///+++++++++++++++++++++++++++++++++++++++++++++++==========================================
                          ///
                          ///
                          /// ==============================================================================
                          ///
                          ///
                          ///+++++++++++++++++++++++++++++++++++++++++++++++==========================================
                          (_dropDownSelection == 'RTMP')
                              ? GetRtmpPresetText()
                              : Container(),
                          (_dropDownSelection == 'RTMP')
                              ? GetRtmpPresetList(update: () {
                                  setState(() {});
                                })
                              : Container(),
                          Expanded(flex: 10, child: Container()),
                          (_dropDownSelection == 'RTMP')
                              ? GetStreamKey()
                              : Container(),
                          Expanded(flex: 10, child: Container()),
                          (_dropDownSelection == 'RTMP')
                              ? GetStreamURL()
                              : Container(),
                          (_dropDownSelection == 'RTMP' && _readOnly == false)
                              ? GetPresetSwitch(
                                  update: (switchVal) {
                                    setState(() {
                                      _switchVal = switchVal;
                                    });
                                  },
                                )
                              : Container(),
                          (_switchVal == true && _readOnly == false)
                              ? GetPresetSave(update: () {
                                  setState(() {});
                                })
                              : (_currentDropDown != 'NEW' &&
                                      _dropDownSelection == 'RTMP')
                                  ? GetPresetDelete(
                                      update: () {
                                        setState(() {});
                                      },
                                    )
                                  : Container(),
                          Expanded(
                            flex: 15,
                            child: Container(),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 60, right: 60.0, bottom: 30),
                            child: (_streamUp != true)
                                ? StartStreamButton(
                                    update: (load) {
                                      setState(() {
                                        _loading = load;
                                      });
                                    },
                                  )
                                : EndStreamButton(
                              update: (load){
                                setState(() {
                                  _loading = load;
                                });
                              },
                            ),
                          ),
                          //Container(height: 400,),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StartStreamButton extends StatelessWidget {
  final Function update;
  StartStreamButton({@required this.update});
  @override
  Widget build(BuildContext context) {
    return FlatButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3.0)),
      color: Color(0xFFFF9800),
      textColor: Colors.white,
      disabledColor: Colors.grey,
      disabledTextColor: Colors.black,
      padding: EdgeInsets.all(12.0),
      splashColor: Color(0xFFFFE0B2),
      onPressed: () async {
        String address =
            '{\\"url\\":\\"' + _streamURL + '/' + _streamKey + '\\"}';

        await PUT()
            .updateDestSettings(true, address)
            .then((UpdateDestSettings httpCall) async {
          debugPrint('DEST CODE: ${httpCall.code.toString()}');
          debugPrint('DEST RESPONSE: ${httpCall.response.toString()}');
        });
        await update(true);
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.of(context).pop();
          _loading = false;
        });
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
    );
  }
}

class EndStreamButton extends StatelessWidget {
  final Function update;
  EndStreamButton({@required this.update});
  @override
  Widget build(BuildContext context) {
    return FlatButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3.0)),
      color: Colors.red,
      textColor: Colors.white,
      disabledColor: Colors.grey,
      disabledTextColor: Colors.black,
      padding: EdgeInsets.all(12.0),
      splashColor: Color(0xFFFFE0B2),
      onPressed: () async {
        //TODO: PUT CALL TO END STREAM
        String address =
            '{\\"url\\":\\"' + _streamURL + '/' + _streamKey + '\\"}';
        //update();

        await PUT()
            .updateDestSettings(false, address)
            .then((UpdateDestSettings httpCall) async {
          debugPrint('DEST CODE: ${httpCall.code.toString()}');
          debugPrint('DEST RESPONSE: ${httpCall.response.toString()}');
        });
        update(true);
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.of(context).pop();
          _loading = false;
        });
      },
      child: Text(
        "End Stream",
        style: TextStyle(
          fontFamily: 'OpenSans',
          fontWeight: FontWeight.w400,
          fontSize: 22.0,
          color: Colors.white,
        ),
      ),
    );
  }
}

class GetRtmpPresetText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        'RTMP Preset',
        style: TextStyle(
          fontFamily: 'OpenSans',
          fontSize: 16.0,
          fontWeight: FontWeight.w700,
          color: Colors.black54,
        ),
      ),
    );
  }
}

class GetRtmpPresetList extends StatelessWidget {
  final Function update;
  GetRtmpPresetList({@required this.update});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: pad1),
      child: DropdownButton(
        isExpanded: true,
        focusColor: Color(0xFFFF0000),
        style:
            kToggleButtonStyle.copyWith(fontSize: 20, color: Color(0xFF696969)),
        value: (presetList.where((DropdownMenuItem<dynamic> item) {
                  return item.value == _currentDropDown;
                }).length ==
                1)
            ? _currentDropDown
            : 'NEW',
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
            _keyController.clear();
            _urlController.clear();
          }
          update();
        },
      ),
    );
  }
}

class GetStreamKey extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: pad1),
      child: TextField(
        controller: _keyController,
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
    );
  }
}

class GetStreamURL extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: pad1),
      child: TextField(
        controller: _urlController,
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
    );
  }
}

class GetPresetSwitch extends StatelessWidget {
  final Function update;
  GetPresetSwitch({@required this.update});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: pad1),
      child: Row(
        children: <Widget>[
          Switch(
            value: _switchVal,
            activeTrackColor: Color(0xFFFFE0B2),
            activeColor: Color(0xFFFF9800),
            onChanged: (value) {
              _switchVal = value;
              update(_switchVal);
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
    );
  }
}

class GetPresetSave extends StatelessWidget {
  final Function update;
  GetPresetSave({@required this.update});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: pad1),
      child: Row(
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
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(3.0)),
            color: Color(0xFF757575),
            textColor: Colors.white,
            disabledColor: Colors.grey,
            disabledTextColor: Colors.black,
            padding: EdgeInsets.all(10.0),
            splashColor: Color(0xFFFFE0B2),
            onPressed: () async {
              debugPrint('SAVING PRESET======================');
              SharedPreferences prefs = await SharedPreferences.getInstance();
              debugPrint('STREAMURL: $urlKey');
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
                _readOnly = true;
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
      ),
    );
  }
}

class GetPresetDelete extends StatelessWidget {
  final Function update;
  GetPresetDelete({@required this.update});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 200),
      child: FlatButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3.0)),
        color: Color(0xFF757575),
        textColor: Colors.white,
        disabledColor: Colors.grey,
        disabledTextColor: Colors.black,
        padding: EdgeInsets.all(10.0),
        splashColor: Color(0xFFFFE0B2),
        onPressed: () async {
          debugPrint(
              'REMOVING PRESET=======================================================================================================');
          SharedPreferences prefs = await SharedPreferences.getInstance();
          debugPrint('DELETING: $_currentDropDown');
          prefs.remove(_currentDropDown);
          presetList.forEach((element) {
            debugPrint('ELEMENT : ${element.value}');
          });
          presetList
              .removeWhere((element) => element.value == _currentDropDown);
          presetList.forEach((element) {
            debugPrint('ELEMENT Post : ${element.value}');
          });
          //presetList.removeWhere((element) => element.value == _currentDropDown);
          debugPrint('NEW PRESET LIST: ${presetList.toString()}');
          _currentDropDown = 'NEW';
          _readOnly = false;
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
      ),
    );
  }
}

///********************************************************************************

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
                  }).length ==
                  1)
              ? _currentDropDown
              : 'NEW',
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
        debugPrint(
            'REMOVING PRESET=======================================================================================================');
        SharedPreferences prefs = await SharedPreferences.getInstance();
        debugPrint('DELETING: $_currentDropDown');
        prefs.remove(_currentDropDown);
        presetList.forEach((element) {
          debugPrint('ELEMENT : ${element.value}');
        });
        presetList.removeWhere((element) => element.value == _currentDropDown);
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
            debugPrint('STREAMURL: $urlKey');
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
