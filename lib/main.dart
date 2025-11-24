import 'package:flutter/material.dart';
import 'package:monke_app/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monke App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          primary: Colors.deepPurple,
          secondary: Colors.amber,
          primaryContainer: Colors.deepPurple[100],
        ),
        useMaterial3: true,
      ),
      routes: appRoutes,
    );
  }
}
