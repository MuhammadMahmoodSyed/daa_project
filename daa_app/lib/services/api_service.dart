import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/path_model.dart';

class ApiService {
  Future<PathResult> fetchDijkstraData() async {
    // 10.0.2.2 is for Android Emulator. Use your PC IP for a real phone.
    final url = Uri.parse('http://localhost:8000/calculate-path');
    
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return PathResult.fromJson(json.decode(response.body));
      } else {
        throw Exception("Server Error");
      }
    } catch (e) {
      throw Exception("Could not connect to Laravel: $e");
    }
  }
}