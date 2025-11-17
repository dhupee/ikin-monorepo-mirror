import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    List<int> mock_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];

    return Scaffold(
      body: Row(
        children: [
          // side bar
          Container(
            height: double.infinity,
            width: 200,
            padding: EdgeInsets.all(10),
            color: Colors.deepPurple,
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
                    onPressed: () {},
                    child: Icon(FontAwesomeIcons.house),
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
                              Text('Project Name'),
                              SizedBox(height: 15),
                              ElevatedButton(
                                onPressed: () {},
                                child: Text('Upload Dataset'),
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
                                    'Multi Page Coming Soon',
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
                                  'analysis',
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
                                child: Center(
                                  child: Text(
                                    textAlign: TextAlign.center,
                                    'Analysis Box',
                                  ),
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
                  color: Colors.blue,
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
                        child: Icon(FontAwesomeIcons.filter),
                        onPressed: () {},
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
                        child: Icon(FontAwesomeIcons.floppyDisk),
                        onPressed: () {},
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
                        for (int mock in mock_list)
                          Container(
                            padding: EdgeInsets.all(10),
                            color: Colors.red,
                            child: Text('graphs $mock'),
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
