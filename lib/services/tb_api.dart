import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';

class TbApi {
  static String jwt = "";

  static Future<bool> login() async {
    final url = Uri.parse("$tbUrl/api/auth/login");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": userEmail,
        "password": userPass,
      }),
    );

    if (res.statusCode == 200) {
      jwt = jsonDecode(res.body)["token"];
      return true;
    }
    return false;
  }

  static Future<Map<String, dynamic>?> fetchTelemetry() async {
    if (jwt.isEmpty) return null;

    final url = Uri.parse(
        "$tbUrl/api/plugins/telemetry/DEVICE/$deviceId/values/timeseries"
            "?keys=servo_x,servo_y,light_percent");

    final res = await http.get(url, headers: {
      "Content-Type": "application/json",
      "X-Authorization": "Bearer $jwt"
    });

    if (res.statusCode == 200) return jsonDecode(res.body);
    return null;
  }
}
