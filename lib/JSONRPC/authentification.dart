import 'package:http/http.dart' as http;
import 'dart:convert';

class Auth {
  final String id;
  final String result;
  final String error;

  Auth({this.id, this.result, this.error});

  factory Auth.fromJson(Map<String, dynamic> json) {
    return Auth(
      id: json['id'],
      result: json['result'],
      error: json['error'],
    );
  }
}

Future<Auth> fetchAuth() async {
  final response = await http.post('http://192.168.1.1/cgi-bin/luci/rpc/auth',
      headers: {'Content-Type': 'application/json'},
      body: '{"id": "1","method": "login","params": ["root", "blackbox"]}');
  print(json.decode(response.body));
  print('-----------DONE------------------');
  if (response.statusCode == 200) {
    // If the server did return a 200 OK response, then parse the JSON.
    return Auth.fromJson(json.decode(response.body));
  } else {
    // If the server did not return a 200 OK response, then throw an exception.
    throw Exception('Failed to optain authentication');
  }
}
