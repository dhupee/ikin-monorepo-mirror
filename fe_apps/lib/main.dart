// Pages
import 'package:fe_apps/pages/home.dart';
import 'package:fe_apps/pages/dashboard.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ikin App',
      debugShowCheckedModeBanner: true,
      // theme: ThemeData(
      //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      // ),
      home: const Home(),

      // NOTE: don't delete this, useful to testing different pages
      // home: const Dashboard(),
    );
  }
}
