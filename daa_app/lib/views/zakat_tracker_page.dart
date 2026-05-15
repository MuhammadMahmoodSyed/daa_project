import 'package:flutter/material.dart';

class ZakatTrackerPage extends StatefulWidget {
  const ZakatTrackerPage({super.key});

  @override
  State<ZakatTrackerPage> createState() => _ZakatTrackerPageState();
}

class _ZakatTrackerPageState extends State<ZakatTrackerPage> {
  final TextEditingController _idController = TextEditingController();
  int _currentStep = 0; // 0 = No data, 1-4 = Progress stages

  void _processTracking() {
    String input = _idController.text.trim();
    if (input.isEmpty) return;

    setState(() {
      // Logic: Use the last character of the ID to set the state
      // If the ID ends in 1, 2, 3, or 4, show that progress. 
      // This allows you to "demo" different stages by changing the ID.
      int lastDigit = int.tryParse(input.characters.last) ?? 1;
      _currentStep = lastDigit.clamp(1, 4);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Zakat Transparency Track")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _idController,
              decoration: InputDecoration(
                labelText: "Enter Transaction ID",
                hintText: "e.g., ZK-1001, ZK-1003",
                suffixIcon: IconButton(icon: const Icon(Icons.search), onPressed: _processTracking),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            const SizedBox(height: 30),
            if (_currentStep > 0) ...[
              _buildTimelineStep("Zakat Sent", "Funds cleared", _currentStep >= 1, false),
              _buildTimelineStep("Verified", "Shariah audit confirmed", _currentStep >= 2, false),
              _buildTimelineStep("Processing", "Identifying recipients", _currentStep >= 3, false),
              _buildTimelineStep("Delivered", "Recipient confirmed (Anonymous)", _currentStep >= 4, true),
            ] else 
              const Text("Enter an ID ending in 1-4 to track status", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineStep(String title, String sub, bool isDone, bool isLast) {
    return Row(
      children: [
        Column(
          children: [
            Icon(isDone ? Icons.check_circle : Icons.circle_outlined, color: isDone ? Colors.green : Colors.grey),
            if (!isLast) Container(width: 2, height: 40, color: isDone ? Colors.green : Colors.grey[300]),
          ],
        ),
        const SizedBox(width: 15),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDone ? Colors.black : Colors.grey)),
          Text(sub, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 25),
        ])
      ],
    );
  }
}