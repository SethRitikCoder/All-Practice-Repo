import 'package:flutter/material.dart';
import 'package:practice/maplist.dart';
import 'package:practice/tween.dart';

class MyGradient extends StatefulWidget {
  const MyGradient({super.key});

  @override
  State<MyGradient> createState() => _MyGradientState();
}

class _MyGradientState extends State<MyGradient> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text("Gradient"),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [Color(0xffd4fc79), Colors.deepOrangeAccent],
            // begin: FractionalOffset(0.1, 0.0),
            // end: FractionalOffset(0.0, 1.0),
            center: Alignment.topCenter,
            stops: [0.1, 1.0],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyMapList()),
                  );
                },
                child: Text("map list"),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyTween()),
                );
              },
              child: Text("Go to Tween"),
            ),
          ],
        ),
      ),
    );
  }
}
