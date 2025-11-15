// import 'package:flutter/material.dart';
import 'package:fe_apps/src/features/project/mock_service.dart';
import 'package:logger/logger.dart';
// import 'package:fe_apps/features/project/services.dart';

class ProjectRepository {
  Future<List> getProjectList(bool debug) async {
    bool debug0 = debug;

    var logger = Logger();

    if (debug0 == true) {
      var jsonFilePath = '../../../assets/mock_data/project_list.json';

      var filePath = jsonFilePath;
      final projects = await loadProjectsFromFile(filePath);

      for (var project in projects) {
        logger.d('ID: ${project[0]}, Name: ${project[1]}');
      }

      return projects;
    } else {
      // Return empty list when not in debug mode
      return [];
    }
  }
}
