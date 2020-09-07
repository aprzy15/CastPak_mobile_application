import 'package:flutter/material.dart';
import 'package:castpak_application/HTTP/NetworkCalls.dart';

///Change Admin Password dialog
showAdminPasswordDialog(context) async {
  String oldPwd;
  String newPwd;
  await showDialog<String>(
    context: context,
    child: AlertDialog(
      contentPadding: const EdgeInsets.all(16.0),
      title: Text('Change Admin Password'),
      content: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: 140),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            TextField(
              obscureText: true,
              onChanged: (val){
                oldPwd = val;
              },
              autofocus: true,
              decoration: InputDecoration(
                  labelText: 'Old Password', hintText: ''),
            ),
            TextField(
              obscureText: true,
              onChanged: (val){
                newPwd = val;
              },
              autofocus: false,
              decoration: new InputDecoration(
                  labelText: 'New Password', hintText: ''),
            )
          ],
        ),
      ),
      actions: <Widget>[
        FlatButton(
            child: const Text('CANCEL'),
            onPressed: () {
              Navigator.pop(context);
            }),
        FlatButton(
            child: const Text('APPLY'),
            onPressed: () {
              AccessPoint().changeAdminPassword(context: context, oldPwd: oldPwd, newPwd: newPwd);
              Navigator.pop(context);
            })
      ],
    ),
  );
}


///Change Wifi Password dialog
showWifiPasswordDialog(context) async {
  String newPwd;
  await showDialog<String>(
    context: context,
    child: AlertDialog(
      contentPadding: const EdgeInsets.all(16.0),
      title: Text('Change Wi-Fi Password'),
      content: Row(
        children: <Widget>[
          Expanded(
            child: TextField(
              obscureText: true,
              onChanged: (val){
                newPwd = val;
              },
              autofocus: true,
              decoration: InputDecoration(
                  labelText: 'New Password', hintText: ''),
            ),
          )
        ],
      ),
      actions: <Widget>[
        FlatButton(
            child: const Text('CANCEL'),
            onPressed: () {
              Navigator.pop(context);
            }),
        FlatButton(
            child: const Text('APPLY'),
            onPressed: () {
              AccessPoint().changeWifiPassword(context: context, newPwd: newPwd);
              Navigator.pop(context);
            })
      ],
    ),
  );
}

///Change Network name dialog
showNetworkNameDialog(context) async {
  String newName;
  await showDialog<String>(
    context: context,
    child: new AlertDialog(
      contentPadding: const EdgeInsets.all(16.0),
      title: Text('Change Network Name'),
      content: new Row(
        children: <Widget>[
          new Expanded(
            child: new TextField(
              onChanged: (val){
                newName = val;
              },
              autofocus: true,
              decoration: new InputDecoration(
                  labelText: 'New Name', hintText: ''),
            ),
          )
        ],
      ),
      actions: <Widget>[
        new FlatButton(
            child: const Text('CANCEL'),
            onPressed: () {
              Navigator.pop(context);
            }),
        new FlatButton(
            child: const Text('APPLY'),
            onPressed: () {
              AccessPoint().changeNetworkName(context: context, newName: newName);
              Navigator.pop(context);
            })
      ],
    ),
  );
}