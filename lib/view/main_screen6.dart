import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // 🔹 Black background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Admin Panel Overview",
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
            // Top summary metrics
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildMetricCard("Total Stocked Fittings", "8,750",
                    "Across all railway zones", Colors.blue),
                _buildMetricCard("Lots with Critical Levels", "12",
                    "Requires immediate attention", Colors.red),
                _buildMetricCard("Average Stock Turnover", "90 Days",
                    "Efficiency in stock rotation", Colors.green),
                _buildMetricCard("Upcoming Warranty Expirations", "45",
                    "Next 30 days", Colors.orange),
              ],
            ),
            const SizedBox(height: 28),

            // Lot-wise Inventory + Inspection Reports
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildInventoryTable()),
                const SizedBox(width: 20),
                Expanded(child: _buildInspectionTable()),
              ],
            ),
            const SizedBox(height: 28),

            // Compliance + Role Based Access
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildComplianceTable()),
                const SizedBox(width: 20),
                Expanded(child: _buildRoleBasedAccess()),
              ],
            ),
            const SizedBox(height: 28),

            // Monthly Lot Inventory Trend
            _buildLotInventoryTrend(),
          ],
        ),
      ),
    );
  }

  // ===== METRIC CARD =====
  Widget _buildMetricCard(
      String title, String value, String subtitle, Color color) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[900], // 🔹 Dark card
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70)),
          const SizedBox(height: 10),
          Text(value,
              style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 6),
          Text(subtitle,
              style: const TextStyle(color: Colors.white54, fontSize: 12)),
        ],
      ),
    );
  }

  // ===== LOT-WISE INVENTORY =====
  Widget _buildInventoryTable() {
    return _sectionCard(
      title: "Detailed Lot-wise Inventory",
      actionText: "View All",
      children: [
        _buildInventoryRow(
            "LT001", "Rail Clip", "2500", "Zone A, Section 3", "Active",
            Colors.green),
        _divider(),
        _buildInventoryRow(
            "LT002", "Base Plate", "1200", "Zone B, Section 3", "Pending",
            Colors.orange),
        _divider(),
        _buildInventoryRow(
            "LT003", "Fastening Bolt", "5000", "Zone C, Section 2", "Active",
            Colors.green),
        _divider(),
        _buildInventoryRow(
            "LT004", "Insulated Joint", "300", "Zone A, Section 4", "Critical",
            Colors.red),
        _divider(),
        _buildInventoryRow(
            "LT005", "Gauges", "800", "Zone D, Section 1", "Active",
            Colors.green),
      ],
    );
  }

  Widget _buildInventoryRow(
      String lotId, String type, String qty, String location, String status,
      Color color) {
    return _tableRow([
      lotId,
      type,
      qty,
      location,
      _statusChip(status, color),
    ]);
  }

  // ===== INSPECTION REPORTS =====
  Widget _buildInspectionTable() {
    return _sectionCard(
      title: "Inspection Reports",
      actionText: "View All",
      children: [
        _tableRow([
          "IR001",
          "Zone A",
          "John Doe",
          "Minor wear",
          _statusChip("Review", Colors.blue)
        ]),
        _divider(),
        _tableRow([
          "IR002",
          "Zone B",
          "Jane Smith",
          "Base plate corrosion",
          _statusChip("Critical", Colors.red)
        ]),
        _divider(),
        _tableRow([
          "IR003",
          "Zone C",
          "Peter Jones",
          "No issues",
          _statusChip("Approved", Colors.green)
        ]),
      ],
    );
  }

  // ===== COMPLIANCE =====
  Widget _buildComplianceTable() {
    return _sectionCard(
      title: "Compliance Reports",
      actionText: "Generate",
      children: [
        _tableRow([
          "CR001",
          "EN 13481-2",
          "98",
          _statusChip("Approved", Colors.green)
        ]),
        _divider(),
        _tableRow([
          "CR002",
          "AREMA Ch.30",
          "92",
          _statusChip("Review", Colors.blue)
        ]),
        _divider(),
        _tableRow([
          "CR003",
          "FRA Part 213",
          "85",
          _statusChip("Critical", Colors.red)
        ]),
      ],
    );
  }

  // ===== ROLE BASED ACCESS =====
  Widget _buildRoleBasedAccess() {
    return _sectionCard(
      title: "Role-Based Access",
      actionText: "Manage",
      children: [
        _userRow("Alice Johnson", "Admin", Colors.blue),
        _divider(),
        _userRow("Bob Williams", "Supervisor", Colors.orange),
        _divider(),
        _userRow("Charlie Davis", "Analyst", Colors.purple),
      ],
    );
  }

  Widget _userRow(String name, String role, Color color) {
    return Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: color.withValues(alpha: 0.5),
          child: Text(name[0],
              style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 12),
        Expanded(
            child: Text(name,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white))),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: color.withValues(alpha: 0.5),
          ),
          child: Text(role,
              style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: 12)),
        ),
      ],
    );
  }

  // ===== INVENTORY TREND =====
  Widget _buildLotInventoryTrend() {
    return _sectionCard(
      title: "Monthly Lot Inventory Trend",
      actionText: "Analytics",
      children: [
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: LineChart(
            LineChartData(
              gridData: FlGridData(show: true, drawVerticalLine: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: true, reservedSize: 28)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      List months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"];
                      if (value.toInt() < months.length) {
                        return Text(months[value.toInt()],
                            style: const TextStyle(
                                fontSize: 11, color: Colors.white70));
                      }
                      return const Text("");
                    },
                  ),
                ),
              ),
              lineBarsData: [
                _buildLine(
                    Colors.pinkAccent, [1500, 2000, 1800, 2500, 1700, 2200]),
                _buildLine(Colors.lightGreenAccent,
                    [1200, 1400, 1500, 1600, 1650, 1800]),
              ],
            ),
          ),
        ),
      ],
    );
  }

  LineChartBarData _buildLine(Color color, List<double> values) {
    return LineChartBarData(
      isCurved: true,
      color: color,
      barWidth: 3,
      dotData: FlDotData(show: true),
      belowBarData: BarAreaData(show: true, color: color.withValues(alpha: 0.5)),
      spots: List.generate(
          values.length, (i) => FlSpot(i.toDouble(), values[i])),
    );
  }

  // ===== UTILITIES =====
  Widget _sectionCard(
      {required String title,
      required String actionText,
      required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.grey[900], // 🔹 Dark grey card
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 20,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(title, actionText),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }

  Widget _divider() => Divider(height: 18, color: Colors.white10);

  Widget _statusChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text,
          style: TextStyle(
              color: color, fontWeight: FontWeight.w600, fontSize: 12)),
    );
  }

  Widget _buildHeader(String title, String actionText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        Text(actionText,
            style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.w600,
                fontSize: 13)),
      ],
    );
  }

  Widget _tableRow(List<dynamic> cells) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: cells.map((cell) {
          if (cell is Widget) return cell;
          return Expanded(
            child: Text(cell.toString(),
                style:
                    const TextStyle(fontSize: 13, color: Colors.white70)),
          );
        }).toList(),
      ),
    );
  }
}
