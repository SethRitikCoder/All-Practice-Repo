import 'package:flutter/material.dart';
import 'package:practice/bmiapp.dart';
import 'package:practice/pageroute.dart';

class MyPage extends StatefulWidget {
  const MyPage({super.key});

  @override
  State<MyPage> createState() {
    return _MyPageState();
  }
}

class _MyPageState extends State<MyPage> {
  RangeValues values = RangeValues(0, 100);

  @override
  Widget build(BuildContext context) {
    RangeLabels labels = RangeLabels(
      values.start.toString(),
      values.end.toString(),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "Range Slider",
          style: TextStyle(
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            // decorationColor: const Color.fromARGB(255, 214, 197, 197),
            // background: Paint(),
          ),
        ),
      ),

      body: Container(
        color: Colors.cyan,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RangeSlider(
              values: values,
              labels: labels,
              min: 0,
              max: 100,
              divisions: 10,

              onChanged: (newValue) {
                values = newValue;
                print("${newValue.start} ,${newValue.end}");
                setState(() {});
              },
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyBmiApp()),
                );
              },
              child: Text(
                "GO TO BMI APP",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
