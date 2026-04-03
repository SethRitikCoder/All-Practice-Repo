import 'package:flutter/material.dart';

class ListWheel extends StatefulWidget {
  const ListWheel({super.key});

  @override
  State<ListWheel> createState() => _ListWheelState();
}

class _ListWheelState extends State<ListWheel> {
  var arrindex = [1, 2, 3, 4, 5, 6, 7, 8, 9, "ram"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text(
          "List Wheel Scroll",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: ListWheelScrollView(
        itemExtent: 100,
        children: arrindex
            .map(
              (value) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  width: double.infinity,
                  height: 100,
                  child: Text("$value", style: TextStyle(fontSize: 25)),
                ),
              ),
            )
            .toList(),
      ),
    ); 
  }
}
