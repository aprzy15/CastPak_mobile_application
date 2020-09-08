import 'package:flutter/material.dart';
import 'package:castpak_application/Widgets/WifiSubpage.dart';
import 'package:castpak_application/Widgets/CellularSubpage.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:provider/provider.dart';
import 'package:castpak_application/Widgets/ChangeNotifiers.dart';

class NetworkSettingsScreen extends StatefulWidget {
  @override
  _NetworkSettingsScreenState createState() => _NetworkSettingsScreenState();
}

class _NetworkSettingsScreenState extends State<NetworkSettingsScreen> {
  List<bool> isSelected = [true, false];
  int selected = 0; //Wifi = 0, cellular =1

  @override
  Widget build(BuildContext context) {
    var subScreen = Provider.of<NetworkSubScreen>(context);
    selected = subScreen.index??0;
    debugPrint('SELECTED: $selected');
    for (int buttonIndex = 0;
    buttonIndex < isSelected.length;
    buttonIndex++) {
      if (buttonIndex == selected) {
        isSelected[buttonIndex] = true;
      } else {
        isSelected[buttonIndex] = false;
      }
    }
    //subScreen.update(WifiSubPage());
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Column(
        children: <Widget>[
          Container(
            height: 150,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal:13.0,vertical: 30),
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
                        'Network Settings',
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  ToggleButtons(
                    //splashColor: Colors.grey.withAlpha(kSplashAlpha),
                    selectedColor: Theme.of(context).textTheme.bodyText2.color,
                    fillColor: Theme.of(context).primaryColorLight,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.0),
                      topRight: Radius.circular(20.0),
                    ),
                    constraints: BoxConstraints(),
                    children: <Widget>[
                      Container(
                          height: 60,
                          width: (MediaQuery.of(context).size.width - 3) / 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Icon(
                                Icons.wifi,
                                size: 25.0,
                              ),
                              SizedBox(
                                width: 4.0,
                              ),
                              Text(
                                "Wi-Fi",
                                style: kToggleButtonStyle,
                              )
                            ],
                          )),
                      Container(
                          width: (MediaQuery.of(context).size.width - 3) / 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Icon(
                                Icons.signal_cellular_4_bar,
                                size: 25.0,
                              ),
                              SizedBox(
                                width: 4.0,
                              ),
                              Text(
                                "Cellular",
                                style: kToggleButtonStyle,
                              )
                            ],
                          )),
                    ],
                    onPressed: (int index) {
                      selected = index;
                      debugPrint(selected.toString());
                      if (index == 0) {
                        subScreen.update(WifiSubPage(),0);
                      } else {
                        subScreen.update(CellularSubPage(),1);
                      }
                      setState(
                        () {
                          for (int buttonIndex = 0;
                              buttonIndex < isSelected.length;
                              buttonIndex++) {
                            if (buttonIndex == index) {
                              isSelected[buttonIndex] = true;
                            } else {
                              isSelected[buttonIndex] = false;
                            }
                          }
                        },
                      );
                    },
                    isSelected: isSelected,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(0),
                      child: Container(child: Consumer<NetworkSubScreen>(
                          builder: (context, subScreen, child) {
                        return (subScreen.widgetName == null)
                            ? WifiSubPage()
                            : subScreen.widgetName;
                      })),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
