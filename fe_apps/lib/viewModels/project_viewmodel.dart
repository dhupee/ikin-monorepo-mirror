import 'package:fe_apps/features/project/repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ProjectViewmodel extends ChangeNotifier {
  final apiUrl = dotenv.env['API_URL'];
  Future<List>? projectList;
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;

  List? getProjectList() {
    _isLoading = true;
    _error = null;
    notifyListeners();

    var debugStatus = true;

    projectList = ProjectRepository()
        .getProjectList(debugStatus)
        .then((list) {
          _isLoading = false;
          notifyListeners();
          return list;
        })
        .catchError((error) {
          _isLoading = false;
          _error = error.toString();
          notifyListeners();
          return [];
        });
    return null;
  }

  void refreshProjects() {
    getProjectList();
  }
}
