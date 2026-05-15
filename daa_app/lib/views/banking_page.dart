import 'package:flutter/material.dart';

class BankingPage extends StatefulWidget {
  const BankingPage({super.key});

  @override
  State<BankingPage> createState() => _BankingPageState();
}

class _BankingPageState extends State<BankingPage> {
  String _selectedPriority = 'Shariah Authenticity';
  
  // The Data Set
  final List<Map<String, dynamic>> _banks = [
    {'name': 'Meezan Bank', 'shariah': 10, 'profit': 5.5, 'type': 'Full Islamic'},
    {'name': 'BankIslami', 'shariah': 9, 'profit': 6.2, 'type': 'Full Islamic'},
    {'name': 'MCB Islamic', 'shariah': 8, 'profit': 7.0, 'type': 'Islamic Window'},
    {'name': 'Dubai Islamic', 'shariah': 9, 'profit': 5.8, 'type': 'Full Islamic'},
    {'name': 'Faysal Bank', 'shariah': 9, 'profit': 6.5, 'type': 'Transformed'},
  ];

  List<Map<String, dynamic>> _rankedBanks = [];

  @override
  void initState() {
    super.initState();
    _calculateRankings(); // Initial sort
  }

  // DAA Logic: Greedy Ranking Algorithm
  void _calculateRankings() {
    setState(() {
      _rankedBanks = List.from(_banks);
      _rankedBanks.sort((a, b) {
        if (_selectedPriority == 'Shariah Authenticity') {
          // Sort by Shariah Score (Higher is better)
          return b['shariah'].compareTo(a['shariah']);
        } else {
          // Sort by Profit Rate (Higher is better)
          return b['profit'].compareTo(a['profit']);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shariah Banking Tools"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Optimization Priority:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _selectedPriority,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: ['Shariah Authenticity', 'Profit Rate']
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (val) {
                setState(() => _selectedPriority = val!);
                _calculateRankings(); // Re-run algo on change
              },
            ),
            const SizedBox(height: 25),
            const Text(
              "Ranked Results:",
              style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32)),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: _rankedBanks.length,
                itemBuilder: (context, index) {
                  final bank = _rankedBanks[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: index == 0 ? const Color(0xFFC5A059) : const Color(0xFF2E7D32),
                        child: Text("${index + 1}", style: const TextStyle(color: Colors.white)),
                      ),
                      title: Text(bank['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("${bank['type']} • Profit: ${bank['profit']}%"),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          Text("${bank['shariah']}/10", style: const TextStyle(fontSize: 10)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}