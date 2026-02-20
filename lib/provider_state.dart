import 'package:flutter/material.dart';
import 'counter_model.dart';
import 'package:flutter_application_2/provider_state.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterModel>().count;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.purple,
        title: Text(
          "Provider State Counter",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Provider Count:", style: TextStyle(color: Colors.purple)),
            Text("$counter", style: TextStyle(fontSize: 200)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<CounterModel>().increment();
          debugPrint("Counter:$counter");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}