import 'package:flutter/material.dart';

class Case3 extends StatefulWidget {
  const Case3({super.key});

  @override
  State<Case3> createState() => _Case3State();
}

class _Case3State extends State<Case3> {

  final TextEditingController controller1 = TextEditingController();
  final TextEditingController controller2 = TextEditingController();

  String data1 = "";
  String data2 = "";

  @override
  Widget build(BuildContext context) {
    final themeColor = Colors.blue;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Button-Textfield",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: themeColor,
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
                fillColor: themeColor.withOpacity(0.06),
                // kenarlıklar
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: themeColor.withOpacity(0.4)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: themeColor, width: 2),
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
                fillColor: themeColor.withOpacity(0.06),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: themeColor.withOpacity(0.4)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: themeColor, width: 2),
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),
        
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _printWelcome,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Enter"),
            ),
          ],
        ),
      ),
    );
  }

  void _printWelcome() {
    final name = controller1.text;
    final surname = controller2.text;

    print("Hoş Geldiniz $name $surname");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Hoş Geldiniz $name $surname")),
    );
  }
}
