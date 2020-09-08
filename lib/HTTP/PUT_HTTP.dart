import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'HTTPClasses.dart';

class PUT {
  ///updateStreamSettings
  Future<UpdateStreamSettings> updateStreamSettings(
      String audioSource, String resolution, int bitrate) async {
    //var test = StreamConfig(bitrate: bitrate,resolution: resolution,audioSource: audioSource).toJson();
    //debugPrint('JSON ENCODE TEST: $test');

    final response = await http
        .put(
      'http://192.168.8.225:2020/v1/components/enc0/configuration',
      headers: <String, String>{
        'Content-Type': 'application/json; charset=utf-8',
      },
      body: StreamConfig(
              bitrate: bitrate,
              resolution: resolution,
              audioSource: audioSource)
          .toJson()
          .toString(),
    )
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
      return UpdateStreamSettings(code: 200, response: response.body);
    }
  }

  ///updateDestSettings
  Future<UpdateDestSettings> updateDestSettings(
      bool active, String rtmpServiceData) async {
    var test = DestConfig(active: active, rtmpServiceData: rtmpServiceData)
        .toJson()
        .toString();
    debugPrint('JSON DEST ENCODE TEST: $test');
    final response = await http
        .put(
      'http://192.168.8.225:2020/v1/components/enc0/outputs/output3',
      headers: <String, String>{
        'Content-Type': 'application/json;charset=UTF-8',
      },
      body: DestConfig(active: active, rtmpServiceData: rtmpServiceData)
          .toJson()
          .toString(),
    )
        //'{"name":"output3","active":true,"identifier":{"type":"rtmp","rtmp_status":["STREAM_OFF","AUTH_OFF"],"rtmp_service":{"value":"generic","possible_values":["generic","wowza","wowza_cloud","ustream","youtube","dacast","mediafusion","restream"]},"rtmp_service_data":"{\\"url\\":\\"rtmp://a.rtmp.youtube.com/live2/faq8-wpd6-e4fu-tfs9-5t37\\"}"}}')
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
      return UpdateDestSettings(code: 200, response: response.body);
    }
  }
}
