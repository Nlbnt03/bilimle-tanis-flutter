import 'package:flutter/material.dart';
import 'package:flutter101/case5.dart';

class Case4 extends StatefulWidget {
  const Case4({super.key});

  @override
  State<Case4> createState() => _Case4State();
}

class _Case4State extends State<Case4> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Flutter101",style: TextStyle(fontWeight: FontWeight.bold),),

        ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              child: Align(
                alignment: Alignment.center,
                child: Text("Selam Flutter",
                  style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 23),),
              ),
              height: 200,
              width: 200,
              color: Colors.purple,
            ),
            SizedBox(height: 15,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.green,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Case5(),));
                  },
                  child: Container(
                    height: 100,
                    width: 100,
                    color: Colors.red,
                    child: Center
                      (
                        child: Text("Çıkış Yap",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15,),
            Container(
              height: 200,
              width: 200,
              color: Colors.orange,
            ),
          ],
        ),
      )
    );
  }
}
