import 'package:flutter/material.dart';

import 'Screen/games.dart';
import 'Screen/home.dart';
import 'VideoScreen/videoLevel1.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
      routes: {
        '/': (routes) => HomeScreen(),
        '/games': (context) => GamesScreen(),
        '/level1': (context) => VideoLevelScreen(),
      },
    );
  }
}
