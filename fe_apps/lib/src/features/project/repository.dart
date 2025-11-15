import 'package:logger/logger.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';

class ProjectRepository {
  Future<List> getProjectList(bool debug) async {
    var logger = Logger();

    var filePath = 'assets/mock_data/project_list_1.json';

    if (debug) {
      try {
        // Use rootBundle for assets
        final String jsonString = await rootBundle.loadString(filePath);

        final jsonData = json.decode(jsonString) as Map<String, dynamic>;
        final dataList = jsonData['data'] as List;

        List<List<dynamic>> projects = dataList.map<List<dynamic>>((item) {
          return [item['id'] as String, item['project_name'] as String];
        }).toList();

        for (var project in projects) {
          logger.d('ID: ${project[0]}, Name: ${project[1]}');
        }

        return projects;
      } catch (e) {
        logger.d('Error loading JSON: $e');
        return [];
      }
    } else {
      return [];
    }
  }
}

