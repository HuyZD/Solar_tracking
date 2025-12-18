import 'dart:async';
import 'package:fl_chart/fl_chart.dart';
import 'tb_api.dart';

class TelemetryService {
  int x = 0;
  int y = 0;
  List<FlSpot> lightData = [];

  Future<void> update(Function onUpdated) async {
    final data = await TbApi.fetchTelemetry();
    if (data == null) return;

    if (data["servo_x"] != null) x = data["servo_x"][0]["value"];
    if (data["servo_y"] != null) y = data["servo_y"][0]["value"];

    if (data["light_percent"] != null) {
      double light = data["light_percent"][0]["value"].toDouble();
      double ts = DateTime.now().millisecondsSinceEpoch / 1000.0;

      lightData.add(FlSpot(ts, light));
      if (lightData.length > 200) lightData.removeAt(0);
    }

    onUpdated();
  }
}
