import 'package:fe_apps/features/dashboard/view.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class GraphFilter extends StatefulWidget {
  final String projectId;
  final String projectTitle;

  const GraphFilter({
    super.key,
    required this.projectId,
    required this.projectTitle,
  });

  @override
  State<GraphFilter> createState() => _GraphFilterState();
}

class _GraphFilterState extends State<GraphFilter> {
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
                        onPressed: () {
                          // back to dashboard
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Dashboard(
                                projectId: widget.projectId,
                                projectTitle: widget.projectTitle,
                              ),
                            ),
                          );
                        },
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
            child: Column(
              spacing: 5,
              children: [
                GraphBox(dataName: 'Graph Filter 1', isChecked: false),
                GraphBox(dataName: 'Graph Filter 2', isChecked: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// TODO: put the widget in seperate file
class GraphBox extends StatefulWidget {
  const GraphBox({super.key, required this.dataName, required this.isChecked});

  final String dataName;
  final bool isChecked;

  @override
  State<GraphBox> createState() => _GraphBoxState();
}

class _GraphBoxState extends State<GraphBox> {
  // internal variables, some sort of placeholder value
  var _internalDataName = 'Data';
  var _internaIsChecked = false;

  // override by calling parent call params
  @override
  void initState() {
    super.initState();
    _internalDataName = widget.dataName;
    _internaIsChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceBright,
        borderRadius: BorderRadius.circular(5),
      ),
      padding: EdgeInsets.all(5),
      child: Row(
        children: [
          Checkbox(
            value: _internaIsChecked,
            onChanged: (value) {
              setState(() {
                _internaIsChecked = value!;
              });
            },
          ),
          Text(
            _internalDataName,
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
