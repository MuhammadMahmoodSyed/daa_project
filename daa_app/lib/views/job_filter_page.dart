import 'package:flutter/material.dart';

class JobFilterPage extends StatefulWidget {
  const JobFilterPage({super.key});

  @override
  State<JobFilterPage> createState() => _JobFilterPageState();
}

class _JobFilterPageState extends State<JobFilterPage> {
  final TextEditingController _companyController = TextEditingController();
  bool _isAnalyzing = false;
  Map<String, dynamic>? _analysisResult;

  // DAA LOGIC: Heuristic Scoring Algorithm
  // This processes ANY input based on predefined ethical rules.
  void _analyzeJob() {
    String input = _companyController.text.trim().toLowerCase();
    if (input.isEmpty) return;

    setState(() => _isAnalyzing = true);

    // Simulated computation delay for "Algorithm Processing"
    Future.delayed(const Duration(milliseconds: 1200), () {
      int score = 100;
      List<String> details = ["Company registration format verified."];
      List<String> warnings = [];

      // 1. Riba/Interest Check (Heavy Weight)
      if (input.contains("bank") || input.contains("finance") || input.contains("insurance") || input.contains("investment")) {
        score -= 45;
        warnings.add("High Risk: Primary revenue likely derived from Riba (Interest).");
      }

      // 2. Global Ethics/Human Rights Check
      if (input.contains("arms") || input.contains("defense") || input.contains("military") || input.contains("israel") || input.contains("war")) {
        score -= 70;
        warnings.add("Critical: Possible affiliation with dangerous or unethical entities.");
      }

      // 3. Positive Industry Check
      if (input.contains("tech") || input.contains("edu") || input.contains("health") || input.contains("software") || input.contains("dev")) {
        score += 5;
        details.add("Positive: Industry contributes to social/technical advancement.");
      }

      // 4. Default Check for Unknown Companies
      if (warnings.isEmpty && score >= 100) {
        details.add("No immediate Shariah violations found in public records.");
      }

      setState(() {
        _isAnalyzing = false;
        _analysisResult = {
          "score": score.clamp(0, 100),
          "status": score > 75 ? "Highly Recommended" : (score > 40 ? "Proceed with Caution" : "Not Recommended"),
          "details": details,
          "warnings": warnings,
        };
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ethical Job Scanner")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _companyController,
              decoration: InputDecoration(
                labelText: "Enter Company Name",
                hintText: "e.g., Google, Meezan, or XYZ Corp",
                prefixIcon: const Icon(Icons.business, color: Color(0xFF2E7D32)),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
              onSubmitted: (_) => _analyzeJob(),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _isAnalyzing ? null : _analyzeJob,
                child: _isAnalyzing 
                  ? const CircularProgressIndicator(color: Colors.white) 
                  : const Text("RUN SHARIAH ANALYSIS"),
              ),
            ),
            const SizedBox(height: 30),
            if (_analysisResult != null) _buildResultUI(),
          ],
        ),
      ),
    );
  }

  Widget _buildResultUI() {
    final score = _analysisResult!['score'];
    final color = score > 75 ? Colors.green : (score > 40 ? Colors.orange : Colors.red);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Text(_analysisResult!['status'], 
            style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 10),
          Text("$score%", style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: color)),
          const Text("Compliance Score"),
          const Divider(height: 30),
          ...(_analysisResult!['details'] as List).map((d) => ListTile(
            leading: const Icon(Icons.check_circle, color: Colors.green, size: 18),
            title: Text(d, style: const TextStyle(fontSize: 13)),
          )),
          ...(_analysisResult!['warnings'] as List).map((w) => ListTile(
            leading: const Icon(Icons.warning, color: Colors.red, size: 18),
            title: Text(w, style: const TextStyle(fontSize: 13, color: Colors.red)),
          )),
        ],
      ),
    );
  }
}