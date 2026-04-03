import 'dart:async';

import 'package:flutter/material.dart';
import 'package:practice/heroanimation.dart';

class MyCrossFade extends StatefulWidget {
  const MyCrossFade({super.key});

  @override
  State<MyCrossFade> createState() => _MyCrossFadeState();
}

class _MyCrossFadeState extends State<MyCrossFade> {
  bool isFirst = true;

  void callback() {
    if (isFirst) {
      setState(() {
        isFirst = false;
      });
    } else {
      setState(() {
        isFirst = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "Animated CrossFade",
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
            AnimatedCrossFade(
              firstChild: Container(
                width: 300,
                height: 350,
                color: Colors.limeAccent,
              ),
              secondChild: Image(
                image: AssetImage("assets/insta.png"),
                height: 250,
                width: 150,
              ),
              //crossFadeState: CrossFadeState.showSecond,
              crossFadeState: isFirst
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              duration: Duration(seconds: 4),
              //sizeCurve: Curves.decelerate,
              firstCurve: Curves.bounceInOut,
              secondCurve: Curves.decelerate,
            ),
            ElevatedButton(
              onPressed: () {
                callback();
              },
              child: Text("Animate Cross Fade"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyHeroAnimation()),
                );
              },
              child: Text("Hero Animation"),
            ),
          ],
        ),
      ),
    );
  }
}
