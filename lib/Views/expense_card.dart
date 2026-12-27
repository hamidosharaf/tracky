// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:state_management/Models/expense.dart';
import 'package:state_management/Views/expense_page_view.dart';

import 'Widgets/category_icon_view.dart';

class ExpenseCard extends StatelessWidget {
  Expense expense;
  ExpenseCard({
    Key? key,
    required this.expense,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color(0xAAFAF9F6),
            boxShadow: [
              BoxShadow(
                  blurRadius: 24,
                  color: Colors.black.withOpacity(.10),
                  blurStyle: BlurStyle.outer)
            ]),
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExpensePage(
                    expense: expense,
                  ),
                ));
          },
          leading: CategoryIcon(
              category: expense.category, isInCardOrCategoryPage: true),
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                expense.title,
                style: const TextStyle(
                    color: Color(0xAA292D32),
                    fontSize: 16,
                    fontWeight: FontWeight.w700),
              ),
              Text(
                DateFormat.yMd().add_jm().format(expense.date),
                style: const TextStyle(
                    color: Color(0xAA999393),
                    fontSize: 14,
                    fontWeight: FontWeight.w500),
              )
            ],
          ),
          trailing: Text(
            expense.category != ExpenseCategory.income ?
            "-E£ ${expense.amount}"
            :"+E£ ${expense.amount}"
            ,
            style: const TextStyle(
                color: Color(0xAA292D32),
                fontSize: 16,
                fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
