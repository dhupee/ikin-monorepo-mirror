import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    List<int> text = [1, 2, 3, 4];

    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.deepPurple),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(screenHeight * 0.1 / 2),
            width: double.infinity,
            color: Colors.red,
            child: Center(child: Text('Logo')),
          ),
          Expanded(
            child: Container(
              // padding: const EdgeInsets.all(20),
              color: Colors.yellow,
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                spacing: 5,
                children: [
                  for (var i in text)
                    //TODO: Extract widget from here
                    Container(
                      alignment: Alignment.centerLeft,
                      width: 275,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        border: Border.all(color: Colors.white, width: 2),
                        borderRadius: BorderRadius.circular(10),
                      ),

                      // child: Text(i.toString()),
                      child: Column(
                        spacing: 20,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Project $i'),
                              Text('Last edited: DD/MM/YYYY'),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 30,
                              children: [
                                OutlinedButton(
                                  onPressed: null,
                                  child: Text('Rename'),
                                ),
                                OutlinedButton(
                                  onPressed: null,
                                  child: Text('Delete'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,
        focusColor: Colors.red,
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
