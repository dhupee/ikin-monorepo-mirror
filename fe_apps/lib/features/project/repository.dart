import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class ProjectRepository {
  final Random _random = Random();

  final apiUrl = dotenv.get('API_URL');
  final useCors = dotenv.get('USE_CORS');
  final corsProxyUrl = dotenv.get('CORS_PROXY_URL');

  Future<List> getProjectList(bool debug) async {
    var logger = Logger();

    if (debug) {
      try {
        // Randomly pick one of the JSON files
        final fileNumber = _random.nextInt(4) + 1; // 1, 2, 3, or 4
        final filePath = 'assets/mock_data/project_list_$fileNumber.json';

        logger.d('Loading mock data from: $filePath');

        // Use rootBundle for assets
        List<List<dynamic>> projects = await _parseJsonFromAssets(
          filePath,
          logger,
        );
        logger.d('Loaded ${projects.length} projects from $filePath');
        return projects;
      } catch (e) {
        logger.d('Error loading JSON: $e');
        return [];
      }
    } else {
      // get project list from API when debug == false
      try {
        String endpoint = 'api/v1/telemetry/docs';

        // assign response variable
        http.Response res;

        if (useCors == 'TRUE') {
          res = await http.get(Uri.parse(corsProxyUrl + apiUrl + endpoint));
        } else if (useCors == 'FALSE') {
          res = await http.get(Uri.parse(apiUrl + endpoint));
        } else {
          throw Exception('USE_CORS is not set in .env file');
        }

        final status = res.statusCode;
        if (status != 200) {
          logger.e('http.get error: statusCode= $status');
          throw Exception('http.get error: statusCode= $status');
        } else {
          logger.d('Loading data from API');
          String responseBody = res.body;

          List<List<dynamic>> projects = await _parseJsonFromString(
            responseBody,
            logger,
          );
          logger.d('Loaded ${projects.length} projects from API');
          return projects;
        }
      } catch (e) {
        logger.d('API Error: $e');
        return [];
      }
    }
  }

  // For loading from assets (file paths)
  Future<List<List<dynamic>>> _parseJsonFromAssets(
    String filePath,
    Logger logger,
  ) async {
    try {
      final String jsonString = await rootBundle.loadString(filePath);
      return _parseJsonData(jsonString, logger);
    } catch (e) {
      logger.d('Error loading from assets: $e');
      return [];
    }
  }

  // For parsing API response (JSON string)
  Future<List<List<dynamic>>> _parseJsonFromString(
    String jsonString,
    Logger logger,
  ) async {
    try {
      return _parseJsonData(jsonString, logger);
    } catch (e) {
      logger.d('Error parsing API response: $e');
      return [];
    }
  }

  // Common JSON parsing logic
  List<List<dynamic>> _parseJsonData(String jsonString, Logger logger) {
    final jsonData = json.decode(jsonString) as Map<String, dynamic>;
    final dataList = jsonData['data'] as List;

    List<List<dynamic>> projects = dataList.map<List<dynamic>>((item) {
      return [
        item['id'] as String,
        item['project_name'] as String,
        item['circuit'] as String,
      ];
    }).toList();

    for (var project in projects) {
      logger.d('ID: ${project[0]}, Name: ${project[1]}');
    }

    return projects;
  }
}
