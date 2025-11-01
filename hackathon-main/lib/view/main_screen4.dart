import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'main_screen5.dart';

class MainScreen4 extends StatefulWidget {
  const MainScreen4({super.key});

  @override
  State<MainScreen4> createState() => _MainScreen4State();
}

class _MainScreen4State extends State<MainScreen4> {
  Timer? timer;
  int xValue = 0;

  // ---- Simulated dynamic data (replace with parsed CSV later) ----
  List<FlSpot> onTimeDelivery = [
    FlSpot(0, 85),
    FlSpot(1, 88),
    FlSpot(2, 90),
    FlSpot(3, 87),
    FlSpot(4, 92),
  ];

  List<double> qualityScores = [20, 35, 15, 30]; // bars for A+, B, B+, C
  List<double> responseTimes = [40, 35, 25]; // pie: <3hrs, 3–6hrs, >6hrs

  List<FlSpot> costEffHigh = [
    FlSpot(0, 60),
    FlSpot(1, 62),
    FlSpot(2, 64),
    FlSpot(3, 66),
    FlSpot(4, 70),
  ];
  List<FlSpot> costEffLow = [

    FlSpot(0, 40),
    FlSpot(1, 38),
    FlSpot(2, 36),
    FlSpot(3, 35),
    FlSpot(4, 30),
  ];

