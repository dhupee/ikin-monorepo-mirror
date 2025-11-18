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

  var logger = Logger();

  // fetch list of projects
  Future<List> getProjectList(bool debug) async {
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

  // create new project
  Future<bool> createNewProject(String projectName, String circuit) async {
    try {
      String endpoint = 'api/v1/need/save_project';

      final headers = {'content-type': 'application/json'};

      final data =
          // ignore: lines_longer_than_80_chars
          '{\n  "project_name": "${projectName}",\n  "circuit": "${circuit}",\n  "note": " "\n}';

      // http post
      http.Response res;
      if (useCors == 'TRUE') {
        res = await http.post(
          Uri.parse(corsProxyUrl + apiUrl + endpoint),
          headers: headers,
          body: data,
        );
      } else if (useCors == 'FALSE') {
        res = await http.post(
          Uri.parse(apiUrl + endpoint),
          headers: headers,
          body: data,
        );
      } else {
        throw Exception('USE_CORS is not set in .env file');
      }

      // gets error if not 200
      final status = res.statusCode;
      final String responseBody;
      if (status != 200) {
        logger.e('http.get error: statusCode= $status');
        throw Exception('http.get error: statusCode= $status');
      } else {
        logger.d('Loading data from API');
        responseBody = res.body;
      }

      // parse response body
      final success = json.decode(responseBody)['success'];
      if (success == false) {
        String message = json.decode(responseBody)['message'];
        logger.e('Project creation failed');
        throw Exception(message);
      } else {
        logger.d('Project created successfully');
        return true;
      }
    } catch (e) {
      logger.e('Error creating new project: $e');
      return false;
    }
  }

  // delete a project
  Future<bool> deleteProject(String projectId) async {
    try {
      String endpoint = 'api/v1/need/delete_project/${projectId}';

      // http delete
      http.Response res;
      if (useCors == 'TRUE') {
        res = await http.delete(Uri.parse(corsProxyUrl + apiUrl + endpoint));
      } else if (useCors == 'FALSE') {
        res = await http.delete(Uri.parse(apiUrl + endpoint));
      } else {
        throw Exception('USE_CORS is not set in .env file');
      }

      // gets error if not 200
      final status = res.statusCode;
      final String responseBody;
      if (status != 200) {
        logger.e('http.get error: statusCode= $status');
        throw Exception('http.get error: statusCode= $status');
      } else {
        logger.d('Loading data from API');
        responseBody = res.body;
      }

      // parse response body
      final success = json.decode(responseBody)['success'];
      if (success == false) {
        String message = json.decode(responseBody)['message'];
        logger.e('Project failed to be deleted');
        throw Exception(message);
      } else {
        logger.d('Project deleted successfully');
        return true;
      }
    } catch (e) {
      logger.e('Error deleting project: $e');
      return false;
    }
  }

  // rename a project
  Future<bool> renameProject(
    String projectId,
    String newProjectTitle,
    String newCircuitName,
  ) async {
    try {
      final String endpoint = 'api/v1/need/update_project';

      final headers = {'content-type': 'application/json'};

      final data =
          // ignore: lines_longer_than_80_chars
          '{\n  "id": "$projectId",\n  "new_name": "$newProjectTitle",\n  "circuit": "$newCircuitName"\n}';

      // http put
      http.Response res;
      if (useCors == 'TRUE') {
        res = await http.put(
          Uri.parse(corsProxyUrl + apiUrl + endpoint),
          headers: headers,
          body: data,
        );
      } else if (useCors == 'FALSE') {
        res = await http.put(
          Uri.parse(apiUrl + endpoint),
          headers: headers,
          body: data,
        );
      } else {
        throw Exception('USE_CORS is not set in .env file');
      }

      // gets error if not 200
      final status = res.statusCode;
      final String responseBody;
      if (status != 200) {
        logger.e('http.get error: statusCode= $status');
        throw Exception('http.get error: statusCode= $status');
      } else {
        logger.d('Loading data from API');
        responseBody = res.body;
      }

      // parse response body
      final success = json.decode(responseBody)['success'];
      if (success == false) {
        String message = json.decode(responseBody)['message'];
        logger.e('Project failed to be renamed');
        throw Exception(message);
      } else {
        logger.d('Project renamed successfully');
        return true;
      }
    } catch (e) {
      logger.e('Error renaming project: $e');
      return false;
    }
  }

  // For loading from assets (file paths)
  Future<List<List<dynamic>>> _parseJsonFromAssets(
    String filePath,
    Logger logger,
  ) async {
    try {
      final String jsonString = await rootBundle.loadString(filePath);
      return _parseProjectListData(jsonString, logger);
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
      return _parseProjectListData(jsonString, logger);
    } catch (e) {
      logger.d('Error parsing API response: $e');
      return [];
    }
  }

  // Common JSON parsing logic
  List<List<dynamic>> _parseProjectListData(String jsonString, Logger logger) {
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
