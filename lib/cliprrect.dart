import 'package:flutter/material.dart';

class MyClipR extends StatelessWidget {
  const MyClipR({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "ClipRRect",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: ClipRRect(
          // borderRadius: BorderRadius.circular(40),
          // borderRadius: BorderRadius.all(Radius.circular(41)),
          // borderRadius: BorderRadius.all(Radius.elliptical(12, 25)),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(21),
            bottomRight: Radius.circular(78),
            topLeft: Radius.circular(70),
            topRight: Radius.circular(29),
          ),
          child: Image.asset(
            "assets/insta.png",
            height: 500,
            width: 500,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
