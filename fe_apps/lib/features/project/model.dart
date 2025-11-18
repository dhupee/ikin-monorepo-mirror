class Project {
  final String id;
  final String name;
  final String circuit;

  Project({
    required this.id,
    required this.name,
    required this.circuit,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      name: json['project_name'] as String,
      circuit: json['circuit'] as String,
    );
  }
}