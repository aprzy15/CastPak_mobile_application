import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:castpak_application/HTTP/NetworkCalls.dart';
import 'package:flutter/material.dart';
import 'HTTPClasses.dart';

class GET {
  ///----------------------------------------------///
  ///               Calls to Router                ///
  ///----------------------------------------------///

  ///Hello - returns configured and connected status
  Future<Hello> hello() async {
    final response =
    await http.get('http://192.168.8.1/cgi-bin/api/router/hello').timeout(
      Duration(seconds: 3),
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
    final response = await http.get(
        'http://192.168.8.1/cgi-bin/api/repeater/scan',
        headers: <String, String>{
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
    final response = await http.get(
        'http://192.168.8.1/cgi-bin/api/repeater/info',
        headers: <String, String>{
          'Authorization': token,
        }).timeout(
      Duration(seconds: 4),
      onTimeout: () {
        debugPrint('Test4');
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
    final response = await http.get(
        'http://192.168.8.1/cgi-bin/api/internet/reachable',
        headers: <String, String>{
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

  ///----------------------------------------------///
  ///              Calls to Encoder                ///
  ///----------------------------------------------///

  ///Get Encoder components
  Future<EncComponents> encSystemSettings() async {
    final response =
    await http.get('http://192.168.8.225:2020/v1/components').timeout(
      Duration(seconds: 3),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return EncComponents(code: 300);
    } else {
      // If the server did return a 200 OK response,
      // then parse the JSON.
      //debugPrint('test ${json.decode(response.body)}');
      return EncComponents.fromJSON(json.decode(response.body));
    }
  }

  ///Get Encoder Identification
  Future<EncSystemID> encSystemID() async {
    final response =
    await http.get('http://192.168.8.225:2020/v1/system').timeout(
      Duration(seconds: 3),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return EncSystemID(code: 300);
    } else {
      // If the server did return a 200 OK response,
      // then parse the JSON.
      //debugPrint('test ${json.decode(response.body)}');
      return EncSystemID.fromJSON(json.decode(response.body));
    }
  }

  ///Get Encoder Configuration
  Future<EncConfig> encConfig() async {
    final response = await http
        .get('http://192.168.8.225:2020/v1/components/enc0/configuration')
        .timeout(
      Duration(seconds: 3),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return EncConfig(code: 300);
    } else {
      // If the server did return a 200 OK response,
      // then parse the JSON.
      //debugPrint('TEST: ${json.decode(response.body)}');
      return EncConfig.fromJSON(json.decode(response.body));
    }
  }

  ///Get Destination Settings
  Future<DestSettings> destSettings() async {
    final response = await http
        .get('http://192.168.8.225:2020/v1/components/enc0/outputs/output3')
        .timeout(
      Duration(seconds: 3),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return DestSettings(code: 300);
    } else {
      //debugPrint('===================DESTINATION CALL RAW: ${json.decode(response.body)}');
      // If the server did return a 200 OK response,
      // then parse the JSON.
      //debugPrint('TEST: ${json.decode(response.body)}');
      return DestSettings.fromJSON(json.decode(response.body));
    }
  }
}