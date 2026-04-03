import 'package:flutter/material.dart';
import 'package:practice/animatedopacity.dart';

class MyFooPage extends StatefulWidget {
  const MyFooPage({super.key});

  @override
  State<MyFooPage> createState() => _MyFooPageState();
}

class _MyFooPageState extends State<MyFooPage> {
  var _height = 350.0;
  var _width = 300.0;

  bool flag = true;
  

  Decoration mydecore = BoxDecoration(
    borderRadius: BorderRadius.circular(2),
    color: Colors.blueGrey,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "FOO ANIMATION",
          style: TextStyle(
            fontWeight: FontWeight.bold,

            color: Colors.white,
            fontFamily: "RobotoMono",
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyAnimatedOpacity()),
              );
            },
            icon: Text("AnimatedOpacity"),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
            
              duration: Duration(seconds: 4),
              curve: Curves.fastOutSlowIn,
              height: _height,
              width: _width,

              decoration: mydecore,
            ),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (flag) {
                    _height = 350.0;
                    _width = 300.0;
                    
                    mydecore = BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: Colors.blueGrey,
                    );
                    flag = false;
                  } else {
                    _height = 200;
                    _width = 350;
                    
                    mydecore = BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      color: Colors.orange,
                    );
                    flag = true;
                  }
                });
              },
              child: Text("Animate"),
            ),
          ],
        ),
      ),
    );
  }
}
