class ProjectModel {
  final String id;
  final String name;
  final String circuit;

  ProjectModel({required this.id, required this.name, required this.circuit});

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] as String,
      name: json['project_name'] as String,
      circuit: json['circuit'] as String,
    );
  }
}

