import 'package:fe_apps/features/project/repository.dart';
import 'package:fe_apps/features/project/model.dart';
import 'package:flutter/material.dart';

class ProjectViewmodel extends ChangeNotifier {
  // global
  String? _error;

  // project list
  List<ProjectModel>? _projectList;
  bool _projectListIsLoading = false;

  // create new project
  bool _projectCreateSuccess = false;

  // delete project
  bool _projectDeleteSuccess = false;

  // rename project
  bool _projectRenameSuccess = false;

  // get variable
  String? get error => _error;

  bool get projectListIsLoading => _projectListIsLoading;
  List<ProjectModel>? get projectList => _projectList;

  bool get projectCreateSuccess => _projectCreateSuccess;

  bool get projectDeleteSuccess => _projectDeleteSuccess;

  bool get projectRenameSuccess => _projectRenameSuccess;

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

  Future<void> deleteProject(String projectId) async {
    _projectDeleteSuccess = false;
    _error = null;

    try {
      _projectDeleteSuccess = await ProjectRepository().deleteProject(
        projectId,
      );
    } catch (error) {
      _error = error.toString();
    } finally {
      _projectDeleteSuccess = true;
      notifyListeners();

      refreshProjects();
    }
  }

  Future<void> renameProject(
    String projectId,
    String newProjectTitle,
    String newCircuitName,
  ) async {
    _projectRenameSuccess = false;
    _error = null;

    try {
      _projectRenameSuccess = await ProjectRepository().renameProject(
        projectId,
        newProjectTitle,
        newCircuitName,
      );
    } catch (error) {
      _error = error.toString();
    } finally {
      _projectRenameSuccess = true;
      notifyListeners();

      refreshProjects();
    }
  }
}
