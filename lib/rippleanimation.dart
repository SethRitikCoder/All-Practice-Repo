import 'package:flutter/material.dart';
import 'package:practice/sharedpref.dart';

class MyRippleAnime extends StatefulWidget {
  const MyRippleAnime({super.key});

  @override
  State<MyRippleAnime> createState() => _MyRippleAnimeState();
}

class _MyRippleAnimeState extends State<MyRippleAnime>
    with SingleTickerProviderStateMixin {
  // late Animation _animation;
  late AnimationController _animationController;
  var listRadius = [100.0, 150.0, 200.0, 250.0, 300.0, 350.0, 400.0];
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 10),
    );
    // _animation = Tween(begin: 0.0, end: 1.0).animate(_animationController);
    _animationController.addListener(() {
      setState(() {});
    });
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("Ripple Animation"),
        titleTextStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            buildMyContainer(listRadius[0]),
            buildMyContainer(listRadius[1]),
            buildMyContainer(listRadius[2]),
            buildMyContainer(listRadius[3]),
            buildMyContainer(listRadius[4]),
            buildMyContainer(listRadius[5]),
            buildMyContainer(listRadius[6]),

            Icon(Icons.add_call, color: Colors.black, size: 35),
            Positioned(
              top: 350,
              child: FloatingActionButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MySharedPref()),
                  );
                },
                child: Text("Shered Pref"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMyContainer(radius) {
    return Container(
      height: radius * _animationController.value,
      width: radius * _animationController.value,

      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.blue.withValues(alpha: 1.0 - _animationController.value),
      ),
    );
  }
}
