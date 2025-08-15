import 'package:flutter/material.dart';
import 'package:flutter101/case1.dart';
import 'package:flutter101/case2.dart';
import 'package:flutter101/case3.dart';
import 'package:flutter101/case4.dart';
import 'package:flutter101/case5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter101',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: Case5(),
    );
  }
}