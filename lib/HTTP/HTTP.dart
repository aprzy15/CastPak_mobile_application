import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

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
  Future<Wifis> wifis(token) async {
    final response = await http
        .get('http://192.168.8.1/api/repeater/scan', headers: <String, String>{
      'Authorization': token,
    }).timeout(
      Duration(seconds: 10),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return Wifis(code: 300, wifis: null);
    } else {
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

  //TODO: api/modem/info GET call

  //TODO: api/repeater/info GET call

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

  //TODO: Add WifiJoin Post Call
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

//TODO: Add WifiJoin class

//TODO: api/modem/info class

//TODO: api/repeater/info class

//TODO: api/internet/reachable class
