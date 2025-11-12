import 'package:flutter/material.dart';

class GraphFilter extends StatelessWidget {
  const GraphFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.red,
            child: Center(child: Text('Info')),
          ),
          Container(
            color: Colors.green,
            child: Center(child: Text('Data List')),
          ),
        ],
      ),
    );
  }
}
