import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: counter(),debugShowCheckedModeBanner: false,);
  }
}

class counter extends StatefulWidget {
  const counter({super.key});

  @override
  State<counter> createState() => _couneterState();
}

class _couneterState extends State<counter> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Counter",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Text(
          count.toString(),
          style: TextStyle(color: Colors.blue, fontSize: 30),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            count++;
          });
        },
        child: Icon(Icons.add,color: Colors.white,),shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(100)),backgroundColor: Colors.black,
      ),
    );
  }
}
