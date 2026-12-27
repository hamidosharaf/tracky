// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:state_management/Providers/account_provider.dart';
import 'package:state_management/Providers/expense_provider.dart';
import 'package:state_management/Providers/new_transaction_provider.dart';

import 'package:state_management/Views/add_expense_page_view.dart';
import 'package:state_management/Views/add_income_page_view.dart';

import '../Utils/svg_icon_strings.dart';

class AddTransactionPage extends ConsumerStatefulWidget {
  const AddTransactionPage({super.key});

  @override
  ConsumerState<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends ConsumerState<AddTransactionPage>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 2, vsync: this);
    _controller.addListener(() {
      _selectedIndex = _controller.index;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: .1,
          iconTheme:
              const IconThemeData(color: Color.fromARGB(255, 41, 45, 50)),
          elevation: 0,
          backgroundColor: const Color.fromARGB(255, 250, 249, 246),
          centerTitle: true,
          title: const Text(
            'Add New Transaction',
            style: TextStyle(
                color: Color.fromARGB(255, 41, 45, 50),
                fontSize: 20,
                fontWeight: FontWeight.w700),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: IconButton(
                  onPressed: () {
                    final expenseState = ref.watch(addexpenseProvider);
                    final incomeState = ref.watch(addincomeProvider);
                    final totalBalance =
                        ref.watch(accountProvider).gatTotalBalance;

                    if (expenseState != null &&
                        _selectedIndex == 0 &&
                        totalBalance != 0 &&
                        expenseState.amount !=0 &&
                        expenseState.amount <= expenseState.account.balance) {
                      ref.watch(expensesProvider).addExpense(expenseState);
                      ref.watch(addexpenseProvider.notifier).state = null;
                      ref.watch(accountProvider).updateAccountBalance(
                          expenseState.account, expenseState.amount, false);
                      Navigator.of(context).pop();
                    }else{
                      if(totalBalance == 0){
                        _showAlertMessage(context, 
                        "Sorry ! , Can't place an interaction while your total balance is zero"
                        );
                      }

                      if(expenseState!.amount == 0){
                        _showAlertMessage(context, 
                        "Sorry ! , Can't place an interaction with amount less than or equal to zero"
                        );
                      }

                      if(expenseState.amount > expenseState.account.balance){
                        _showAlertMessage(context, 
                        "Sorry ! , This account must have at least E£ ${expenseState.amount} in balance"
                        ); 
                      }

                      
                    }

                    if (incomeState != null && _selectedIndex == 1) {
                      ref.watch(expensesProvider).addExpense(incomeState);
                      ref.watch(addincomeProvider.notifier).state = null;
                      ref.watch(accountProvider).updateAccountBalance(
                          incomeState.account, incomeState.amount, true);
                      Navigator.of(context).pop();
                    }
                  },
                  icon: SvgPicture.string(
                    ok_icon_string,
                    color: const Color.fromARGB(255, 41, 45, 50),
                    height: 16,
                    width: 16,
                  )),
            ),
          ],
          bottom: TabBar(
              controller: _controller,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              indicatorColor: const Color.fromARGB(255, 250, 249, 246),
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                color: const Color(0xFF00696C),
                borderRadius: BorderRadius.circular(8),
              ),
              labelStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF292D32),
                  letterSpacing: .2),
              labelColor: const Color.fromARGB(255, 250, 249, 246),
              unselectedLabelColor: const Color(0xFF292D32),
              tabs: const [
                Tab(
                  text: "Expense",
                  height: 32,
                ),
                Tab(
                  text: "Income",
                  height: 32,
                )
              ]),
        ),
        body: TabBarView(
            controller: _controller,
            children: const [AddExpensePage(), AddIncomePage()]),
      ),
    );
  }
}

void _showChooseAccountAlert(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        content: const Text('Please , Choose an account !'),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                "Close",
                style: TextStyle(
                  color: Color(0xFF00696C),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              )),
        ],
      );
    },
  );
}

void _showAlertMessage(BuildContext context, String message) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape:
            ContinuousRectangleBorder(borderRadius: BorderRadius.circular(8)),
        content: Text(message),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                "OK",
                style: TextStyle(
                  color: Color(0xFF00696C),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              )),
        ],
      );
    },
  );
}
