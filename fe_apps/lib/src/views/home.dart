import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fe_apps/src/viewModels/project_viewmodel.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late final ProjectViewmodel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ProjectViewmodel();
    _viewModel.getProjectList(); // Load data when widget initializes
  }

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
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
                  padding: const EdgeInsets.all(40),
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
      floatingActionButton: SpeedDial(
        animatedIcon: AnimatedIcons.menu_close,
        animatedIconTheme: IconThemeData(size: 22.0),
        children: [
          SpeedDialChild(
            child: Icon(Icons.add),
            backgroundColor: Colors.blue,
            label: 'New Project',
            onTap: () => () {},
          ),
          SpeedDialChild(
            child: Icon(Icons.refresh),
            backgroundColor: Colors.green,
            label: 'Refresh',
            onTap: () => _viewModel.refreshProjects(),
          ),
        ],
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   backgroundColor: Theme.of(context).colorScheme.tertiaryContainer,
      //   label: Row(
      //     spacing: 7.5,
      //     children: [Icon(FontAwesomeIcons.plus), Text('Create New Project')],
      //   ),
      //   onPressed: () {
      //     // TODO: add CreateProject function
      //
      //     showDialog(
      //       context: context,
      //       builder: (BuildContext context) {
      //         return AlertDialog(
      //           title: const Text('New Project Created!'),
      //           actions: <Widget>[
      //             TextButton(
      //               onPressed: () {
      //                 Navigator.of(context).pop();
      //               },
      //               child: const Text('OK'),
      //             ),
      //           ],
      //         );
      //       },
      //     );
      //   },
      // ),
    );
  }
}

// Update ProjectList to accept ViewModel from parent
class ProjectList extends StatefulWidget {
  final ProjectViewmodel viewModel;

  const ProjectList({super.key, required this.viewModel});

  @override
  State<ProjectList> createState() => _ProjectListState();
}

class _ProjectListState extends State<ProjectList> {
  @override
  void initState() {
    super.initState();
    // Use the ViewModel passed from parent, don't create a new one
    widget.viewModel.getProjectList();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel, // Use the ViewModel from parent
      builder: (context, child) {
        // Handle loading state
        if (widget.viewModel.isLoading) {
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
            spacing: 20,
            children: [
              for (var project in projectList)
                ProjectCard(
                  projectTitle: project[1], // Project Title
                ),
            ],
          ),
        );
      },
    );
  }
}

// TODO: Move this project somewhere else,
// and switch to stateful once it connect to backend
class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.projectTitle});

  final String projectTitle;

  final double cardWidth = 275;
  final double cardHeight = 100;

  @override
  Widget build(BuildContext context) {
    return Container(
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

      // child: Text(i.toString()),
      child: Column(
        spacing: 20,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(5),
                child: Text(
                  style: Theme.of(context).textTheme.labelLarge,
                  projectTitle,
                ),
              ),
              // Text(
              //   style: Theme.of(context).textTheme.labelSmall,
              //   'Last edited: DD/MM/YYYY',
              // ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 30,
              children: [
                OutlinedButton(
                  style: ButtonStyle(),
                  onPressed: () {},
                  child: Text('Rename'),
                ),
                OutlinedButton(
                  style: ButtonStyle(),
                  onPressed: () {},
                  child: Text('Delete'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

