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

    return Scaffold(
      body: Row(
        children: [
          Container(
            height: double.infinity,
            width: 200,
            padding: EdgeInsets.all(10),
            color: Colors.deepPurple,
            child: Column(
              children: [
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
                Text('page'),
                Text('analysis'),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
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

                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(10),
                  color: Colors.red,
                  child: Center(child: Text('graphs')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
