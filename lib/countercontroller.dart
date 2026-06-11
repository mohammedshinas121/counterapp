import 'package:counterapp/countermodel..dart';
import 'package:flutter/material.dart';

class Countercontroller extends ChangeNotifier{

  final Countermodel _counting = Countermodel(0);
  Countermodel get counting=> _counting;
  void increment(){
    _counting.count++;
    notifyListeners();

  }
  void dicrement(){
    _counting.count--;
    notifyListeners();
  }


}