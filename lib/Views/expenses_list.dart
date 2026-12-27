// ignore_for_file: must_call_super

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_management/Providers/expense_provider.dart';

import 'expense_card.dart';

class ExpensesList extends ConsumerStatefulWidget {
  const ExpensesList({super.key});

  @override
  ConsumerState<ExpensesList> createState() => _ExpensesListState();
}

class _ExpensesListState extends ConsumerState<ExpensesList> {
  bool startAnimations = false;

  @override
  void initState() {
    super.initState;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        startAnimations = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final expensesList = ref.watch(expensesProvider);
    // final length = ref.watch(expensesProvider).expenses.length;
    // ignore: prefer_is_empty
    return expensesList.expenses.length != 0
        ? ListView.builder(
            itemCount: expensesList.expenses.length,
            itemBuilder: (context, index) {
              return AnimatedContainer(
                  curve: Curves.easeInOut,
                  duration: Duration(milliseconds: 600 + index * 200),
                  transform: Matrix4.translationValues(
                      startAnimations ? 0 : 360, 0, 0),
                  child: ExpenseCard(expense: expensesList.expenses[index]));
            },
          )
        : const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  "No expenses yet ",
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color.fromARGB(255, 153, 147, 147)),
                ),
              ),
            ],
          );
  }
}
