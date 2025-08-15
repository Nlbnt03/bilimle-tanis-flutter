import 'package:flutter/material.dart';

class Case2 extends StatefulWidget {
  const Case2({super.key});

  @override
  State<Case2> createState() => _Case2State();
}

class _Case2State extends State<Case2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Center-SizedBox",style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 250,
              height: 250,
              child: Container(
                child: Align(
                  alignment: Alignment.center,
                  child: Text("Selam Flutter",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 25
                  ),),
                ),
                color: Colors.red,
              ),
            ),
            SizedBox(height: 25,),
            Container(
              height: 250,
              width: 250,
              child: Align(
                alignment: Alignment.center,
                child: Text("Ben GTU",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 25
                  ),),
              ),
              color: Colors.pink,
            ),
          ],
        ),
      ),
    );
  }
}
