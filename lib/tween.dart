import 'package:flutter/material.dart';
import 'package:practice/rippleanimation.dart';

class MyTween extends StatefulWidget {
  const MyTween({super.key});

  @override
  State<MyTween> createState() => _MyTweenState();
}

class _MyTweenState extends State<MyTween> with SingleTickerProviderStateMixin {
  late Animation animation;
  late Animation colorAnimation;
  late AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 8),
    );
    animation = Tween(begin: 0.0, end: 300.0).animate(animationController);
    colorAnimation = ColorTween(
      begin: Colors.brown,
      end: Colors.cyanAccent,
    ).animate(animationController);
    animationController.addListener(() {
      //  print(animation.value);
      setState(() {});
    });

    animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("Tween Animation"),
        titleTextStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: animation.value,
              width: animation.value,
              color: colorAnimation.value,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyRippleAnime()),
                );
              },
              child: Text("Ripple Effect"),
            ),
          ],
        ),
      ),
    );
  }
}
