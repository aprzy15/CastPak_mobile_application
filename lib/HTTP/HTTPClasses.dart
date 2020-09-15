


import 'package:castpak_application/Design_Elements/constants.dart';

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

///RepeaterEnable - Stores configured and connected status
class RepeaterEnable {
  final int code;
  RepeaterEnable({this.code});
  factory RepeaterEnable.fromJSON(Map<String, dynamic> json) {
    return RepeaterEnable(
      code: json['code'],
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

class ModemInfo {
  final int code;
  final List<ModemBody> modems;
  // ignore: non_constant_identifier_names

  // ignore: non_constant_identifier_names
  ModemInfo({this.code, this.modems});
  factory ModemInfo.fromJSON(Map<String, dynamic> json) {
    var list = json['modems'] as List;
    List<ModemBody> modemList = list.map((i) => ModemBody.fromJSON(i)).toList();
    return ModemInfo(
      code: json['code'],
      modems: modemList,
    );
  }
}

class ModemBody {
  // ignore: non_constant_identifier_names
  final String IMEI;
  final String carrier;
  final int signal;
  final String up;
  // ignore: non_constant_identifier_names
  final int SIM_status;
  // ignore: non_constant_identifier_names
  ModemBody({this.IMEI, this.carrier, this.signal, this.SIM_status, this.up});
  factory ModemBody.fromJSON(Map<String, dynamic> json) {
    return ModemBody(
      IMEI: json['IMEI'],
      carrier: json['carrier'],
      signal: json['signal'],
      SIM_status: json['SIM_status'],
      up: json['up']
    );
  }
}

class AutoModem {
  final int code;
  AutoModem({this.code});
  factory AutoModem.fromJSON(Map<String, dynamic> json) {
    return AutoModem(
      code: json['code'],
    );
  }
}

class EnableModem {
  final int code;
  EnableModem({this.code});
  factory EnableModem.fromJSON(Map<String, dynamic> json) {
    return EnableModem(
      code: json['code'],
    );
  }
}

class SetModem {
  final int code;
  SetModem({this.code});
  factory SetModem.fromJSON(Map<String, dynamic> json) {
    return SetModem(
      code: json['code'],
    );
  }
}

class ApUpdatePwd {
  final int code;
  ApUpdatePwd({this.code});
  factory ApUpdatePwd.fromJSON(Map<String, dynamic> json) {
    return ApUpdatePwd(
      code: json['code'],
    );
  }
}

class ApUpdateSsid {
  final int code;
  ApUpdateSsid({this.code});
  factory ApUpdateSsid.fromJSON(Map<String, dynamic> json) {
    return ApUpdateSsid(
      code: json['code'],
    );
  }
}

class ChangeAdminPwd {
  final int code;
  ChangeAdminPwd({this.code});
  factory ChangeAdminPwd.fromJSON(Map<String, dynamic> json) {
    return ChangeAdminPwd(
      code: json['code'],
    );
  }
}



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

///Destination settings JSON Encoding
class DestConfig {
  final bool active;
  final String rtmpServiceData;

  DestConfig({this.active, this.rtmpServiceData});

  Map<String, dynamic> toJson() => {
    '"name"': '"output3"',
    '"active"': active.toString(),
    '"identifier"': identifier(rtmpServiceData),
  };
}

identifier(rtmpServiceData) {
  Map<String, dynamic> map1 = {
    '"type"': '"rtmp"',
    '"rtmp_status"': rtmpStatus.toString(),
    '"rtmp_service"': rtmpService,
    '"rtmp_service_data"': '"'+rtmpServiceData+'"'
  };
  return map1;
}

class StreamConfig {
  final String audioSource;
  final String resolution;
  final int bitrate;

  StreamConfig({this.bitrate, this.resolution, this.audioSource});

  Map<String, dynamic> toJson() => {
        '"video_bitrate"': valToJSON(bitrate),
        '"bitrate_mode"': valToJSON('"constant"'),
        '"video_input"': valToJSON('"' + audioSource + '"'),
        '"audio_codec"': valToJSON('"mpeg4_aac"'),
        '"audio_sample"': valToJSON('"SAMPLE_48_khz"'),
        '"audio_bitrate_aac"': valToJSON(128),
        '"latency_mode"': valToJSON('"NORMAL"'),
        '"keyframe_interval"': val2ToJSON(1000, '"MILLISECONDS"'),
        '"scaling_resolution"': valToJSON('"' + resolution + '"'),
        '"limit_to_30_fps"': valToJSON(true),
        '"h264_level"': valToJSON('"LVL3P1"'),
        '"h264_profile"': valToJSON('"PROFILE_BASELINE"'),
        '"video_codec"': valToJSON('"H264"'),
        '"h265_profile"': valToJSON('"PROFILE_MAIN"'),
      };
}

valToJSON(val) {
  Map<String, dynamic> map1 = {'"value"': val};
  return map1;
}

val2ToJSON(interval, unit) {
  Map<String, dynamic> map1 = {'"interval"': interval, '"unit"': unit};
  return map1;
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
      this.name,
      this.active,
      this.type,
      // ignore: non_constant_identifier_names
      this.RTMP_Status,
      this.service,
      // ignore: non_constant_identifier_names
      this.RTMP_Service_Data});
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
