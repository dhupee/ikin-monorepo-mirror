import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class DashboardRepository {
  var logger = Logger();

  Future<bool> uploadDatasetFromUrl(
    String projectId,
    String datasetUrl,
    String weatherDatasetUrl,
  ) async {
    final apiUrl = dotenv.get('API_URL');
    final useCors = dotenv.get('USE_CORS');
    final corsProxyUrl = dotenv.get('CORS_PROXY_URL');

    try {
      final endpoint = '/api/v1/need/upload-url';

      final headers = {'content-type': 'application/json'};

      final data =
          // ignore: lines_longer_than_80_chars
          '{\n  "id": "$projectId",\n  "url1": "$datasetUrl",\n  "url2": "$weatherDatasetUrl"\n}';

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
        logger.e('Dataset failed to be uploaded');
        throw Exception(message);
      } else {
        logger.d('Successfully upload dataset');
        return true;
      }
    } catch (e) {
      return false;
    }
  }
}
