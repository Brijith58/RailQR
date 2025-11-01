import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'main_screen4.dart'; // ✅ updated import

class MainScreen3 extends StatefulWidget {
  const MainScreen3({super.key});

  @override
  State<MainScreen3> createState() => _MainScreen3State();
}

class _MainScreen3State extends State<MainScreen3>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1))
          ..forward();
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildCard({required Widget child}) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      tween: Tween<double>(begin: 0.9, end: 1.0),
      builder: (context, scale, widget) {
        return Transform.scale(
          scale: scale,
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 12,
            shadowColor: Colors.deepPurple.withValues(alpha: 0.5),
            margin: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
            color: Colors.grey.shade900, // Dark card
            child: Padding(padding: const EdgeInsets.all(20), child: child),
          ),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // ✅ Deep black background
      appBar: AppBar(
        title: const Text(
          "Fitting Details",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 6,
        backgroundColor: Colors.grey.shade900,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.indigo, Colors.cyan],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeIn,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              // Overview Card
              _buildCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Text("📊 Overview",
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        Spacer(),
                        Icon(Icons.qr_code, color: Colors.white70),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _infoRow("Vendor", "Global Rail Solutions"),
                    _infoRow("Lot Number", "LNS-2023-04-1234"),
                    _infoRow("Supply Date", "2023-04-15"),
                    _infoRow("Installation Date", "2023-04-20"),
                    _infoRow("Last Inspection", "2024-01-30"),
                  ],
                ),
              ),

              // Warranty Card
              _buildCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Text("🛡 Warranty & Alerts",
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        Spacer(),
                        Icon(Icons.shield, color: Colors.white70),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text("Warranty Valid till  2025-04-15",
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.white)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.verified,
                            color: Colors.greenAccent, size: 22),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.greenAccent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text("SAFE",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.greenAccent)),
                        ),
                        const SizedBox(width: 10),
                        const Text("Current Status",
                            style:
                                TextStyle(color: Colors.white70, fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      "Routine inspection: ✅ No major defects. Minor wear around fastenings but within tolerance.",
                      style: TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Report Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Get.to(() => const MainScreen4()); // ✅ Navigate to MainScreen4
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    elevation: 10,
                    shadowColor: Colors.deepPurple.withValues(alpha: 0.5),
                  ),
                  icon: const Icon(Icons.report_problem, color: Colors.white),
                  label: const Text("Report Defect",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),

      // ✅ Bottom Nav
      bottomNavigationBar: TweenAnimationBuilder(
        duration: const Duration(milliseconds: 700),
        tween: Tween<double>(begin: 0, end: 1),
        builder: (context, value, child) => Transform.scale(
          scale: value,
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.grey.shade900,
            selectedItemColor: Colors.deepPurpleAccent,
            unselectedItemColor: Colors.white70,
            showUnselectedLabels: true,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: "Scan"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.error_outline), label: "Defects"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.history), label: "History"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.settings), label: "Settings"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(title,
              style: const TextStyle(color: Colors.white70, fontSize: 15)),
          const Spacer(),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontSize: 15)),
        ],
      ),
    );
  }
}
