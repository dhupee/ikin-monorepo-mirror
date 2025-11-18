import 'package:fe_apps/features/dashboard/view.dart';
import 'package:fe_apps/features/project/view_model.dart';
import 'package:fe_apps/features/project/model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Project extends StatefulWidget {
  const Project({super.key});

  @override
  State<Project> createState() => _ProjectState();
}

class _ProjectState extends State<Project> {
  late final ProjectViewmodel _viewModel;

  @override
  void initState() {
    super.initState();

    // stated only once on the top-most stateful widget
    _viewModel = ProjectViewmodel();

    // run this function at the beginning of widget lifetime
    _viewModel.getProjectList();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.deepPurple),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, child) {
          return Column(
            children: [
              Container(
                padding: EdgeInsets.all(screenHeight * 0.1 / 2),
                width: double.infinity,
                color: Theme.of(context).colorScheme.surface,
                child: Center(child: Text('Logo')),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(30),
                  color: Theme.of(context).colorScheme.surfaceBright,
                  alignment: Alignment.center,
                  // Pass the ViewModel to ProjectList
                  child: ProjectList(viewModel: _viewModel),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: ProjectViewSpeedDial(viewModel: _viewModel),
    );
  }
}

// Speed Dial
class ProjectViewSpeedDial extends StatelessWidget {
  const ProjectViewSpeedDial({super.key, required ProjectViewmodel viewModel})
    : _viewModel = viewModel;

  final ProjectViewmodel _viewModel;

  @override
  Widget build(BuildContext context) {
    return SpeedDial(
      animatedIcon: AnimatedIcons.menu_close,
      animatedIconTheme: IconThemeData(size: 22.0),
      children: [
        SpeedDialChild(
          child: Icon(FontAwesomeIcons.plus),
          backgroundColor: Colors.blue,
          label: 'New Project',
          onTap: () {
            final TextEditingController projectNameController =
                TextEditingController();
            final TextEditingController circuitController =
                TextEditingController();

            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: const Text('Create New Project'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: projectNameController,
                        decoration: const InputDecoration(
                          hintText: 'Enter project name',
                          border: OutlineInputBorder(),
                        ),
                        autofocus: true,
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: circuitController,
                        decoration: const InputDecoration(
                          hintText: 'Enter circuit', // Fixed hint text
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        final String projectName = projectNameController.text
                            .trim();
                        final String circuit = circuitController.text.trim();

                        if (projectName.isEmpty || circuit.isEmpty) {
                          // Optional: Show error message
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Please enter a project name and the circuit',
                              ),
                            ),
                          );
                          return;
                        }

                        // close dialog
                        Navigator.of(context).pop();

                        // Call ViewModel function here
                        _viewModel.createNewProject(projectName, circuit);

                        // Optional: Show success message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Project "$projectName" created!'),
                          ),
                        );
                      },
                      child: const Text('Create'),
                    ),
                  ],
                );
              },
            );
          },
        ),
        SpeedDialChild(
          child: Icon(FontAwesomeIcons.arrowRotateRight),
          backgroundColor: Colors.green,
          label: 'Refresh',
          onTap: () => _viewModel.refreshProjects(),
        ),
      ],
    );
  }
}

// Update ProjectList to accept ViewModel from parent
class ProjectList extends StatefulWidget {
  // use parent viewmodel, dont init new one
  final ProjectViewmodel viewModel;

  const ProjectList({super.key, required this.viewModel});

  @override
  State<ProjectList> createState() => _ProjectListState();
}

