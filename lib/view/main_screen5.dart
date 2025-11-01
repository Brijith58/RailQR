import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart'; // ✅ Syncfusion charts
import 'main_screen6.dart';

class MainScreen5 extends StatelessWidget {
  const MainScreen5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // 🔹 Dark background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Track Fitting Reports",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white, // 🔹 White text
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Warranty Expiry + Inspection Logs
            Row(
              children: [
                Expanded(child: _buildWarrantyCard()),
                const SizedBox(width: 20),
                Expanded(child: _buildInspectionLogs()),
              ],
            ),
            const SizedBox(height: 24),

            // Defect Probability Distribution
            _buildDefectDistribution(),
            const SizedBox(height: 24),

            // Dynamic AI Analysis (Line Chart)
            _buildDynamicGraph(),
            const SizedBox(height: 24),

            // 3D-like Maintenance Overview (Bar Chart)
            _build3DGraph(),
            const SizedBox(height: 32),

            // ✅ Analysis Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AdminDashboard(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 8,
                ),
                child: const Text(
                  "Analysis",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Warranty Card
  Widget _buildWarrantyCard() {
    return _darkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Warranty Expiry Alerts",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 14),
          _buildWarrantyRow("RF-1023", "15 days", "Critical", Colors.red),
          _buildWarrantyRow("RF-1051", "30 days", "Warning", Colors.orange),
          _buildWarrantyRow("RF-1099", "45 days", "Pending", Colors.blueGrey),
        ],
      ),
    );
  }

  Widget _buildWarrantyRow(
      String id, String expires, String status, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(id,
              style: const TextStyle(
                  fontWeight: FontWeight.w600, color: Colors.white)),
          Text(expires, style: const TextStyle(color: Colors.white70)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(status,
                style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12)),
          ),
        ],
      ),
    );
  }

  // Inspection Logs
  Widget _buildInspectionLogs() {
    return _darkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Recent Inspection Logs",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 14),
          _buildInspectionRow("2025-09-10", "J. Doe", "Warning", Colors.orange),
          _buildInspectionRow("2025-09-08", "A. Smith", "Critical", Colors.red),
          _buildInspectionRow(
              "2025-09-05", "B. Green", "Success", Colors.green),
        ],
      ),
    );
  }

  Widget _buildInspectionRow(
      String date, String inspector, String status, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(date,
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.white)),
          Text(inspector, style: const TextStyle(color: Colors.white70)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(status,
                style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12)),
          ),
        ],
      ),
    );
  }

  // Defect Probability Distribution
  Widget _buildDefectDistribution() {
    return _darkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Defect Probability Distribution",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 14),
          SizedBox(
            height: 220,
            child: BarChart(
              BarChartData(
                borderData: FlBorderData(show: false),
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            "${value.toInt()}%",
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 11),
                          );
                        }),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        List labels = [
                          "Rail Break",
                          "Fastener",
                          "Corrosion",
                          "Fatigue",
                          "Weld"
                        ];
                        if (value.toInt() < labels.length) {
                          return Text(labels[value.toInt()],
                              style: const TextStyle(
                                  fontSize: 10, color: Colors.white70));
                        }
                        return const Text("");
                      },
                    ),
                  ),
                ),
                barGroups: [
                  _buildBar(0, 25, Colors.pinkAccent), // Rail Break 25%
                  _buildBar(1, 40, Colors.lightGreenAccent), // Fastener 40%
                  _buildBar(2, 15, Colors.cyanAccent), // Corrosion 15%
                  _buildBar(3, 12, Colors.orangeAccent), // Fatigue 12%
                  _buildBar(4, 8, Colors.purpleAccent), // Weld 8%
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  BarChartGroupData _buildBar(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 20,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }

  // 🔹 Dynamic Line Chart
  Widget _buildDynamicGraph() {
    return _darkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("AI Dynamic Defect Trend (2025)",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 14),
          SizedBox(
            height: 220,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        List months = [
                          "Jan",
                          "Feb",
                          "Mar",
                          "Apr",
                          "May",
                          "Jun"
                        ];
                        if (value.toInt() < months.length) {
                          return Text(
                            months[value.toInt()],
                            style: const TextStyle(
                                fontSize: 11, color: Colors.white70),
                          );
                        }
                        return const Text("");
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 11),
                          );
                        }),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    color: Colors.blueAccent,
                    barWidth: 3,
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.blueAccent.withValues(alpha: 0.4),
                    ),
                    spots: const [
                      FlSpot(0, 8), // Jan
                      FlSpot(1, 12), // Feb
                      FlSpot(2, 18), // Mar
                      FlSpot(3, 22), // Apr
                      FlSpot(4, 28), // May
                      FlSpot(5, 35), // Jun
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 3D-like Graph using Syncfusion (2D styled)
  Widget _build3DGraph() {
    return _darkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("3D Maintenance Overview (Monthly Repairs)",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 14),
          SizedBox(
            height: 240,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(),
              primaryYAxis: NumericAxis(
                  title: AxisTitle(text: "Repairs Count"),
                  interval: 10,
                  minimum: 0,
                  maximum: 60),
              series: <CartesianSeries<_ChartData, String>>[
                ColumnSeries<_ChartData, String>(
                  dataSource: [
                    _ChartData("Jan", 42),
                    _ChartData("Feb", 38),
                    _ChartData("Mar", 55),
                    _ChartData("Apr", 32),
                    _ChartData("May", 48),
                  ],
                  xValueMapper: (_ChartData data, _) => data.x,
                  yValueMapper: (_ChartData data, _) => data.y,
                  color: Colors.deepPurpleAccent,
                  borderRadius: BorderRadius.circular(6),
                  dataLabelSettings: const DataLabelSettings(
                    isVisible: true,
                    textStyle: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Dark Card Reusable Widget
  Widget _darkCard({required Widget child}) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 600),
      tween: Tween<double>(begin: 0.9, end: 1),
      curve: Curves.easeOut,
      builder: (context, value, _) {
        return Transform.scale(
          scale: value,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8))
                ],
              ),
              child: child,
            ),
          ),
        );
      },
    );
  }
}

// Helper class for 3D Graph
class _ChartData {
  final String x;
  final double y;
  _ChartData(this.x, this.y);
}
