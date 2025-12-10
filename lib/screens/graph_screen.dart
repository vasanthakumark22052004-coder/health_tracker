// ✅ Updated graph screen with NEW fl_chart syntax (FIXED)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/health_provider.dart';

class GraphScreen extends StatelessWidget {
  const GraphScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final hp = Provider.of<HealthProvider>(context);
    final logs = hp.logs;

    logs.sort((a, b) => a.date.compareTo(b.date));
    final last7 = logs.length > 7 ? logs.sublist(logs.length - 7) : logs;

    return Scaffold(
      appBar: AppBar(title: const Text('Graphs')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(
              'Steps (Last ${last7.length} Days)',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),

            if (last7.isEmpty)
              const Expanded(child: Center(child: Text("No data")))
            else
              Expanded(
                child: LineChart(
                  LineChartData(
                    minY: 0,

                    // ✅ NEW TITLES SYSTEM
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            if (value % 1000 != 0) return const SizedBox();
                            return Text(
                              value.toInt().toString(),
                              style: const TextStyle(fontSize: 10),
                            );
                          },
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            int i = value.toInt();
                            if (i < 0 || i >= last7.length) {
                              return const SizedBox();
                            }
                            return Text(
                              last7[i].date.day.toString(),
                              style: const TextStyle(fontSize: 10),
                            );
                          },
                        ),
                      ),
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),

                    // ✅ LINE DATA
                    lineBarsData: [
                      LineChartBarData(
                        spots: List.generate(
                          last7.length,
                          (i) => FlSpot(
                            i.toDouble(),
                            last7[i].steps.toDouble(),
                          ),
                        ),
                        isCurved: true,
                        dotData: FlDotData(show: true),
                        belowBarData: BarAreaData(show: false),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
