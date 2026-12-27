// ignore_for_file: must_be_immutable, body_might_complete_normally_nullable, no_leading_underscores_for_local_identifiers, unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import 'package:state_management/Models/expense.dart';
import 'package:state_management/Providers/account_provider.dart';
import 'package:state_management/Providers/new_transaction_provider.dart';
import 'package:state_management/Utils/svg_icon_strings.dart';
import 'package:state_management/Views/Widgets/category_icon_view.dart';
import 'package:state_management/Views/Widgets/custom_card_container_view.dart';
import 'package:state_management/Views/Widgets/show_dialog_content_view.dart';
import 'package:state_management/Views/choose_category_page.dart';

import '../Models/account.dart';

class AddExpensePage extends ConsumerStatefulWidget {
  const AddExpensePage({
    Key? key,
  }) : super(key: key);

  @override
  ConsumerState<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends ConsumerState<AddExpensePage> {
  bool updated = false;

  final FocusNode _focusNodeDate = FocusNode();
  final FocusNode _focusNodeComment = FocusNode();

  final TextEditingController dateController = TextEditingController();
  final TextEditingController commentController = TextEditingController();

  Expense expense = Expense(
    title: 'Title',
    amount: 00,
    category: ExpenseCategory.food,
    date: DateTime.now(),
  );

  @override
  Widget build(BuildContext context) {
    final expenseState = ref.watch(addexpenseProvider);
    DateFormat formatter = DateFormat.yMd().add_jm();
    final List<Account> _accounts = ref.watch(accountProvider).getAllAccounts;
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: CustomCardContainer(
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
                                  setState(() {
                                    expense.category = value;
                                    ref.watch(addexpenseProvider.notifier).state =
                                        expense;
                                  });
                                });
                              },
                              child: CategoryIcon(
                                category: expense.category,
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
                                  title: "Expenses Title",
                                  hint: expense.title,
                                ),
                              ).then((value) {
                                if (value != '' && value != null) {
                                  setState(() {
                                    expense.title = value;
                                    ref.watch(addexpenseProvider.notifier).state =
                                        expense;
                                  });
                                }
                                return null;
                              });
                            },
                            child: Text(
                              expense.title,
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
                                    title: "Expenses Amount",
                                    hint: expense.amount.toString(),
                                  ),
                                ).then((value) {
                                  if (value != '' && value != null) {
                                    setState(() {
                                      expense.amount = double.parse(value);
                                      ref
                                          .watch(addexpenseProvider.notifier)
                                          .state = expense;
                                    });
                                  }
                                  return null;
                                });
                              },
                              child: Text(
                                'E£ ${expense.amount}',
                                style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: Color.fromARGB(255, 153, 147, 147)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: CustomCardContainer(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 16),
                          child: Text(
                            "Account",
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color.fromARGB(255, 41, 45, 50),
                                letterSpacing: .1),
                          ),
                        ),
                        Padding(
                            padding:
                                const EdgeInsets.only(top: 4, bottom: 16),
                            child: DropdownMenu(
                             width: 296,
                              onSelected: (value) {
                                setState(() {
                                  expense.account = value!;
                                  ref
                                      .watch(addexpenseProvider.notifier)
                                      .state = expense;
                                });
                              },
                              initialSelection:
                                  _accounts.isNotEmpty ? _accounts[0] : null,
                              dropdownMenuEntries: _accounts.map((e) {
                                return DropdownMenuEntry(
                                    value: e,
                                    label:
                                        "${e.name!}                E£ ${e.balance}");
                              }).toList(),
                            )),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: CustomCardContainer(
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
                                ref.watch(addexpenseProvider.notifier).state =
                                    expense;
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
                                  hintText: formatter.format(expense.date),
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
                CustomCardContainer(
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
                        child: TextFormField(
                            onTapOutside:(event) {
                              setState(() {
                                expense.discreption = commentController.text;
                                ref.watch(addexpenseProvider.notifier).state = expense;
                              });
                              
                            },
                            controller: commentController,
                            focusNode: _focusNodeComment,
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
                                hintText: expense.discreption!.isNotEmpty
                                    ? expense.discreption
                                    : "Add a comment",
                                hintStyle: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromARGB(255, 41, 45, 50))),
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Color.fromARGB(255, 41, 45, 50))),
                      ),
                    ],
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
      initialDate: expense.date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    ).then((value) {
      if (value != null) {
        setState(() {
          dateController.text = value.toString();
          expense.date = value;
        });
      }
    });
  }
}
