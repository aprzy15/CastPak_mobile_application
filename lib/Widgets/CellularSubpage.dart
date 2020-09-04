import 'package:castpak_application/Widgets/ChangeNotifiers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
const flex1 = 8;
const flex2 = 1;
bool manual = false;
//TODO: Cellular Subpage design
class CellularSubPage extends StatefulWidget {
  @override
  _CellularSubPageState createState() => _CellularSubPageState();
}

class _CellularSubPageState extends State<CellularSubPage> {
  @override
  Widget build(BuildContext context) {
    debugPrint('On Cellular Subpag');
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
            left: 30.0,right: 30.0, top: 40.0,bottom: 30),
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
                      'Carrier',
                      style: TextStyle(
                        fontFamily: 'OpenSans',
                        fontSize: 16.0,
                        fontWeight: FontWeight.w700,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  Consumer<ModemStatus>(
                    builder: (context, modemStatus, child) {
                      return TextField(
                        onChanged: (text) {
                          debugPrint('changing');
                        },
                        enabled: false,
                        obscureText: false,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: modemStatus.carrier,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              flex: flex1,
              child: Container(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      'IMEI',
                      style: TextStyle(
                        fontFamily: 'OpenSans',
                        fontSize: 16.0,
                        fontWeight: FontWeight.w700,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  Consumer<ModemStatus>(
                    builder: (context, modemStatus, child) {
                      return TextField(
                        onChanged: (text) {
                          debugPrint('changing');
                        },
                        enabled: false,
                        obscureText: false,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: modemStatus.IMEI,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              flex: flex1,
              child: Container(),
            ),
            (manual == true)?Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      'APN',
                      style: TextStyle(
                        fontFamily: 'OpenSans',
                        fontSize: 16.0,
                        fontWeight: FontWeight.w700,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  TextField(
                        onChanged: (text) {
                          debugPrint('changing');
                        },
                        enabled: true,
                        obscureText: false,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Access Point Name',
                        ),
                  ),
                ],
              ),
            ):Container(),
            Expanded(
              flex: flex1,
              child: Container(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: FlatButton(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7.0)),
                color: Color(0xFFFF9800),
                textColor: Colors.white,
                disabledColor: Colors.grey,
                disabledTextColor: Colors.black,
                padding: EdgeInsets.all(8.0),
                splashColor: Color(0xFFFFE0B2),
                onPressed: () async{
                  setState(() {
                    manual = false;
                  });
                },
                child: Text(
                  "Auto Setup",
                  style: TextStyle(
                    fontFamily: 'OpenSans',
                    fontWeight: FontWeight.w400,
                    fontSize: 22.0,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: flex2,
              child: Container(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80.0),
              child: FlatButton(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7.0)),
                disabledColor: Colors.grey,
                disabledTextColor: Colors.black,
                padding: EdgeInsets.all(8.0),
                splashColor: Color(0xFFFFE0B2),
                onPressed: () async{
                  setState(() {
                    manual=true;
                  });
                },
                child: Text(
                  "Manual Setup",
                  style: TextStyle(
                    fontFamily: 'OpenSans',
                    fontWeight: FontWeight.w400,
                    fontSize: 18.0,
                    color: Color(0xFFFF9800),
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

class ManualModemConfig extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
