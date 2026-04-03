import 'package:flutter/material.dart';
import 'package:practice/animatedcrossfade.dart';

class MyAnimatedOpacity extends StatefulWidget {
  const MyAnimatedOpacity({super.key});

  @override
  State<MyAnimatedOpacity> createState() => _MyAnimatedOpacityState();
}

class _MyAnimatedOpacityState extends State<MyAnimatedOpacity> {
  var _height = 300.0;
  var _width = 350.0;
  var _opacity = 1.0;
  bool flag = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "Animated Opacity",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyCrossFade()),
                );
              },
              child: Text("Go To Animated CrossFade"),
            ),
            AnimatedOpacity(
              opacity: _opacity,
              duration: Duration(seconds: 4),
              curve: Easing.legacyAccelerate,
              child: Container(width: 300, height: 300, color: Colors.yellow),
            ),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                if (flag) {
                  _width = 200.0;
                  _height = 200.0;
                  setState(() {
                    _opacity = 0;
                    flag = false;
                  });
                } else {
                  _width = 200.0;
                  _height = 200.0;
                  setState(() {
                    _opacity = 1;
                    flag = true;
                  });
                }
              },
              child: Text("Animate"),
            ),
          ],
        ),
      ),
    );
  }
}
