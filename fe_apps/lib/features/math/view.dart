import 'package:fe_apps/features/dashboard/view.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Math extends StatefulWidget {
  final String projectId;
  final String projectTitle;

  const Math({super.key, required this.projectId, required this.projectTitle});

  @override
  State<Math> createState() => _MathState();
}

class _MathState extends State<Math> {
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
                        'MATH',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              // show info about the page
                              return AlertDialog(
                                title: const Text('Math Section'),
                                content: const Text(
                                  'This is the content of the alert dialog.',
                                ),
                                actions: <Widget>[
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(
                                        context,
                                      ).pop(); // Closes the dialog
                                    },
                                    child: const Text('OK'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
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
                        // TODO: add math pair
                        onPressed: () {},
                        child: Icon(FontAwesomeIcons.plus, size: 14),
                      ),
                      OutlinedButton(
                        // TODO: Apply the math pair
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
            width: double.infinity,
            padding: EdgeInsets.all(5),
            child: Column(
              children: [
                MathPair(
                  mathPairName: 'Math name',
                  isUsed: true,
                  xValue: 'X',
                  yValue: 'Y',
                  equationString: 'x + y',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MathPair extends StatefulWidget {
  const MathPair({
    super.key,
    required this.mathPairName,
    required this.isUsed,
    required this.xValue,
    required this.yValue,
    required this.equationString,
  });

  final String mathPairName;
  final bool isUsed;
  final String xValue;
  final String yValue;
  final String equationString;

  @override
  State<MathPair> createState() => _MathPairState();
}

class _MathPairState extends State<MathPair> {
  String _mathPairName = 'Math name';
  bool _isUsed = false;
  String _xValue = 'x value';
  String _yValue = 'y value';
  String _equationString = 'x + y';

  @override
  void initState() {
    super.initState();
    _mathPairName = widget.mathPairName;
    _isUsed = widget.isUsed;
    _xValue = widget.xValue;
    _yValue = widget.yValue;
    _equationString = widget.equationString;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
            child: Row(
              children: [
                Checkbox(
                  value: _isUsed,
                  onChanged: (value) {
                    setState(() {
                      _isUsed = value!;
                    });
                  },
                ),
                Text(
                  _mathPairName,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Spacer(),
                ElevatedButton(
                  // TODO: open dialog to rename _mathPairName
                  onPressed: () {},
                  child: Icon(FontAwesomeIcons.pencil, size: 14),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          // TODO: this one needs actual data fetching
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primaryFixedDim,
                      width: 1.0,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Row(children: [Text('x = '), Text('mathpairlist')]),
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primaryFixedDim,
                      width: 1.0,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Row(children: [Text('y = '), Text('mathpairlist')]),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
            child: Row(
              spacing: 5,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    'F(x,y) = ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontStyle: Theme.of(
                        context,
                      ).textTheme.bodySmall!.fontStyle,
                      fontSize: 18,
                    ),
                  ),
                ),

                //NOTE: TextFormField has to wrapped in expanded
                Expanded(
                  child: TextField(
                    obscureText: false,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'enter the equation',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
