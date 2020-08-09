import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:castpak_application/HTTP/NetworkCalls.dart';
import 'package:flutter/material.dart';


///GET Calls===================================================================
class GET {
  ///Hello - returns configured and connected status
  Future<Hello> hello() async {
    final response =
        await http.get('http://192.168.8.1/api/router/hello').timeout(
      Duration(seconds: 1),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return Hello(code: 300, connected: false, configured: false);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return Hello.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to talk to router');
      }
    }
  }

  ///WifiScan - scan for available Wi-Fi networks
  Future<Wifis> wifis({token}) async {
    final response = await http
        .get('http://192.168.8.1/api/repeater/scan', headers: <String, String>{
      'Authorization': token,
    }).timeout(
      Duration(seconds: 20),
      onTimeout: () {
        debugPrint('WARNING: Wifi scan timed out');
        return null;
      },
    );
    if (response == null) {
      return Wifis(code: 300, wifis: null);
    } else {
      debugPrint(json.decode(response.body).toString());
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return Wifis.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to scan for available networks');
      }
    }
  }

  ///Get Repeater Info
  Future<RepeaterInfoCall> repeaterInfo({token}) async {
    final response = await http
        .get('http://192.168.8.1/api/repeater/info', headers: <String, String>{
      'Authorization': token,
    }).timeout(
      Duration(seconds: 4),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return RepeaterInfoCall(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return RepeaterInfoCall.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to scan for available networks');
      }
    }
  }

  ///Internet Reachable?
  Future<InternetReachable> internetReachable({token}) async {
    final response = await http
        .get('http://192.168.8.1/api/internet/reachable', headers: <String, String>{
      'Authorization': token,
    }).timeout(
      Duration(seconds: 4),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return InternetReachable(code: 300);
    } else {
      if (response.statusCode == 200) {
        // If the server did return a 200 OK response,
        // then parse the JSON.
        return InternetReachable.fromJSON(json.decode(response.body));
      } else {
        // If the server did not return a 200 OK response,
        // then throw an exception.
        throw Exception('Failed to determine internet reachability');
      }
    }
  }


  //TODO: api/modem/info GET call

  //TODO: api/internet/reachable GET call
}

///POST Calls==================================================================
class POST {
  ///InitPWD - Initializes the router password
  Future<InitPWD> initPWD(newPwd) async {
    final response = await http.post('http://192.168.8.1/api/router/initpwd',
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
    final response = await http
        .post('http://192.168.8.1/api/router/login', headers: <String, String>{
      'Content-Type': 'application/x-www-form-urlencoded',
    }, body: {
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

  Future<WifiJoinCall> wifiJoin(
      {Network network, String password, String token}) async {
    final response = await http
        .post('http://192.168.8.1/api/repeater/join', headers: <String, String>{
      'Content-Type': 'application/x-www-form-urlencoded',
      'Authorization': token,
    }, body: {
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
}

///============================================================================
///Data Classes
///============================================================================

///Hello - Stores configured and connected status
class Hello {
  final bool connected;
  final bool configured;
  final int code;
  Hello({this.code, this.configured, this.connected});
  factory Hello.fromJSON(Map<String, dynamic> json) {
    return Hello(
      code: json['code'],
      connected: json['connected'],
      configured: json['configured'],
    );
  }
}

///InitPWD - Initializes the router password
class InitPWD {
  final String tokenString;
  final int code;
  InitPWD({this.tokenString, this.code});
  factory InitPWD.fromJSON(Map<String, dynamic> json) {
    return InitPWD(
      code: json['code'],
      tokenString: json['token'],
    );
  }
}

///LoginPWD - Initializes the router password
class LoginPWD {
  final String tokenString;
  final int code;
  LoginPWD({this.tokenString, this.code});
  factory LoginPWD.fromJSON(Map<String, dynamic> json) {
    return LoginPWD(
      code: json['code'],
      tokenString: json['token'],
    );
  }
}

///WifiList - Holds a list of wifi networks obtained via a network scan
class Wifis {
  final List<dynamic> wifis;
  final int code;
  Wifis({this.wifis, this.code});
  factory Wifis.fromJSON(Map<String, dynamic> json) {
    return Wifis(
      code: json['code'],
      wifis: json['wifis'],
    );
  }
}

///WifiJoin - Returns code from connecting to a network in repeater mode
class WifiJoinCall {
  final int code;
  WifiJoinCall({this.code});
  factory WifiJoinCall.fromJSON(Map<String, dynamic> json) {
    return WifiJoinCall(
      code: json['code'],
    );
  }
}

///RepeaterInfo returns current state and configuration of the repeater
class RepeaterInfoCall {
  final bool enabled;
  final bool connected;
  final String ssid;
  final String encrypt;
  final String mac;
  final String ip;
  final String mask;
  final String proto;
  final String gateway;
  final List<dynamic> dns;
  final int code;
  RepeaterInfoCall(
      {this.enabled,
      this.connected,
      this.ssid,
      this.encrypt,
      this.mac,
      this.ip,
      this.mask,
      this.proto,
      this.gateway,
      this.dns,
      this.code});
  factory RepeaterInfoCall.fromJSON(Map<String, dynamic> json) {
    return RepeaterInfoCall(
      enabled: json['enabled'],
      connected: json['connected'],
      ssid: json['ssid'],
      encrypt: json['encrypt'],
      mac: json['mac'],
      ip: json['ip'],
      mask: json['mask'],
      proto: json['proto'],
      gateway: json['gateway'],
      dns: json['dns'],
      code: json['code'],
    );
  }
}

///InternetReachable - boolean based on internet connection
class InternetReachable {
  final int code;
  final bool reachable;
  InternetReachable({this.code,this.reachable});
  factory InternetReachable.fromJSON(Map<String, dynamic> json) {
    return InternetReachable(
      code: json['code'],
      reachable: json['reachable'],
    );
  }
}

//TODO: api/modem/info class

//TODO: api/repeater/info class

