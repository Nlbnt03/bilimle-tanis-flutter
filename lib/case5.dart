import 'package:flutter/material.dart';
import 'package:flutter101/case4.dart';

class Case5 extends StatefulWidget {
  const Case5({super.key});

  @override
  State<Case5> createState() => _Case5State();
}

class _Case5State extends State<Case5> {
  var controller1 = TextEditingController();
  var controller2 = TextEditingController();

  String isim = "";
  String soyad = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter101",style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
                width: 250,
                height: 200,
                child: Image.asset("image/logo.png")),
            SizedBox(height: 20,),
            // 1. TextField (Ad)
            TextField(
              controller: controller1,
              keyboardType: TextInputType.name,
              style: const TextStyle(fontSize: 16), // yazı stil
              decoration: InputDecoration(
                labelText: "Ad",
                hintText: "Adınızı girin",
                prefixIcon: const Icon(Icons.person),
                filled: true,
                fillColor: Colors.white,
                // kenarlıklar
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white, width: 2),
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: controller2,
              keyboardType: TextInputType.name,
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                labelText: "Soyad",
                hintText: "Soyadınızı girin",
                prefixIcon: const Icon(Icons.badge),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white, width: 2),
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: (){
                  setState(() {
                    isim = controller1.text;
                    soyad = controller2.text;
                  });
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("İsim Yaz",),
            ),
            SizedBox(height: 8,),
            ElevatedButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => Case4(),));
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Sayfa Geç",),
            ),
            SizedBox(height: 15,),
            Text("${isim} ${soyad}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
          ],
        ),
      ),
    );
  }
}
