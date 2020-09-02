import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:castpak_application/HTTP/NetworkCalls.dart';
import 'package:flutter/material.dart';
import 'dart:io';

///GET Calls===================================================================
class GET {
  ///----------------------------------------------///
  ///               Calls to Router                ///
  ///----------------------------------------------///

  ///Hello - returns configured and connected status
  Future<Hello> hello() async {
    final response =
        await http.get('http://192.168.8.1/api/router/hello').timeout(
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
    final response = await http.get('http://192.168.8.1/api/internet/reachable',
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

  //TODO: api/modem/info GET call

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

///PUT Calls=================================================================================
class PUT {
  ///updateStreamSettings
  Future<UpdateStreamSettings> updateStreamSettings(
      String audioSource, String resolution, int bitrate) async {
    final response = await http
        .put('http://192.168.8.225:2020/v1/components/enc0/configuration',
            headers: <String, String>{
              'Content-Type': 'application/json; charset=utf-8',
            },
            body:
                '{"video_bitrate": {"value": $bitrate},"bitrate_mode": {"value": "constant"},"video_input": {"value": $audioSource},"audio_codec": {"value": "mpeg4_aac"},"audio_sample": {"value": "SAMPLE_48_khz"},"audio_bitrate_aac": {"value": 128},"latency_mode":{"value": "NORMAL"},"keyframe_interval": {"interval": 1000,"unit":"MILLISECONDS"},"scaling_resolution": {"value": $resolution},"limit_to_30_fps": {"value": true},"h264_level": {"value": "LVL3P1"},"h264_profile": {"value": "PROFILE_BASELINE"},"video_codec": {"value": "H264"},"h265_profile": {"value": "PROFILE_MAIN"}}')
        .timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return UpdateStreamSettings(code: 300, response: null);
    } else {
      //String s = response.toString();
      //debugPrint('RAW: ${response.body.toString()}');
      return UpdateStreamSettings(
          code: 200, response: response.body);
    }
  }

  ///updateDestSettings
  Future<UpdateDestSettings> updateDestSettings(
      bool active, String rtmpServiceData) async {
    final response = await http
        .put('http://192.168.8.225:2020/v1/components/enc0/outputs/output3',
        headers: <String, String>{
          'Content-Type': 'application/json;charset=UTF-8',
        },
        body:
        '{"name":"output3","active":true,"identifier":{"type":"rtmp","rtmp_status":["STREAM_OFF","AUTH_OFF"],"rtmp_service":{"value":"generic","possible_values":["generic","wowza","wowza_cloud","ustream","youtube","dacast","mediafusion","restream"]},"rtmp_service_data":"{\\"url\\":\\"rtmp://a.rtmp.youtube.com/live2/faq8-wpd6-e4fu-tfs9-5t37\\"}"}}')
        .timeout(
      Duration(seconds: 5),
      onTimeout: () {
        return null;
      },
    );
    if (response == null) {
      return UpdateDestSettings(code: 300, response: null);
    } else {
      //String s = response.toString();
      debugPrint('RAW DEST PUT: ${response.body.toString()}');
      return UpdateDestSettings(
          code: 200, response: response.body);
    }
  }
}

///POST Calls=================================================================================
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
  InternetReachable({this.code, this.reachable});
  factory InternetReachable.fromJSON(Map<String, dynamic> json) {
    return InternetReachable(
      code: json['code'],
      reachable: json['reachable'],
    );
  }
}

//TODO: api/modem/info class

///----------------------------------------------///
///              Calls to Encoder                ///
///----------------------------------------------///

///Encoder Components class
class EncComponents {
  final int code;
  final String name;
  final bool active;
  final bool valid;
  EncComponents({this.name, this.active, this.valid, this.code});
  factory EncComponents.fromJSON(List<dynamic> json) {
    return EncComponents(
      name: json[1]['name'],
      active: json[1]['active'],
      valid: json[1]['valid'],
    );
  }
}

///Encoder System Settings Class
class EncSystemID {
  final int code;
  final String id;
  EncSystemID({this.id, this.code});
  factory EncSystemID.fromJSON(Map<String, dynamic> json) {
    return EncSystemID(
      id: json['device_id'],
    );
  }
}

///Encoder Configuration Class
class EncConfig {
  final int code;
  final int bitrate;
  final String bitrateMode;
  final String videoInput;
  final int audioBitrate;
  final String resolution;
  final List<dynamic> possibleResolutions;
  EncConfig(
      {this.code,
      this.bitrate,
      this.bitrateMode,
      this.videoInput,
      this.audioBitrate,
      this.resolution,
      this.possibleResolutions});
  factory EncConfig.fromJSON(Map<String, dynamic> json) {
    return EncConfig(
      bitrate: json['video_bitrate']['value'],
      bitrateMode: json['bitrate_mode']['value'],
      videoInput: json['video_input']['value'],
      audioBitrate: json['audio_bitrate_aac']['value'],
      resolution: json['scaling_resolution']['value'],
      possibleResolutions: json['scaling_resolution']['possible_values'],
    );
  }
}
///Encoder Update Encoder Settings PUT
class UpdateStreamSettings {
  final int code;
  final String response;
  UpdateStreamSettings({this.response, this.code});
}

///GET Stream Destination Settings
class DestSettings {
  final int code;
  final String name;
  final bool active;
  final String type;
  // ignore: non_constant_identifier_names
  final List<String> RTMP_Status;
  final String service;
  // ignore: non_constant_identifier_names
  final String RTMP_Service_Data;

  DestSettings(
      {this.code,
        // ignore: non_constant_identifier_names
        this.name,this.active,this.type,this.RTMP_Status,this.service,this.RTMP_Service_Data});
  factory DestSettings.fromJSON(Map<String, dynamic> json) {
    return DestSettings(
      name: json['name'],
      active: json['active'],
      type: json['identifier']['type'],
      RTMP_Status: json['rtmp_status'],
      service: json['identifier']['rtmp_service']['value'],
      RTMP_Service_Data: json['rtmp_service_data'],
    );
  }
}

///Encoder Update Destination Settings PUT
class UpdateDestSettings {
  final int code;
  final String response;
  UpdateDestSettings({this.response, this.code});
}

