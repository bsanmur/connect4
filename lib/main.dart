import 'package:flutter/material.dart';
import 'package:connect4/home_page.dart';

void main() async => runApp(const MyApp());

class MyApp extends StatelessWidget {
  final String title = 'Connect 4';

  const MyApp({super.key});

  @override 
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: title,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: HomePage(title: title),
    );
  }
}
