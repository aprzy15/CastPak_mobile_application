import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Container(
            color: Colors.white,
            child: Column(
              children: <Widget>[
                Expanded(
                  flex: 185,
                  child: Material(
                    elevation: 5.0,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xCCed8f03), Color(0xBFffb75e)],
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 13.0, right: 13.0, top: 50.0),
                        child: Column(
                          children: <Widget>[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Text(
                                  'Dashboard',
                                  style: TextStyle(
                                    fontFamily: 'OpenSans',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 24.0,
                                    color: Colors.white,
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.more_vert,
                                      color: Colors.white, size: 30.0),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Expanded(
                  flex: 485,
                  child: Container(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 13.0, right: 13.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          SizedBox(height: 45.0),
                          Text(
                            'Device Settings',
                            style: TextStyle(
                              fontFamily: 'OpenSans',
                              fontSize: 16.0,
                              fontWeight: FontWeight.w700,
                              color: Colors.black54,
                            ),
                          ),
                          SizedBox(height: 7.0),
                          Container(
                            height: 140.0,
                            child: Card(
                              elevation: 5.0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  Container(
                                    width: 10.0,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(5.0),
                                          bottomLeft: Radius.circular(5.0)),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 15.0, top: 6.0),
                                          child: Text(
                                            'Network Settings',
                                            style: TextStyle(
                                              fontFamily: 'OpenSans',
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ),
                                        Divider(
                                          height: 10.0,
                                          thickness: 2.0,
                                          color: Colors.grey.withAlpha(70),
                                          indent: 10.0,
                                          endIndent: 10.0,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(15.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    'Type',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Wi-Fi',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    'Network',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  Text(
                                                    'ARRIS-28C',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    'Status',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Disconnected',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ), //Network Settings
                          SizedBox(height: 20.0),
                          Container(
                            height: 140.0,
                            child: Card(
                              elevation: 5.0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  Container(
                                    width: 10.0,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(5.0),
                                          bottomLeft: Radius.circular(5.0)),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 15.0, top: 6.0),
                                          child: Text(
                                            'Stream Settings',
                                            style: TextStyle(
                                              fontFamily: 'OpenSans',
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ),
                                        Divider(
                                          height: 10.0,
                                          thickness: 2.0,
                                          color: Colors.grey.withAlpha(70),
                                          indent: 10.0,
                                          endIndent: 10.0,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(15.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    'Resolution',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  Text(
                                                    '1080p',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    'Quality',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  Text(
                                                    '100%',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    'Audio',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  Text(
                                                    'External',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ), //Stream Settings
                          SizedBox(height: 20.0),
                          Container(
                            height: 140.0,
                            child: Card(
                              elevation: 5.0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  Container(
                                    width: 10.0,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(5.0),
                                          bottomLeft: Radius.circular(5.0)),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 15.0, top: 6.0),
                                          child: Text(
                                            'Destination Settings',
                                            style: TextStyle(
                                              fontFamily: 'OpenSans',
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ),
                                        Divider(
                                          height: 10.0,
                                          thickness: 2.0,
                                          color: Colors.grey.withAlpha(70),
                                          indent: 10.0,
                                          endIndent: 10.0,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(15.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    'Host',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  Text(
                                                    'YouTube',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    'Account Name',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  Text(
                                                    'aprzy15',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    'Status',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 10.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Paired',
                                                    style: TextStyle(
                                                      fontFamily: 'OpenSans',
                                                      fontSize: 17.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ), //Destination Settings
                          SizedBox(
                            height: 10.0,
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                top: 112.0, left: 13.0, right: 13.0, bottom: 540),
            child: Card(
              elevation: 8.0,
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(left: 5.0, right: 5.0),
                      child: Row(
                        children: <Widget>[
                          Image.asset(
                            'assets/images/logo_only_transparent.png',
                            height: 36.0,
                          ),
                          SizedBox(
                            width: 12.0,
                          ),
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
                    Divider(
                      height: 14.0,
                      thickness: 2.0,
                      color: Colors.grey.withAlpha(60),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: <Widget>[
                        ButtonTheme(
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
                        ),
                        ButtonTheme(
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
                              'Not Ready',
                              style: TextStyle(fontSize: 10.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ), //Card
        ],
      ),
    );
  }
}

//title: Column(
//mainAxisAlignment: MainAxisAlignment.end,
//children: <Widget>[
//Text(
//'Dashboard',
//style: TextStyle(

//),
//),
//],
//),
