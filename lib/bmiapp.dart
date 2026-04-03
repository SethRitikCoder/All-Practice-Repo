import 'package:flutter/material.dart';
import 'package:practice/fooAnimation.dart';

class MyBmiApp extends StatefulWidget {
  const MyBmiApp({super.key});

  @override
  State<MyBmiApp> createState() => _MyBmiAppState();
}

class _MyBmiAppState extends State<MyBmiApp> {
  var weightController = TextEditingController();
  var inchController = TextEditingController();
  var ftController = TextEditingController();
  var result = "";
  var bgcolor = Colors.white24;
  var msg = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "BMI APP",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Container(
        color: bgcolor,
        alignment: Alignment.center,
        child: Container(
          width: 350,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("BMI APP"),
              SizedBox(height: 35),
              TextField(
                keyboardType: TextInputType.number,
                controller: weightController,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Colors.green),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Colors.pinkAccent),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  labelText: "Enter Your Weight...",
                  //  floatingLabelBehavior: FloatingLabelBehavior.always,
                  prefixIcon: Icon(Icons.line_weight),
                ),
              ),
              SizedBox(height: 25),
              TextField(
                keyboardType: TextInputType.number,
                controller: ftController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Colors.pinkAccent),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  labelText: "Enter Your Height(in ft.)",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  prefixIcon: Icon(Icons.line_weight),
                ),
              ),
              SizedBox(height: 25),
              TextField(
                keyboardType: TextInputType.number,
                controller: inchController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Colors.pinkAccent),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  labelText: "Enter Your Height(in inch.)",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  prefixIcon: Icon(Icons.line_weight),
                ),
              ),
              SizedBox(height: 35),
              ElevatedButton(
                onPressed: () {
                  var wt = (weightController.text.toString());
                  var ft = (ftController.text.toString());
                  var inch = (inchController.text.toString());
                  if (wt != "" && ft != "" && inch != "") {
                    var wtt = int.parse(wt);
                    var ftt = int.parse(ft);
                    var incht = int.parse(inch);
                    var totalinch = (ftt * 12 + incht);
                    var tCm = (totalinch * 2.54);
                    var tM = (tCm / 100);
                    var bmi = wtt / (tM * tM);
                    if (bmi > 25) {
                      msg = "You are OverWeighted!!";
                      bgcolor = Colors.greenAccent.shade400;
                    } else if (bmi < 18) {
                      msg = "Your'e Under Weight!!";
                      bgcolor = Colors.tealAccent.shade700;
                    } else {
                      msg = "You're Healthy!!";
                      bgcolor = Colors.purpleAccent.shade400;
                    }

                    result =
                        "This Is Your $tM Bmi Value= ${bmi.toStringAsFixed(4)}";
                    setState(() {});
                  } else {
                    result = "Please Fill All The Required Blanks";
                    setState(() {});
                  }
                  ;
                },
                child: Text("Calculate"),
              ),
              SizedBox(height: 35),

              Text("                $msg   \n $result"),
              SizedBox(height: 35),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyFooPage()),
                  );
                },
                child: Text("Go to FooAnimation"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
