import 'package:logger/logger.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
import 'dart:math';

class ProjectRepository {
  final Random _random = Random();

  Future<List> getProjectList(bool debug) async {
    var logger = Logger();

    if (debug) {
      try {
        // Randomly pick one of the JSON files
        final fileNumber = _random.nextInt(4) + 1; // 1, 2, 3, or 4
        final filePath = 'assets/mock_data/project_list_$fileNumber.json';

        logger.d('Loading mock data from: $filePath');

        // Use rootBundle for assets
        List<List<dynamic>> projects = await parseJson(filePath, logger);

        logger.d('Loaded ${projects.length} projects from $filePath');

        return projects;
      } catch (e) {
        logger.d('Error loading JSON: $e');
        return [];
      }
    } else {
      // Production - use your actual API or default JSON
      // return _loadProductionData();
      return [];
    }
  }

  Future<List<List<dynamic>>> parseJson(String jsonFile, Logger logger) async {
    final String jsonString = await rootBundle.loadString(jsonFile);

    final jsonData = json.decode(jsonString) as Map<String, dynamic>;
    final dataList = jsonData['data'] as List;

    List<List<dynamic>> projects = dataList.map<List<dynamic>>((item) {
      return [item['id'] as String, item['project_name'] as String];
    }).toList();

    for (var project in projects) {
      logger.d('ID: ${project[0]}, Name: ${project[1]}');
    }
    return projects;
  }
}
