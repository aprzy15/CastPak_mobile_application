import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:castpak_application/HTTP/NetworkCalls.dart';
import 'HTTPClasses.dart';
import 'package:castpak_application/Design_Elements/constants.dart';
import 'package:flutter/material.dart';

class POST {
  ///InitPWD - Initializes the router password
  Future<InitPWD> initPWD(newPwd) async {
    final response = await http.post(
        'http://192.168.8.1/cgi-bin/api/router/initpwd',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          "newpwd": newPwd
        }).timeout(
      Duration(seconds: 3),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return InitPWD(code: 300, tokenString: null);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return InitPWD.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to initialize password');
      }
    }
  }

  ///LoginPWD - Login to router using previously set password
  Future<LoginPWD> loginPWD(password) async {
    final response = await http.post(
        'http://192.168.8.1/cgi-bin/api/router/login',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          "pwd": password
        }).timeout(
      Duration(seconds: 3),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return LoginPWD(code: 300, tokenString: null);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return LoginPWD.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }

  ///Join Wifi Network
  Future<WifiJoinCall> wifiJoin(
      {Network network, String password, String token}) async {
    final response = await http.post(
        'http://192.168.8.1/cgi-bin/api/repeater/join',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
        body: {
          "ssid": network.ssid,
          "mac": network.mac,
          "channel": network.channel.toString(),
          "key": password,
          "device": network.device,
          "encrypt": network.encrypt,
          "save2uci": true.toString(),
        }).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return WifiJoinCall(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return WifiJoinCall.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }

  ///Reaper Enable Post
  Future<RepeaterEnable> repeaterEnable(
      {String token, String ssid, bool enable}) async {
    final response = await http.post(
        'http://192.168.8.1/cgi-bin/api/repeater/enable',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
        body: {
          'ssid': ssid,
          'enable': enable.toString()
        }).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return RepeaterEnable(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return RepeaterEnable.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }

  ///Modem Info Call
  Future<ModemInfo> modemInfo({String token}) async {
    final response = await http.post(
        'http://192.168.8.1/cgi-bin/api/modem/info',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        }).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return ModemInfo(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return ModemInfo.fromJSON(json.decode(response.body));
      } else {
        debugPrint('RESPONSE FROM MODEM INFO: ${response.body}');
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }

  /// Modem Auto Configure
  Future<AutoModem> autoModem({String token}) async {
    final response = await http.post(
        'http://192.168.8.1/cgi-bin/api/modem/auto',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
        body: {
          'bus': '1-1.2',
          'modem_id': '1',
          'isps': Mint_isps.toString()
        }).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return AutoModem(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return AutoModem.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }

  /// Modem Enable
  Future<EnableModem> enableModem({String token, bool disable}) async {
    final response = await http.post(
        'http://192.168.8.1/cgi-bin/api/modem/enable',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
        body: {
          'modem_id': '1',
          'disable': disable.toString()
        }).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return EnableModem(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return EnableModem.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }

  /// Set Modem Manually
  Future<SetModem> setModem({String token, String apn}) async {
    final response = await http.post(
        'http://192.168.8.1/cgi-bin/api/modem/set',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
        body: {
          'bus': '1-1.2',
          'modem_id': '1',
          'device': '/dev/cdc-wdm0',
          'service': 'umts',
          'apn' : apn
        }).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return SetModem(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return SetModem.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }

  /// Access point - update password
  Future<ApUpdatePwd> apUpdatePwd({String token, String key}) async {
    final response = await http.post('http://192.168.8.1/cgi-bin/api/ap/update',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
        body: {
          'id': '1',
          'key': key,
          'encrypt': 'psk2'
        }).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return ApUpdatePwd(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return ApUpdatePwd.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }

  /// Access point - update SSID
  Future<ApUpdateSsid> apUpdateSsid({String token, String ssid}) async {
    final response = await http.post('http://192.168.8.1/cgi-bin/api/ap/update',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
        body: {
          'id': '1',
          'newssid': ssid
        }).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return ApUpdateSsid(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return ApUpdateSsid.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }

  /// Change Admin Password
  Future<ChangeAdminPwd> changeAdminPwd({String token, String oldPwd, String newPwd}) async {
    final response = await http.post('http://192.168.8.1/cgi-bin/api/router/changeadminpwd',
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
        body: {
          'oldpwd': oldPwd,
          'newpwd': newPwd
        }).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return ChangeAdminPwd(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return ChangeAdminPwd.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to login to router');
      }
    }
  }





}
