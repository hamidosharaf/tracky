import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../Models/expense.dart';





class ExpenesesNotifier extends ChangeNotifier{
  final List<Expense>  _expenses = [];

  List<Expense> get expenses => _expenses.reversed.toList();
  
  void addExpense (Expense ex){
    _expenses.add(ex);
    notifyListeners();
  }

  void removeExpense(Expense ex){
    _expenses.remove(ex);
    notifyListeners();
  }

  void editExpense(Expense old , Expense neew){
    _expenses.insert(_expenses.indexOf(old), neew);
    _expenses.remove(old);
    notifyListeners();
  }


}

final expensesProvider = ChangeNotifierProvider((ref) => ExpenesesNotifier());
