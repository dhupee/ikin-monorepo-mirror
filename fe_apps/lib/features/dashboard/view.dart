import 'package:fe_apps/features/graph_filter/view.dart';
import 'package:fe_apps/features/math/view.dart';
import 'package:fe_apps/features/project/view.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Dashboard extends StatefulWidget {
  final String projectId;
  final String projectTitle;

  const Dashboard({
    super.key,
    required this.projectId,
    required this.projectTitle,
  });

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    // final screenHeight = MediaQuery.of(context).size.height;

    List<int> mock_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];

    var projectId = widget.projectId;
    var projectTitle = widget.projectTitle;

    return Scaffold(
      body: Row(
        children: [
          // TODO: Extract bars into smaller pieces
          // side bar
          Container(
            height: double.infinity,
            width: 200,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            child: Column(
              children: [
                // nav button
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  alignment: Alignment.centerLeft,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(
                          Radius.circular(5),
                        ),
                      ),
                    ),
                    child: Icon(FontAwesomeIcons.house),
                    onPressed: () {
                      // back to home
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Project()),
                      );
                    },
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // scroll view starts here

                        // gap
                        SizedBox(height: 5),

                        // data upload and project name
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Column(
                            children: [
                              Text(
                                projectTitle,
                                style: TextStyle(
                                  fontStyle: Theme.of(
                                    context,
                                  ).textTheme.headlineSmall!.fontStyle,
                                  fontSize: 18,
                                ),
                              ),
                              SizedBox(height: 15),
                              ElevatedButton(
                                child: Text('Upload Dataset'),
                                onPressed: () {
                                  // TODO: Extract later

                                  final TextEditingController
                                  urlUploadController = TextEditingController();

                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        title: Text('Upload Dataset'),
                                        content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            TextField(
                                              controller: urlUploadController,
                                              decoration: const InputDecoration(
                                                hintText:
                                                    'Enter Telemetry Data URL',
                                                border: OutlineInputBorder(),
                                              ),
                                              autofocus: true,
                                            ),
                                            const SizedBox(height: 20),
                                            Text('File Upload Coming Soon...'),
                                          ],
                                        ),
                                        actions: [
                                          TextButton(
                                            child: Text('Cancel'),
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                          ),
                                          OutlinedButton(
                                            child: Text('Upload'),
                                            onPressed: () {
                                              // upload
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ),

                        // gap
                        SizedBox(height: 20),

                        // pages
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Column(
                            children: [
                              // title
                              Container(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Pages',
                                  style: TextStyle(
                                    fontStyle: Theme.of(
                                      context,
                                    ).textTheme.titleSmall!.fontStyle,
                                    fontSize: 18,
                                  ),
                                ),
                              ),

                              // gap
                              SizedBox(height: 10),

                              // "coming soon"
                              Container(
                                padding: EdgeInsets.all(5),
                                height: 200,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    textAlign: TextAlign.center,
                                    'Multi Page \n Coming Soon...',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // gap
                        SizedBox(height: 20),

                        // Analysis
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Column(
                            children: [
                              // title
                              Container(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Analysis',
                                  style: TextStyle(
                                    fontStyle: Theme.of(
                                      context,
                                    ).textTheme.titleSmall!.fontStyle,
                                    fontSize: 18,
                                  ),
                                ),
                              ),

                              // gap
                              SizedBox(height: 10),

                              // content
                              Container(
                                padding: EdgeInsets.all(5),
                                height: 200,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.all(
                                                Radius.circular(5),
                                              ),
                                        ),
                                      ),
                                      child: Text(
                                        'Math',
                                        style: TextStyle(
                                          fontStyle: Theme.of(
                                            context,
                                          ).textTheme.titleSmall!.fontStyle,
                                          fontSize: 20,
                                        ),
                                      ),
                                      onPressed: () {
                                        // go to math page
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => Math(
                                              projectId: projectId,
                                              projectTitle: projectTitle,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    Divider(indent: 10, endIndent: 10),
                                    Text(
                                      textAlign: TextAlign.center,
                                      // ignore: lines_longer_than_80_chars
                                      'More analysis method \n coming soon...',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // scroll view ends here
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // main bar
          Expanded(
            child: Column(
              children: [
                // filter button
                Container(
                  width: double.infinity,
                  height: 55,
                  padding: EdgeInsets.all(10),
                  // margin: EdgeInsets.only(left: 5, right: 5),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondaryContainer,
                  ),
                  child: Row(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(5),
                            ),
                          ),
                        ),
                        child: Icon(FontAwesomeIcons.arrowRotateRight),
                        onPressed: () {
                          // refresh graph list
                        },
                      ),

                      Spacer(),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(5),
                            ),
                          ),
                        ),
                        child: Icon(FontAwesomeIcons.filter),
                        onPressed: () {
                          // go to graph filter
                          // back to dashboard
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => GraphFilter(
                                projectId: widget.projectId,
                                projectTitle: widget.projectTitle,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                // gap
                SizedBox(height: 10),

                // graphs
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      spacing: 5,
                      children: [
                        for (int graphName in mock_list)
                          // TODO: Extract later
                          Container(
                            // TODO: adjust the height
                            height: 80,
                            margin: EdgeInsets.symmetric(horizontal: 5),
                            // padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(5),
                              ),
                              color: Theme.of(
                                context,
                              ).colorScheme.secondaryContainer,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(5),
                                  margin: EdgeInsets.all(5),
                                  child: Text(
                                    'graphs $graphName',
                                    style: TextStyle(
                                      fontStyle: Theme.of(
                                        context,
                                      ).textTheme.titleSmall!.fontStyle,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                                VerticalDivider(
                                  color: Colors.white,
                                  indent: 10,
                                  endIndent: 10,
                                ),
                                // TODO: add horizontal scroll view if it exist
                                Text('graphs'),
                              ],
                            ),
                          ),
                      ],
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
