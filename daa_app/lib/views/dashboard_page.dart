import 'package:flutter/material.dart';
import 'job_filter_page.dart';
import 'zakat_tracker_page.dart';
import 'banking_page.dart';
import 'analytics_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBF9), // Clean background
      appBar: AppBar(
        title: const Text("Noor-E-Ummah 360"),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Welcome Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
              decoration: const BoxDecoration(
                color: Color(0xFF2E7D32), // Emerald Green
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "As-salamu alaykum,",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Muhammad",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Your Gateway to Shariah-Aligned Optimization",
                    style: TextStyle(color: Colors.white60, fontSize: 14),
                  ),
                ],
              ),
            ),

            // Modules Grid
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                childAspectRatio: 0.9,
                children: [
                  _buildModuleCard(
                    context,
                    title: "Ethical Jobs",
                    subtitle: "AI Shariah Filter",
                    icon: Icons.work_history_outlined,
                    color: Colors.green.shade700,
                  ),
                  _buildModuleCard(
                    context,
                    title: "Zakat Track",
                    subtitle: "Full Transparency",
                    icon: Icons.volunteer_activism_outlined,
                    color: Colors.amber.shade800,
                  ),
                  _buildModuleCard(
                    context,
                    title: "Islamic Bank",
                    subtitle: "Riba-Free Tools",
                    icon: Icons.account_balance_outlined,
                    color: Colors.blue.shade700,
                  ),
                  _buildModuleCard(
                    context,
                    title: "Analytics",
                    subtitle: "DAA Engine",
                    icon: Icons.analytics_outlined,
                    color: Colors.teal.shade700,
                  ),
                ],
              ),
            ),
            
            // Vision Quote
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              child: Text(
                "\"Seek the path that is most upright.\"",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleCard(BuildContext context,
      {required String title,
      required String subtitle,
      required IconData icon,
      required Color color}) {
    return InkWell(
      onTap: () {
        // Navigation Logic
        Widget destination;
        if (title == "Ethical Jobs") {
          destination = const JobFilterPage();
        } else if (title == "Zakat Track") {
          destination = const ZakatTrackerPage();
        } else if (title == "Islamic Bank") {
          destination = const BankingPage();
        } else {
          destination = const AnalyticsPage();
        }

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        );
      },
      borderRadius: BorderRadius.circular(25),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.grey, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}