import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fe_apps/src/viewModels/project_viewmodel.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.deepPurple),
      body: Column(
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
              child: ProjectList(),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Theme.of(context).colorScheme.tertiaryContainer,
        label: Row(
          spacing: 7.5,
          children: [Icon(FontAwesomeIcons.plus), Text('Create New Project')],
        ),
        onPressed: () {
          // TODO: add CreateProject function

          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('New Project Created!'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('OK'),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class ProjectList extends StatefulWidget {
  const ProjectList({super.key});

  @override
  State<ProjectList> createState() => _ProjectListState();
}

class _ProjectListState extends State<ProjectList> {
  late final ProjectViewmodel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ProjectViewmodel();
    _viewModel.getProjectList(); // Load data when widget initializes
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        // Handle loading state
        if (_viewModel.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        // Handle error state
        if (_viewModel.error != null) {
          return Center(child: Text('Error: ${_viewModel.error}'));
        }

        // Handle empty or null list
        final projectList = _viewModel.projectList;
        if (projectList == null || projectList.isEmpty) {
          return Center(child: Text('No projects found'));
        }

        return SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (var project in projectList)
                ProjectCard(i: project[0], cardWidth: 275, cardHeight: 100),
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
  const ProjectCard({
    super.key,
    required this.i,
    this.cardWidth,
    this.cardHeight,
  });

  final int i;
  final double? cardWidth;
  final double? cardHeight;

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
              Text(style: Theme.of(context).textTheme.labelLarge, 'Project $i'),
              Text(
                style: Theme.of(context).textTheme.labelSmall,
                'Last edited: DD/MM/YYYY',
              ),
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
