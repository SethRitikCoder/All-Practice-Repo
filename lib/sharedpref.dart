import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MySharedPref extends StatefulWidget {
  const MySharedPref({super.key});

  @override
  State<MySharedPref> createState() => _MySharedPrefState();
}

class _MySharedPrefState extends State<MySharedPref> {
  var nameController = TextEditingController();
  var nameValue = "No data Saved";
  @override
  void initState() {
    super.initState();
    callBack();
    print("****** dada");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.cyan, title: Text("Contact No.")),
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: SizedBox(
                width: 400,
                child: TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: "Enter Your Value And Save",
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Card(
              child: ElevatedButton(
                onPressed: () async {
                  //var name=nameController.text.toString();
                  var prefs = await SharedPreferences.getInstance();
                  prefs.setString("name", nameController.text.toString());
                },
                child: Text(" Save "),
              ),
            ),
            Text(nameValue),
          ],
        ),
      ),
    );
  }

  void callBack() async {
    var prefs = await SharedPreferences.getInstance();
    var getName = prefs.getString("name");
    nameValue = getName ?? "no data save";
    //nameValue=getName!=null?getName:"not save value"
    //value=getName??"no data save"
    print("saved value: $getName");
    // nameValue = getName.toString();
    setState(() {});
  }
}
