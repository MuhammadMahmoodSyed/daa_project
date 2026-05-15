class PathResult {
  final String mission;
  final String algorithm;
  final String complexity;
  final int distance;

  PathResult({
    required this.mission, 
    required this.algorithm, 
    required this.complexity, 
    required this.distance
  });

  // This converts the JSON from Laravel into a Flutter Object
  factory PathResult.fromJson(Map<String, dynamic> json) {
    return PathResult(
      mission: json['mission'],
      algorithm: json['algorithm_used'],
      complexity: json['complexity'],
      distance: json['shortest_distance'],
    );
  }
}