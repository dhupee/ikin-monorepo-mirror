import 'package:fe_apps/features/dashboard/view.dart';
import 'package:fe_apps/features/project/view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Theming
import 'theme.dart';
import 'util.dart';

// import 'package:fe_apps/features/math/view.dart';

Future<void> main() async {
  await dotenv.load(fileName: '.env');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final brightness = View.of(context).platformDispatcher.platformBrightness;

    // Retrieves the default theme for the platform
    //TextTheme textTheme = Theme.of(context).textTheme;

    // Use with Google Fonts package to use downloadable fonts
    TextTheme textTheme = createTextTheme(context, 'ABeeZee', 'Georama');
    MaterialTheme theme = MaterialTheme(textTheme);
    return MaterialApp(
      title: 'Ikin App',
      theme: brightness == Brightness.light ? theme.light() : theme.dark(),
      debugShowCheckedModeBanner: true,
      // home: const Project(),

      // NOTE: don't delete this, useful to testing different pages
      home: const Dashboard(),
    );
  }
}
