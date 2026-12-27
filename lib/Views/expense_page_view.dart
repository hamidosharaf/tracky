// ignore_for_file: must_be_immutable, body_might_complete_normally_nullable

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import 'package:state_management/Models/expense.dart';
import 'package:state_management/Providers/account_provider.dart';
import 'package:state_management/Providers/expense_provider.dart';
import 'package:state_management/Utils/svg_icon_strings.dart';
import 'package:state_management/Views/Widgets/category_icon_view.dart';
import 'package:state_management/Views/Widgets/custom_card_container_view.dart';
import 'package:state_management/Views/Widgets/show_dialog_content_view.dart';
import 'package:state_management/Views/choose_category_page.dart';

class ExpensePage extends ConsumerStatefulWidget {
  Expense expense;
  ExpensePage({
    Key? key,
    required this.expense,
  }) : super(key: key);

  @override
  ConsumerState<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends ConsumerState<ExpensePage> {
  bool updated = false;
  final FocusNode _focusNodeDate = FocusNode();
  // final FocusNode _focusNodeComment = FocusNode();

  final TextEditingController dateController = TextEditingController();
  final TextEditingController commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    DateFormat formatter = DateFormat.yMd().add_jm();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: .1,
          iconTheme:
              const IconThemeData(color: Color.fromARGB(255, 41, 45, 50)),
          elevation: 0,
          backgroundColor: const Color.fromARGB(255, 250, 249, 246),
          centerTitle: true,
          title: const Text(
            'Expense Details',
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
                    ref.watch(accountProvider).updateAccountBalance(
                      widget.expense.account, 
                      widget.expense.amount, 
                      true
                      );
                    ref.watch(expensesProvider).removeExpense(widget.expense);
                    Navigator.pop(context);
                  },
                  icon: SvgPicture.string(
                    remove_icon_String,
                    color: const Color.fromARGB(255, 41, 45, 50),
                    height: 24,
                    width: 24,
                  )),
            )
          ],
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              children: [
                CustomCardContainer(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 4, bottom: 12),
                          child: InkWell(
                            onTap: () async {
                              await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const ChooseCategoryPage(),
                                  )).then((value) {
                                if (value != widget.expense.category &&
                                    value != null) {
                                  Expense newExpense = Expense(
                                      title: widget.expense.title,
                                      amount: widget.expense.amount,
                                      category: value,
                                      date: widget.expense.date);
                                  ref
                                      .watch(expensesProvider)
                                      .editExpense(widget.expense, newExpense);
                                  widget.expense = newExpense;
                                }
                              });
                            },
                            child: CategoryIcon(
                              category: widget.expense.category,
                              isInCardOrCategoryPage: false,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (context) => ShowDialogContent(
                                type: DialogType.text,
                                title: "Change Expenses Title",
                                hint: widget.expense.title,
                              ),
                            ).then((value) {
                              if (value != '' && value != null) {
                                Expense newExpense = Expense(
                                    title: value,
                                    amount: widget.expense.amount,
                                    category: widget.expense.category,
                                    date: widget.expense.date);
                                ref
                                    .watch(expensesProvider)
                                    .editExpense(widget.expense, newExpense);
                                widget.expense = newExpense;
                              }
                              return null;
                            });
                          },
                          child: Text(
                            widget.expense.title,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Color.fromARGB(255, 153, 147, 147)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: InkWell(
                            onTap: () async {
                              await showDialog(
                                context: context,
                                builder: (context) => ShowDialogContent(
                                  type: DialogType.number,
                                  title: "Change Expenses Amount",
                                  hint: widget.expense.amount.toString(),
                                ),
                              ).then((value) {
                                if (value != '' && value != null) {
                                  Expense newExpense = Expense(
                                      title: widget.expense.title,
                                      amount: double.parse(value),
                                      category: widget.expense.category,
                                      date: widget.expense.date);
                                  ref
                                      .watch(expensesProvider)
                                      .editExpense(widget.expense, newExpense);
                                  widget.expense = newExpense;
                                }
                                return null;
                              });
                            },
                            child: Text(
                              'E£ ${widget.expense.amount}',
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Color.fromARGB(255, 153, 147, 147)),
                            ),
                          ),

                          // Text(
                          //   'E£ ${widget.expense.amount}',
                          //   style: const TextStyle(
                          //       fontSize: 16,
                          //       fontWeight: FontWeight.w600,
                          //       color: Color.fromARGB(255, 41, 45, 50)),
                          // ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: CustomCardContainer(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 16),
                            child: Text(
                              "Date",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromARGB(255, 41, 45, 50),
                                  letterSpacing: .1),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 4, bottom: 16),
                            child: TextFormField(
                                readOnly: true,
                                onTap: () {
                                  selectDate();
                                },
                                controller: dateController,
                                focusNode: _focusNodeDate,
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        width: .6,
                                        color: Color.fromARGB(255, 41, 45, 50),
                                      ),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 16),
                                    suffixIcon: Padding(
                                      padding: const EdgeInsets.only(right: 16),
                                      child: SvgPicture.string(
                                        calender_icon_string,
                                        width: 24,
                                        height: 24,
                                        color: const Color.fromARGB(
                                            255, 41, 45, 50),
                                      ),
                                    ),
                                    suffixIconConstraints: const BoxConstraints(
                                        maxHeight: 24,
                                        maxWidth: 40,
                                        minHeight: 24,
                                        minWidth: 24),
                                    hintText:
                                        formatter.format(widget.expense.date),
                                    hintStyle: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color:
                                            Color.fromARGB(255, 41, 45, 50))),
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromARGB(255, 41, 45, 50))),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                CustomCardContainer(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 16),
                          child: Text(
                            "Comment (Optional)",
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color.fromARGB(255, 41, 45, 50),
                                letterSpacing: .1),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 4, bottom: 16),
                          child: InkWell(
                            onTap: () async {
                              await showDialog(
                                context: context,
                                builder: (context) => ShowDialogContent(
                                  type: DialogType.text,
                                  title: "Change Expenses Comment",
                                  hint: widget.expense.discreption.toString(),
                                ),
                              ).then((value) {
                                if (value != '' && value != null) {
                                  Expense newExpense = Expense(
                                      title: widget.expense.title,
                                      amount: widget.expense.amount,
                                      category: widget.expense.category,
                                      date: widget.expense.date,
                                      discreption: value);
                                  ref
                                      .watch(expensesProvider)
                                      .editExpense(widget.expense, newExpense);
                                  widget.expense = newExpense;
                                }
                                return null;
                              });
                            },
                            child: Text(
                              widget.expense.discreption!.isNotEmpty
                                  ? widget.expense.discreption!
                                  : "No comments yet",
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Color.fromARGB(255, 153, 147, 147)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> selectDate() async {
    await showDatePicker(
      context: context,
      initialDate: widget.expense.date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    ).then((value) {
      if (value != null) {
        setState(() {
          dateController.text = value.toString();
          Expense newExpense = Expense(
              title: widget.expense.title,
              amount: widget.expense.amount,
              category: widget.expense.category,
              date: value);
          ref.watch(expensesProvider).editExpense(widget.expense, newExpense);
          widget.expense = newExpense;
        });
      }
    });
  }
}
