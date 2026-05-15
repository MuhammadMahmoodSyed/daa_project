import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/path_model.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService _api = ApiService();
  PathResult? _data;
  bool _loading = false;

  void _getAlgorithmResult() async {
    setState(() => _loading = true);
    try {
      final result = await _api.fetchDijkstraData();
      setState(() => _data = result);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Optimization Engine", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            // Branding Area
            Icon(Icons.auto_graph, size: 80, color: Color(0xFFC5A059)), // Gold icon
            SizedBox(height: 10),
            Text("NOOR-E-UMMAH", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
            Divider(color: Color(0xFFC5A059), thickness: 1, indent: 50, endIndent: 50),
            SizedBox(height: 40),

            // Result Display
            _data == null 
            ? Text("Click to calculate the optimal path for the revival.")
            : Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    Text(_data!.mission, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 10),
                    Text("Algorithm: ${_data!.algorithm}"),
                    Text("Complexity: ${_data!.complexity}"),
                    SizedBox(height: 10),
                    Text("Shortest Distance: ${_data!.distance}", style: TextStyle(fontSize: 24, color: Color(0xFF2E7D32), fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            
            Spacer(),
            
            // Action Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _loading ? null : _getAlgorithmResult,
                child: _loading ? CircularProgressIndicator(color: Colors.white) : Text("Run Dijkstra Algorithm"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}