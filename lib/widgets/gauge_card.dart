import 'package:flutter/material.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';

class GaugeCard extends StatelessWidget {
  final String title;
  final int value;

  const GaugeCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        width: 150,
        height: 180,
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            SizedBox(height: 10),
            SleekCircularSlider(
              appearance: CircularSliderAppearance(
                size: 100,
                infoProperties: InfoProperties(
                  modifier: (val) => "${val.toInt()}°",
                  mainLabelStyle: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue),
                ),
              ),
              min: 0,
              max: 360,
              initialValue: value.toDouble(),
            ),
          ],
        ),
      ),
    );
  }
}
