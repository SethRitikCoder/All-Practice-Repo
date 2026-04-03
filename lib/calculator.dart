import 'package:flutter/material.dart';
import 'package:practice/calculator.dart';
import 'package:practice/pageroute.dart';

class MyCalcu extends StatefulWidget {
  const MyCalcu({super.key});
  @override
  State<StatefulWidget> createState() {
    return MyCalcuState();
  }
}

class MyCalcuState extends State<MyCalcu> {
  var no1Controller = TextEditingController();
  var no2Controller = TextEditingController();
  var result = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "Calculator By Anuj Yadav",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [Icon(Icons.calculate_rounded, size: 40, color: Colors.white)],
      ),
      body: Container(
        color: const Color.fromARGB(255, 146, 169, 208),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextField(
                controller: no1Controller,
                keyboardType: TextInputType.numberWithOptions(),
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  hintText: "Give me first number...",
                  labelText: "First Number..",
                  labelStyle: TextStyle(
                    backgroundColor: Colors.white,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  counterText: "Please Give A Numerical Value...",
                  counterStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    // backgroundColor: Colors.white,
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      style: BorderStyle.solid,
                      color: Colors.black,
                      width: 12,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: no2Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  labelText: "Second Number..",
                  labelStyle: TextStyle(
                    backgroundColor: Colors.white,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  hintText: "Give me second number...",
                  counterText: "Please Give A Numerical Value..",
                  counterStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    //backgroundColor: Colors.white,
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        var num1 = int.parse(no1Controller.text.toString());
                        var num2 = int.parse(no2Controller.text.toString());
                        var sum = num1 + num2;
                        result = "The sum of $num1 and $num2 is = $sum";
                      });
                    },
                    child: Text("Addition(+)"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        var num1 = int.parse(no1Controller.text.toString());
                        var num2 = int.parse(no2Controller.text.toString());
                        var sub = num1 - num2;
                        result =
                            "The Substraction of $num1 and $num2 is = $sub";
                      });
                    },
                    child: Text("Substraction(-)"),
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        var num1 = int.parse(no1Controller.text.toString());
                        var num2 = int.parse(no2Controller.text.toString());
                        var divi = num1 / num2;
                        result = "The Division of $num1 and $num2 is = $divi";
                      });
                    },
                    child: Text("Division(/)"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        var num1 = int.parse(no1Controller.text.toString());
                        var num2 = int.parse(no2Controller.text.toString());
                        var multy = num1 * num2;
                        result = "The Multiply Of $num1 and $num2 is = $multy";
                      });
                    },
                    child: Text("Multiplication(*)"),
                  ),
                ],
              ),
              SizedBox(height: 25),
              Text(
                "$result",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  //backgroundColor: const Color.fromARGB(255, 200, 216, 244),
                  //decoration: TextDecoration.underline,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "constrainedbox");
                },
                child: Text("Go to Constrained "),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyPage()),
                  );
                },
                child: Text("Click Here"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