class _ProjectListState extends State<ProjectList> {
  @override
  void initState() {
    super.initState();

    // run the function
    // but must use the ViewModel passed from parent
    widget.viewModel.getProjectList();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel, // Use the ViewModel from parent
      builder: (context, child) {
        // Handle loading state
        if (widget.viewModel.projectListIsLoading) {
          return Center(child: CircularProgressIndicator());
        }

        // Handle error state
        if (widget.viewModel.error != null) {
          return Center(child: Text('Error: ${widget.viewModel.error}'));
        }

        // Handle empty or null list
        final projectList = widget.viewModel.projectList;
        if (projectList == null || projectList.isEmpty) {
          return Center(child: Text('No projects found'));
        }

        return SingleChildScrollView(
          child: Column(
            spacing: 15,
            children: [
              for (var project in projectList)
                ProjectCard(
                  projectId: project.id,
                  projectTitle: project.name,
                  projectCircuit: project.circuit, // Project Circuit
                  viewModel: widget.viewModel, // Pass viewModel to ProjectCard
                ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.projectId,
    required this.projectTitle,
    required this.projectCircuit,
    required this.viewModel,
  });

  // required variable
  final String projectId;
  final String projectTitle;
  final String projectCircuit;
  final ProjectViewmodel viewModel;

  // size
  final double cardWidth = 275;
  final double cardHeight = 125;

  // confirmation to delete
  void _showDeleteConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Project'),
          content: Text(
            // ignore: lines_longer_than_80_chars
            'Are you sure you want to delete "$projectTitle"? This action cannot be undone.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog (cancel)
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, // Red color for delete action
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog

                // delete the project
                viewModel.deleteProject(projectId);

                // Show success message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Project "$projectTitle" deleted!'),
                    backgroundColor: Colors.red,
                  ),
                );

                // Refresh the project list
                viewModel.refreshProjects();
              },
              child: const Text(
                'Delete Project',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // go to their respective dashboard
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                Dashboard(projectId: projectId, projectTitle: projectTitle),
          ),
        );
      },
      child: Container(
        alignment: Alignment.centerLeft,
        width: cardWidth,
        height: cardHeight,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          border: Border.all(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),

        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  child: Column(
                    children: [
                      Text(
                        style: Theme.of(context).textTheme.labelLarge,
                        projectTitle,
                      ),
                      Text(
                        style: Theme.of(context).textTheme.labelLarge,
                        'Circuit: $projectCircuit',
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton(
                    style: ButtonStyle(),
                    onPressed: () {
                      final TextEditingController newProjectNameController =
                          TextEditingController();
                      final TextEditingController newCircuitNameController =
                          TextEditingController();

                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text('Rename Project'),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextField(
                                  controller: newProjectNameController,
                                  decoration: const InputDecoration(
                                    hintText: 'Enter new project name',
                                    border: OutlineInputBorder(),
                                  ),
                                  autofocus: true,
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: newCircuitNameController,
                                  decoration: const InputDecoration(
                                    hintText:
                                        // ignore: lines_longer_than_80_chars
                                        'Enter new circuit name', // Fixed hint text
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ],
                            ),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text('Cancel'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  final String newProjectName =
                                      newProjectNameController.text.trim();
                                  final String newCircuitName =
                                      newCircuitNameController.text.trim();

                                  if (newProjectName.isEmpty ||
                                      newCircuitName.isEmpty) {
                                    // Optional: Show error message
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          // ignore: lines_longer_than_80_chars
                                          'Please enter a new project name and the circuit',
                                        ),
                                      ),
                                    );
                                    return;
                                  }

                                  // close dialog
                                  Navigator.of(context).pop();

                                  // Call ViewModel function here
                                  viewModel.renameProject(
                                    projectId,
                                    newProjectName,
                                    newCircuitName,
                                  );

                                  // Optional: Show success message
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Project "$newProjectName" renamed!',
                                      ),
                                    ),
                                  );
                                },
                                child: const Text('Rename'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text('Rename'),
                  ),
                  const SizedBox(width: 30),
                  OutlinedButton(
                    style: ButtonStyle(),
                    onPressed: () {
                      _showDeleteConfirmationDialog(context);
                    },
                    child: Text(
                      'Delete',
                      style: TextStyle(
                        color: Colors.red,
                      ), // Red text for delete
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
