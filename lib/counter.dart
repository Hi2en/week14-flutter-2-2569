import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;

  @override
  void initState() {
    debugPrint(
      "InitState: Counter initialized to $_counter",
    ); //แสดงผลเมื่อเริ่ม
    super.initState();
  }

  @override
  void didChangeDependencies() {
    debugPrint("didChangeDependencies"); //แสดงผลเมื่อเริ่ม
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    debugPrint("dispose: Cleaning up resopurce");
    super.dispose();
  }

  void increment() {
    setState(() {
      _counter++;
    });
  }

  void decrement() {
    setState(() {
      _counter--;
    });
  }

  void resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.purple,
        title: Text(
          "Local State Counter",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "คุณกดปุ่มนี้มาหลายครั้งแล้ว",
              style: TextStyle(color: Colors.purple, fontSize: 25),
            ),
            Text(
              "$_counter",
              style: TextStyle(color: Colors.red, fontSize: 200),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: () {
              increment();
              debugPrint("จำนวน:$_counter");
            },
            backgroundColor: Colors.purple,
            child: Icon(Icons.add, color: Colors.white),
          ),
          FloatingActionButton(
            onPressed: () {
              resetCounter();
              debugPrint("จำนวน:$_counter");
            },
            backgroundColor: Colors.green,
            child: Icon(Icons.restore, color: Colors.white),
          ),
          FloatingActionButton(
            onPressed: () {
              decrement();
              debugPrint("จำนวน:$_counter");
            },
            backgroundColor: Colors.purple,
            child: Icon(Icons.remove, color: Colors.white),
          ),
        ],
      ),
    );
  }
}