import 'package:flutter/material.dart';
import 'package:test_task_med_rocket_1/resources/test_task_images.dart';
import 'package:test_task_med_rocket_1/pages/main_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: MainPage()
    );
  }
}






