import 'dart:async';
import 'package:flutter/material.dart';

class ManualControls extends StatefulWidget {
  @override
  _ManualControlsState createState() => _ManualControlsState();
}

class _ManualControlsState extends State<ManualControls> {
  Timer? holdTimer;

  Widget btn(String label, IconData icon, String cmd) {
    return GestureDetector(
      onTapDown: (_) {
        holdTimer = Timer.periodic(Duration(milliseconds: 120), (_) {});
      },
      onTapUp: (_) => holdTimer?.cancel(),
      onTapCancel: () => holdTimer?.cancel(),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade100,
          foregroundColor: Colors.blue.shade900,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: EdgeInsets.all(20),
        ),
        onPressed: () {},
        child: Column(children: [
          Icon(icon, size: 32),
          Text(label),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("MANUAL CONTROL",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),

        btn("Up", Icons.keyboard_arrow_up, "up"),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            btn("Left", Icons.keyboard_arrow_left, "left"),
            btn("Right", Icons.keyboard_arrow_right, "right"),
          ],
        ),

        btn("Down", Icons.keyboard_arrow_down, "down"),
      ],
    );
  }
}
