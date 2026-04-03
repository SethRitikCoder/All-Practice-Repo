import 'package:flutter/material.dart';
import 'package:practice/loginpage.dart';
import 'package:practice/rounded_bin.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:practice/cliprrect.dart';
import 'package:practice/gradient.dart';

class PageFirst extends StatelessWidget {
  PageFirst({super.key});
  var nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var arrcolor = [
      Colors.blueGrey,
      Colors.brown,
      Colors.lightGreen,
      Colors.grey,
      Colors.lightGreenAccent,
      Colors.pink,
      Colors.pinkAccent,
      Colors.yellow,
      Colors.yellowAccent,
      Colors.blue[200],
      Colors.blue,
      Colors.grey,
      Colors.green,
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text("pagefirst"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, "pagesecond");
            },
            icon: Text("Second Page"),
          ),
        ],
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, "calculator");
          },
          icon: Icon(Icons.calculate_sharp, color: Colors.white),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blueAccent, Colors.tealAccent],
          ),
        ),
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [
            SizedBox(height: 2),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: "Enter Your Name",
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 12),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MyLoginPage(nameController.text.toString()),
                      ),
                    );
                  },
                  child: Text("Go To Login Page"),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, "rounded_bin");
                  },
                  child: Text("Go To CountPage"),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyClipR()),
                );
              },
              child: Text("Go to Cliprrect"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyGradient()),
                );
              },
              child: Text("Go to Gradient"),
            ),

            SizedBox(
              height: 50,
            ), //itemExtent matlab ki height of single Widget in ListView
            Expanded(
              child: ListWheelScrollView(
                itemExtent: 100,
                children: [
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[1],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[2],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[3],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[4],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[5],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[6],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[7],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[8],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[9],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[10],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[4],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: arrcolor[5],
                  ),
                  Container(
                    height: 100,
                    width: double.infinity,
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
