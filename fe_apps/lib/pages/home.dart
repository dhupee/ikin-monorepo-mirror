import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    List<int> text = [1, 2, 3, 4, 5, 6, 7];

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
              child: SingleChildScrollView(
                // NOTE: This issue can be solved with little bit of math and
                // row of column stuff, but its hackathon, no one has that time
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  spacing: 20,
                  children: [
                    for (var i in text)
                      ProjectCard(i: i, cardWidth: 275, cardHeight: 100),
                  ],
                ),
              ),
              // child: GridView.builder(
              //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //     crossAxisCount: 2, // Columns
              //     crossAxisSpacing: 25,
              //     mainAxisSpacing: 25,
              //     childAspectRatio: 1.0,
              //   ),
              //   itemCount: text.length,
              //   itemBuilder: (context, index) {
              //     return ProjectCard(i: text.elementAt(index));
              //   },
              // ),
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
          // TODO: extract this widget
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Floating Action Button Pressed!'),
                content: const Text('You tapped the floating action button.'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Dismiss the dialog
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
