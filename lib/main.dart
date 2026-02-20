import 'package:flutter/material.dart';
import 'package:flutter_application_2/counter_model.dart';
import 'package:flutter_application_2/provider_state.dart';
void main() {
  // runApp(MyApp());
  runApp(
    ChangeNotifierProvider(
      create: (context) => CounterModel(), 
      child: MyApp(),
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Flutter Hello App",
      home: CounterScreen(),
    );
  }
}