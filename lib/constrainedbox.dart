import 'package:flutter/material.dart';
import 'package:practice/listwheel.dart';

class Constrained extends StatelessWidget {
  const Constrained({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "ConstrainedBox",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      body: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: 400,
          maxWidth: 400,
          minWidth: 30,
          minHeight: 70,
        ),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ListWheel()),
            );
          },
          child: Text("Click Here"),
        ),
      ),
    );
  }
}
