import 'package:fe_apps/src/features/project/repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ProjectViewmodel extends ChangeNotifier {
  List<dynamic>? _projectList;
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<dynamic>? get projectList => _projectList;

  Future<void> getProjectList() async {
    _isLoading = true;
    _error = null;
    // notifyListeners();

    var debugStatus = false;

    try {
      _projectList = await ProjectRepository().getProjectList(debugStatus);
    } catch (error) {
      _error = error.toString();
      _projectList = null;
    } finally {
      _isLoading = false;
      // Use post-frame callback to avoid build conflicts
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
  }

  void refreshProjects() {
    getProjectList();
  }
}

