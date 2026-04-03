import 'package:flutter/material.dart';
import 'package:practice/rounded_bin.dart';

class MyCount extends StatefulWidget {
  const MyCount({super.key});
  @override
  State<StatefulWidget> createState() {
    return MyCountState();
  }
}

class MyCountState extends State<MyCount> {
  var count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text("Click Count "),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, "calculator");
            },
            child: Text("Calculator"),
          ),
        ],
      ),

      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
          children: [
            Positioned(
              top: 160,
              left: 100,
              child: Container(
                child: Column(
                  children: [
                    Text(
                      "Count : $count",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          count++;
                          print(count);
                        });
                      },
                      child: Text("Increament Count"),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 620,
              left: 280,
              child: Container(
                child: CircleAvatar(
                  radius: 46,
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        count++;
                      });
                    },
                    icon: Icon(Icons.add),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
