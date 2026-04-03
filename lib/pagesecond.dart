import 'package:flutter/material.dart';

class Pagesecond extends StatefulWidget {
  const Pagesecond({super.key});

  @override
  State<Pagesecond> createState() => _PagesecondState();
}

class _PagesecondState extends State<Pagesecond> {
  callBack() {
    print("click ohh ooooo");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text("pagesecond"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, "pagefirst");
            },
            icon: Text("First Page"),
          ),
        ],
        leading: CircleAvatar(
          backgroundColor: Colors.brown,
          radius: 55,
          child: Text("Pr"),
        ),
      ),

      body: Stack(
        children: [
          Text("data"),
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentGeometry.topRight,
                end: AlignmentGeometry.bottomLeft,
                colors: [Colors.greenAccent, Colors.lightBlue],
                //stops: [0.2, 0.4],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 50, top: 150),
            child: Container(
              height: 500,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.amberAccent,
                image: DecorationImage(
                  image: NetworkImage(
                    "https://media.livewallpapers.com/images/high/shinchan-cartoon-wallpaper-fun.webp",
                  ),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          Positioned(top: 125, left: 20, child: Text("ChinChain")),

          Padding(
            padding: const EdgeInsets.only(top: 700, left: 140),
            child: Container(
              color: Colors.transparent,
              width: 100,
              height: 50,
              child: Card(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, "rounded_bin");
                  },
                  child: Text("Button"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
