import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class LightChart extends StatelessWidget {
  final List<FlSpot> data;

  const LightChart({required this.data});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        height: 300,
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Light Intensity",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("Realtime – last 1 minute",
                style: TextStyle(color: Colors.grey.shade600)),
            SizedBox(height: 10),

            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: LineChart(
                  LineChartData(
                    minY: 0,
                    maxY: 100,
                    minX: data.isNotEmpty ? data.last.x - 30 : 0,
                    maxX: data.isNotEmpty ? data.last.x : 0,

                    gridData: FlGridData(show: true),

                    lineBarsData: [
                      LineChartBarData(
                        spots: data,
                        isCurved: true,
                        color: Colors.blue,
                        barWidth: 3,
                        belowBarData: BarAreaData(
                          show: true,
                          color: Colors.blue.withOpacity(0.15),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
