import 'package:flutter/foundation.dart';

class CounterModel with ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void resetCount() {
    _count = 0;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}