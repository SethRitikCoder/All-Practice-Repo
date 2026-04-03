import 'package:flutter/material.dart';
import 'package:practice/hero.dart';

class MyHeroAnimation extends StatefulWidget {
  const MyHeroAnimation({super.key});

  @override
  State<MyHeroAnimation> createState() => _MyHeroAnimationState();
}

class _MyHeroAnimationState extends State<MyHeroAnimation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "Hero Animation",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Container(
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MyHeroPage()),
            );
          },
          child: Center(
            child: Hero(
              tag: "background",
              child: Image.asset("assets/images.jpg", height: 100, width: 100),
            ),
          ),
        ),
      ),
    );
  }
}
