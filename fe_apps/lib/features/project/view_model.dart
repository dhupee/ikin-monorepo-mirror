import 'package:fe_apps/features/project/repository.dart';
import 'package:flutter/material.dart';

class ProjectViewmodel extends ChangeNotifier {
  // global
  String? _error;

  // project list
  List<dynamic>? _projectList;
  bool _projectListIsLoading = false;

  // create new project
  bool _projectCreateSuccess = false;

  // get variable
  String? get error => _error;

  bool get projectListIsLoading => _projectListIsLoading;
  List<dynamic>? get projectList => _projectList;

  bool get projectCreateSuccess => _projectCreateSuccess;

  Future<void> getProjectList() async {
    _projectListIsLoading = true;
    _error = null;
    // notifyListeners();

    var debugStatus = false;

    try {
      _projectList = await ProjectRepository().getProjectList(debugStatus);
    } catch (error) {
      _error = error.toString();
      _projectList = null;
    } finally {
      _projectListIsLoading = false;
      // Use post-frame callback to avoid build conflicts
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
  }

  void refreshProjects() {
    getProjectList();
  }

  Future<void> createNewProject(String projectName, String circuit) async {
    _projectCreateSuccess = false;
    _error = null;

    try {
      _projectCreateSuccess = await ProjectRepository().createNewProject(
        projectName,
        circuit,
      );
    } catch (error) {
      _error = error.toString();
    } finally {
      _projectCreateSuccess = true;
      notifyListeners();

      refreshProjects();
    }
  }
}
