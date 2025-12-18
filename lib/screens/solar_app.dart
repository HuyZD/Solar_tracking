import 'dart:async';
import 'package:flutter/material.dart';
import '../services/telemetry_service.dart';
import '../widgets/gauge_card.dart';
import '../widgets/light_chart.dart';
import '../widgets/manual_control.dart';
import 'login_screen.dart';

class SolarApp extends StatefulWidget {
  @override
  _SolarAppState createState() => _SolarAppState();
}

class _SolarAppState extends State<SolarApp> {
  bool systemOn = true;
  bool autoMode = true;

  final telemetry = TelemetryService();

  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 1), (_) {
      telemetry.update(() => setState(() {}));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Solar Tracking IoT",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Switch(
                  value: systemOn,
                  onChanged: (v) => setState(() => systemOn = v),
                ),
                Text(systemOn ? "System ON" : "System OFF",
                    style:
                    TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),

            ToggleButtons(
              isSelected: [autoMode, !autoMode],
              onPressed: (i) => setState(() => autoMode = (i == 0)),
              borderRadius: BorderRadius.circular(10),
              children: [
                Padding(padding: EdgeInsets.all(12), child: Text("Auto")),
                Padding(padding: EdgeInsets.all(12), child: Text("Manual")),
              ],
            ),

            SizedBox(height: 20),

            IgnorePointer(
              ignoring: !systemOn,
              child: Opacity(
                opacity: systemOn ? 1 : 0.3,
                child:
                autoMode ? autoUI() : ManualControls(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget autoUI() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GaugeCard(title: "X Position", value: telemetry.x),
            GaugeCard(title: "Y Position", value: telemetry.y),
          ],
        ),
        SizedBox(height: 20),
        LightChart(data: telemetry.lightData),
      ],
    );
  }
}