  @override
  void initState() {
    super.initState();

    // update every 30s
    timer = Timer.periodic(const Duration(seconds: 60), (_) {
      setState(() {
        xValue++;
        onTimeDelivery.add(FlSpot(xValue.toDouble(), 85 + (xValue % 10)));
        if (onTimeDelivery.length > 8) onTimeDelivery.removeAt(0);

        qualityScores = [
          (qualityScores[0] + 2) % 50,
          (qualityScores[1] + 3) % 50,
          (qualityScores[2] + 4) % 50,
          (qualityScores[3] + 5) % 50,
        ];

        responseTimes = [
          (responseTimes[0] + 5) % 50,
          (responseTimes[1] + 3) % 50,
          (responseTimes[2] + 2) % 50,
        ];

        costEffHigh.add(FlSpot(xValue.toDouble(), 60 + (xValue % 10)));
        costEffLow.add(FlSpot(xValue.toDouble(), 40 - (xValue % 5)));

        if (costEffHigh.length > 8) costEffHigh.removeAt(0);
        if (costEffLow.length > 8) costEffLow.removeAt(0);
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // ----- Build -----
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 4,
        title: const Text(
          "Track Fitting Dashboard",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Inventory Section
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("5,800 Total Fittings",
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 16),
                  buildProgress("In Use", 0.72, Colors.blueAccent),
                  buildProgress("Spare", 0.21, Colors.greenAccent),
                  buildProgress("Maintenance", 0.07, Colors.orangeAccent),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // AI Defect Prediction (Graph)
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("AI Defect Prediction Overview",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 240,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                            axisNameWidget: const Text("Defects",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 12)),
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) => Text(
                                value.toInt().toString(),
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            axisNameWidget: const Text("Month",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 12)),
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                List months = [
                                  "Jan",
                                  "Feb",
                                  "Mar",
                                  "Apr",
                                  "May",
                                  "Jun",
                                  "Jul"
                                ];
                                if (value.toInt() < months.length) {
                                  return Text(
                                    months[value.toInt()],
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.white70),
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                        ),
                        lineBarsData: [
                          buildLine(Colors.blueAccent, [8, 10, 13, 16, 20, 23, 28]),
                          buildLine(Colors.redAccent, [7, 9, 12, 15, 19, 21, 27]),
                          buildLine(Colors.greenAccent, [6, 8, 11, 14, 18, 20, 25]),
                          buildLine(Colors.orangeAccent, [5, 7, 10, 13, 17, 19, 24]),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Vendor Performance
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Vendor Performance Metrics",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 1.5,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    children: [
                      _buildOnTimeDelivery(),
                      _buildQualityScore(),
                      _buildResponseTime(),
                      _buildCostEfficiency(),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ✅ Next Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const MainScreen5()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 10,
                  shadowColor: Colors.deepPurpleAccent.withValues(alpha: 0.5),
                ),
                child: const Text(
                  "Next",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------- Vendor Widgets -----------------

  Widget _buildOnTimeDelivery() {
    return _metricWrapper(
      "On-Time Delivery",
      Colors.greenAccent,
      LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              axisNameWidget: const Text("Delivery %", style: TextStyle(color: Colors.white70, fontSize: 10)),
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              axisNameWidget: const Text("Vendor", style: TextStyle(color: Colors.white70, fontSize: 10)),
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) => Text(
                  "V${value.toInt()}",
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              color: Colors.greenAccent,
              barWidth: 3,
              belowBarData: BarAreaData(
                show: true,
                color: Colors.greenAccent.withValues(alpha: 0.2),
              ),
              spots: onTimeDelivery,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQualityScore() {
    return _metricWrapper(
      "Quality Score",
      Colors.blueAccent,
      BarChart(
        BarChartData(
          borderData: FlBorderData(show: false),
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              axisNameWidget: const Text("Count", style: TextStyle(color: Colors.white70, fontSize: 10)),
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              axisNameWidget: const Text("Score", style: TextStyle(color: Colors.white70, fontSize: 10)),
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  List labels = ["A+", "B", "B+", "C"];
                  if (value.toInt() < labels.length) {
                    return Text(
                      labels[value.toInt()],
                      style: const TextStyle(color: Colors.white70, fontSize: 10),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
          ),
          barGroups: List.generate(qualityScores.length, (i) {
            return BarChartGroupData(x: i, barRods: [
              BarChartRodData(
                toY: qualityScores[i],
                color: Colors.blueAccent,
                width: 14,
              )
            ]);
          }),
        ),
      ),
    );
  }

  Widget _buildResponseTime() {
    return _metricWrapper(
      "Response Time",
      Colors.orangeAccent,
      PieChart(
        PieChartData(
          sections: [
            PieChartSectionData(
                value: responseTimes[0],
                title: "<3h",
                color: Colors.orangeAccent,
                radius: 40),
            PieChartSectionData(
                value: responseTimes[1],
                title: "3–6h",
                color: Colors.amber,
                radius: 40),
            PieChartSectionData(
                value: responseTimes[2],
                title: ">6h",
                color: Colors.redAccent,
                radius: 40),
          ],
          sectionsSpace: 2,
          centerSpaceRadius: 18,
        ),
      ),
    );
  }

  Widget _buildCostEfficiency() {
    return _metricWrapper(
      "Cost Efficiency",
      Colors.purpleAccent,
      LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              axisNameWidget: const Text("Count", style: TextStyle(color: Colors.white70, fontSize: 10)),
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              axisNameWidget: const Text("Vendor", style: TextStyle(color: Colors.white70, fontSize: 10)),
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) => Text(
                  "V${value.toInt()}",
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              color: Colors.purpleAccent,
              barWidth: 3,
              spots: costEffHigh,
            ),
            LineChartBarData(
              isCurved: true,
              color: Colors.redAccent,
              barWidth: 3,
              spots: costEffLow,
            ),
          ],
        ),
      ),
    );
  }

  // ----------------- Helper widgets -----------------

  static Widget buildProgress(String title, double value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$title: ${(value * 100).toInt()}%",
            style: const TextStyle(color: Colors.white, fontSize: 14)),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 12,
            backgroundColor: Colors.white12,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }

  static LineChartBarData buildLine(Color color, List<double> values) {
    return LineChartBarData(
      isCurved: true,
      barWidth: 3,
      color: color,
      dotData: const FlDotData(show: true),
      belowBarData: BarAreaData(
        show: true,
        color: color.withValues(alpha: 0.2),
      ),
      spots: List.generate(
        values.length,
        (index) => FlSpot(index.toDouble(), values[index]),
      ),
    );
  }

  static Widget _buildCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.7),
              blurRadius: 12,
              offset: const Offset(0, 6))
        ],
      ),
      child: child,
    );
  }

  Widget _metricWrapper(String title, Color color, Widget chart) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: color.withValues(alpha: 0.15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.6),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 14, color: Colors.white70, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Expanded(child: chart),
        ],
      ),
    );
  }
}