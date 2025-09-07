import 'package:flutter/material.dart';

class Pro extends ChangeNotifier {
  List<int> list = [];

  List<int> get() {
    return list;
  }

  void add() {
    list.add(list.last + 1);
    notifyListeners();
  }
}
