import 'package:flutter/material.dart';

class Case1 extends StatefulWidget {
  const Case1({super.key});

  @override
  State<Case1> createState() => _Case1State();
}

class _Case1State extends State<Case1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Row-Column-Steak",style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: 200,
            color: Colors.red,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.pink,
          ),
          Container(
            height: 50,
            width: 50,
            color: Colors.purple,
          ),
        ],
      ),
    );
  }
}
