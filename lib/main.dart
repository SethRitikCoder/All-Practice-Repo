import 'package:flutter/material.dart';
import 'package:practice/calculator.dart';
import 'package:practice/constrainedbox.dart';
import 'package:practice/pagefirst.dart';
import 'package:practice/pagesecond.dart';
import 'package:practice/rounded_bin.dart';
import 'package:practice/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      debugShowCheckedModeBanner: false,
      //initialRoute: "pagefirst",
      routes: {
        "pagefirst": (context) => PageFirst(),
        "pagesecond": (context) => Pagesecond(),
        "rounded_bin": (context) => MyCount(),
        "calculator": (context) => MyCalcu(),
        "constrainedbox": (context) => Constrained(),
      },
      home: SplashScreen(),
    );
  }
}
