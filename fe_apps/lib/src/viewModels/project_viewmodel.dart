import 'package:fe_apps/src/features/project/repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ProjectViewmodel extends ChangeNotifier {
  final apiUrl = dotenv.env['API_URL'];

  List<dynamic>? _projectList; // Store the actual list data
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<dynamic>? get projectList => _projectList; // Getter for the list

  Future<void> getProjectList() async {
    // Change to async and return Future<void>
    _isLoading = true;
    _error = null;
    notifyListeners();

    var debugStatus = true;

    try {
      _projectList = await ProjectRepository().getProjectList(debugStatus);
    } catch (error) {
      _isLoading = false;
      _error = error.toString();
      _projectList = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void refreshProjects() {
    getProjectList();
  }
}
