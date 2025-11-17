import 'package:flutter/material.dart';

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
            padding: EdgeInsets.all(10),
            color: Colors.deepPurple,
            child: Center(child: Text('dash')),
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
                        onPressed: () {},
                        child: Text('Filter'),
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
                        onPressed: () {},
                        child: Text('Save'),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: EdgeInsets.all(10),
                  color: Colors.red,
                  child: Text('graphs'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
