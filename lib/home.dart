import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.purple,
        title: Text("Hello World! App", style: TextStyle(color: Colors.white)),
        actions: [
          Builder(
            builder: (context) {
              return IconButton(
                onPressed: () {
                  final snackBar = SnackBar(content: Text("Hi A SnackBar!"));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                },
                icon: Icon(
                  Icons.add_alert_rounded,
                  size: 40,
                  color: Colors.white,
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.purple),
              child: Text(
                "หัวข้อเมนู",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.account_circle),
              title: Text("โปรไฟล์"),
              onTap: () {
                debugPrint("เลือกโปรแกรม");
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("ตั้งค่า"),
              onTap: () {
                debugPrint("เลือกตั้งค่า");
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Text("Hello, world!", style: TextStyle(fontSize: 24)),
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 10.0,
        onPressed: () {
          debugPrint("OK");
        },
        backgroundColor: Colors.purple,
        child: Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}