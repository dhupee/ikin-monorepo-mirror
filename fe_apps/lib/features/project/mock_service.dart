import 'dart:convert';
import 'dart:io';

Future<List<List<dynamic>>> loadProjectsFromFile(String filePath) async {
  try {
    final file = File(filePath);
    final jsonString = await file.readAsString();
    final jsonData = json.decode(jsonString) as Map<String, dynamic>;

    final dataList = jsonData['data'] as List;

    return dataList.map<List<dynamic>>((item) {
      return [item['id'] as String, item['project_name'] as String];
    }).toList();
  } catch (e) {
    return []; // Return empty list on error
  }
}
