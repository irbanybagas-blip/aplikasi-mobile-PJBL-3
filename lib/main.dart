import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Belajar Layouting",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("App Bar"),
          backgroundColor: Colors.teal,
        ),
        body: ListView(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (int i = 0; i < 10; i++)
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Text("TEXT 1"),
                      width: 80,
                      decoration: BoxDecoration(color: Colors.lightBlue),
                    ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Container(
                        color: Colors.green,
                        width: double.infinity,
                        child: Text("data"),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Container(
                        color: Colors.yellow,
                        width: double.infinity,
                        child: Text("data"),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(width: 100, height: 100, color: Colors.lightBlue),
                    Container(
                      width: 100,
                      height: 100,
                      color: Colors.lightGreen,
                    ),
                    Container(
                      child: Text("Halooooooooooooooooo"),
                      color: Colors.amber,
                      width: 50,
                      height: 100,
                    ),
                  ],
                ),
                Text("Halooo semuaaaa"),
                Container(width: 100, height: 100, color: Colors.red),
                Container(width: 100, height: 1000, color: Colors.blue),
                Text("Text Paling Akhir"),
              ],
            ),
            Column(children: [Text("Halooo Kolom Terakhir")]),
          ],
        ),
      ),
    );
  }
}