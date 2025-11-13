import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Math extends StatelessWidget {
  const Math({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // TODO: Extract this widget, can be reused
          Container(
            color: Theme.of(context).colorScheme.surfaceBright,
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    spacing: 8,
                    children: [
                      OutlinedButton(
                        // TODO: go to home
                        onPressed: () {},
                        child: Icon(FontAwesomeIcons.arrowLeft),
                      ),
                      Text(
                        'MATH',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          shape: CircleBorder(),
                          padding: EdgeInsets.all(8),
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.blue,
                        ),
                        child: Icon(FontAwesomeIcons.info),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  alignment: Alignment.centerRight,
                  child: Row(
                    spacing: 10,
                    children: [
                      OutlinedButton(
                        onPressed: () {},
                        child: Icon(FontAwesomeIcons.plus, size: 14),
                      ),
                      OutlinedButton(
                        // TODO: Apply the graph that we need to be served
                        onPressed: () {},
                        child: Text(
                          'APPLY',
                          style: TextStyle(
                            fontStyle: Theme.of(
                              context,
                            ).textTheme.labelLarge!.fontStyle,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // TODO: Extract, convert to stateful widget
          Container(
            color: Colors.red,
            width: double.infinity,
            padding: EdgeInsets.all(5),
            child: Column(children: [MathPair(), MathPair(), MathPair()]),
          ),
        ],
      ),
    );
  }
}

class MathPair extends StatelessWidget {
  const MathPair({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      color: Colors.green,
      child: Text('hello world'),
    );
  }
}
