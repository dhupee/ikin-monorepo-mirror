import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class GraphFilter extends StatelessWidget {
  const GraphFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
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
                        'Graph Filter',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  alignment: Alignment.centerRight,
                  child: OutlinedButton(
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
                ),
              ],
            ),
          ),
          Container(
            color: Theme.of(context).colorScheme.surface,
            padding: EdgeInsets.all(10),
            child: Column(children: [GraphBox()]),
          ),
        ],
      ),
    );
  }
}

class GraphBox extends StatefulWidget {
  const GraphBox({super.key});

  @override
  State<GraphBox> createState() => _GraphBoxState();
}

class _GraphBoxState extends State<GraphBox> {
  var dataName = 'Graph Filter';
  var isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceBright,
      ),
      padding: EdgeInsets.all(5),
      child: Row(
        children: [
          Checkbox(
            value: isChecked,
            onChanged: (value) {
              setState(() {
                isChecked = value!;
              });
            },
          ),
          Text(
            dataName,
            style: TextStyle(
              fontStyle: Theme.of(context).textTheme.bodySmall!.fontStyle,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
