

import 'package:hive_flutter/hive_flutter.dart';
import 'package:state_management/Models/expense.dart';

class ExpensesHiveRepository{

  Box expensesBox = Hive.box("Expenses");

  void addExpense(Expense expense){
    expensesBox.add(
      {
        'expense':expense
      }
    );
  }


  List getExpenses(){
    
    final List<Expense> expeneses = expensesBox.keys.map((e){
      final temp = expensesBox.get(e);
      Expense ex = temp['expense'];
      ex.id = e;
      return ex;
    }).toList();
    return expeneses;
  }

  void updateExpense(Expense expense){
    expensesBox.put(expense.id , expense);
  }

  void deleteExpense(Expense expense){
    expensesBox.delete(expense.id);
  }

}