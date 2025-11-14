import 'package:flutter/material.dart';

class Project extends ChangeNotifier {
  String? projectName;
  String? projectId;

  List projectList = [];

  void getProjectList() {}

  void createProject(String projectName) {
    this.projectName = projectName;
  }

  void deleteProject(String projectId) {
    this.projectId = projectId;
  }
}
