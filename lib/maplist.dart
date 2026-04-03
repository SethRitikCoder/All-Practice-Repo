import 'package:flutter/material.dart';

class MyMapList extends StatelessWidget {
  const MyMapList({super.key});

  @override
  Widget build(BuildContext context) {
    // var arrname = [
    //   "ritik",
    //   "ram",
    //   "shyam",
    //   "Golu",
    //   "bholu",
    //   "monu",
    //   "shahil",
    //   "ramu",
    //   "Sona",
    //   "Rohan",
    //   "Piyush",
    // ];
    var arrData = [
      {'name': 'Raman', 'mobno': '8090889112', 'unread': '2'},
      {'name': 'Shyam', 'mobno': '809888112', 'unread': '5'},
      {'name': 'Golu', 'mobno': '8898989812', 'unread': '5'},
      {'name': 'Raman', 'mobno': '8090889112', 'unread': '2'},
      {'name': 'Shyam', 'mobno': '809888112', 'unread': '5'},
      {'name': 'Golu', 'mobno': '8898989812', 'unread': '5'},
      {'name': 'Raman', 'mobno': '8090889112', 'unread': '2'},
      {'name': 'Shyam', 'mobno': '809888112', 'unread': '5'},
      {'name': 'Golu', 'mobno': '8898989812', 'unread': '5'},
      {'name': 'Raman', 'mobno': '8090889112', 'unread': '2'},
      {'name': 'Shyam', 'mobno': '809888112', 'unread': '5'},
      {'name': 'Golu', 'mobno': '8898989812', 'unread': '5'},
      {'name': 'Raman', 'mobno': '8090889112', 'unread': '2'},
      {'name': 'Shyam', 'mobno': '809888112', 'unread': '5'},
      {'name': 'Golu', 'mobno': '8898989812', 'unread': '5'},
      {'name': 'Raman', 'mobno': '8090889112', 'unread': '2'},
      {'name': 'Shyam', 'mobno': '809888112', 'unread': '5'},
      {'name': 'Golu', 'mobno': '8898989812', 'unread': '5'},
      {'name': 'Raman', 'mobno': '8090889112', 'unread': '2'},
      {'name': 'Shyam', 'mobno': '809888112', 'unread': '5'},
      {'name': 'Golu', 'mobno': '8898989812', 'unread': '5'},
      {'name': 'Raman', 'mobno': '8090889112', 'unread': '2'},
      {'name': 'Shyam', 'mobno': '809888112', 'unread': '5'},
      {'name': 'Golu', 'mobno': '8898989812', 'unread': '5'},
    ];
    var arrcolor = [
      Colors.cyan,
      Colors.pink,
      Colors.pinkAccent,
      Colors.yellow,
      Colors.brown,
      Colors.green,
      Colors.indigo,
      Colors.greenAccent,
      Colors.orangeAccent,
      Colors.teal,
      Colors.purpleAccent,
      Colors.tealAccent,
      Colors.lightGreenAccent,
      Colors.blueAccent,
      Colors.lightBlue,
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: Text("Contact No."),
        titleSpacing: 20.0,
        titleTextStyle: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.lerp(
            FontWeight.bold,
            FontWeight.normal,
            BorderSide.strokeAlignCenter,
          ),
        ),
      ),
      // extendBodyBehindAppBar: true,
      // extendBody: true,
      body: ListView(
        children: arrData
            .map(
              (value) => ListTile(
                leading: CircleAvatar(
                  radius: 22,
                  child: Icon(Icons.account_circle),
                ),
                title: Text(value['name'].toString()),
                subtitle: Text(value['mobno'].toString()),
                trailing: CircleAvatar(
                  backgroundColor: Colors.purple.shade100,
                  radius: 12,
                  child: Text(value['unread'].toString()),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
