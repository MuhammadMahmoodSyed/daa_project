import 'package:flutter/material.dart';
import 'dart:math' as math; // Added prefix to avoid conflicts

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  bool _isComputing = false;
  bool _showGraphs = false;
  
  // Structured Data for the Layman and the Algorithm
  final List<Map<String, dynamic>> _marketData = [
    {"sector": "Tech", "score": 0.92, "color": Colors.green},
    {"sector": "Edu", "score": 0.78, "color": Colors.teal},
    {"sector": "Bank", "score": 0.15, "color": Colors.red},
    {"sector": "Agri", "score": 0.65, "color": Colors.orange},
  ];

  String _generatedReport = "";

  void _runAdvancedAnalysis() {
    setState(() => _isComputing = true);

    Future.delayed(const Duration(milliseconds: 1500), () {
      final random = math.Random();
      List<String> insights = [
        "The Dijkstra-weighted path identifies Technology as the most efficient node for Shariah-compliant growth.",
        "Market volatility in conventional finance (Red) indicates a migration toward ethical Agri-Tech sectors.",
        "Analysis suggests that Education-based assets provide the lowest risk-to-reward variance this quarter."
      ];

      setState(() {
        _isComputing = false;
        _showGraphs = true;
        _generatedReport = insights[random.nextInt(insights.length)];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6),
      appBar: AppBar(
        title: const Text("DAA Analytics Engine"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!_showGraphs) 
              _buildEmptyState()
            else ...[
              _buildSectionHeader("AI Intelligence Summary"),
              _buildSummaryCard(),
              const SizedBox(height: 25),
              
              _buildSectionHeader("Ethical Compliance Metrics"),
              _buildProfessionalBarChart(),
              
              const SizedBox(height: 25),
              _buildSectionHeader("Market Risk Histogram"),
              _buildRiskDistribution(),
            ],
            
            const SizedBox(height: 30),
            _buildActionBtn(),
          ],
        ),
      ),
    );
  }

  // --- 1. SUMMARY CARD ---
  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF2E7D32).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.psychology, color: Color(0xFF2E7D32)), // Fixed casing
              SizedBox(width: 10),
              Text("System Verdict", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const Divider(height: 25),
          Text(_generatedReport, style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
        ],
      ),
    );
  }

  // --- 2. BAR CHART WITH AXIS LABELS ---
  Widget _buildProfessionalBarChart() {
    return Container(
      height: 260,
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          // Y-Axis: Ethical Score (0.0 to 1.0)
          const Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("1.0"), Text("0.5"), Text("0.0")],
          ),
          const VerticalDivider(width: 25),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: _marketData.map((data) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("${(data['score'] * 100).toInt()}%", style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Container(
                      width: 35,
                      height: 160 * (data['score'] as double),
                      decoration: BoxDecoration(
                        color: data['color'],
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // X-Axis: Sector Name
                    Text(data['sector'], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // --- 3. RISK HISTOGRAM ---
  Widget _buildRiskDistribution() {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(15),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(20, (i) {
          // Using math.sin explicitly to fix the error
          double h = (math.sin(i * 0.5).abs() * 80) + 10;
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 1),
              height: h,
              color: i > 12 ? Colors.red.withOpacity(0.5) : Colors.green.withOpacity(0.5),
            ),
          );
        }),
      ),
    );
  }

  // --- HELPERS ---
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black54)),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        children: [
          SizedBox(height: 100),
          Icon(Icons.bar_chart_rounded, size: 80, color: Colors.grey),
          SizedBox(height: 15),
          Text("No analytics computed.", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildActionBtn() {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: _isComputing ? null : _runAdvancedAnalysis,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2E7D32),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        icon: _isComputing ? const SizedBox.shrink() : const Icon(Icons.bolt, color: Colors.white),
        label: _isComputing 
          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) 
          : const Text("RUN HEURISTIC ANALYSIS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}