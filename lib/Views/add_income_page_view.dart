// ignore_for_file: must_be_immutable, body_might_complete_normally_nullable, no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import 'package:state_management/Models/expense.dart';
import 'package:state_management/Providers/account_provider.dart';
import 'package:state_management/Providers/new_transaction_provider.dart';
import 'package:state_management/Utils/svg_icon_strings.dart';
import 'package:state_management/Views/Widgets/custom_card_container_view.dart';
import 'package:state_management/Views/Widgets/show_dialog_content_view.dart';

import '../Models/account.dart';

class AddIncomePage extends ConsumerStatefulWidget {
  const AddIncomePage({
    Key? key,
  }) : super(key: key);

  @override
  ConsumerState<AddIncomePage> createState() => _AddIncomePageState();
}

class _AddIncomePageState extends ConsumerState<AddIncomePage> {
  bool updated = false;
  final FocusNode _focusNodeDate = FocusNode();
  final FocusNode _focusNodeComment = FocusNode();

  final TextEditingController dateController = TextEditingController();
  final TextEditingController commentController = TextEditingController();

  Expense expense = Expense(
    title: 'Cash',
    amount: 00,
    category: ExpenseCategory.income,
    date: DateTime.now(),
  );

  @override
  Widget build(BuildContext context) {
    final List<Account> _accounts = ref.watch(accountProvider).getAllAccounts;

    DateFormat formatter = DateFormat.yMd().add_jm();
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
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                    color:
                                        const Color(0xFF00696c).withOpacity(.25),
                                    shape: BoxShape.circle),
                                child: Image.asset(
                                  'assets/icons/categories icons/income.png',
                                  width: 37.5,
                                  height: 37.5,
                                ),
                              )),
                          Text(
                            ref.watch(accountProvider).getAllAccounts.first.name!,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Color.fromARGB(255, 153, 147, 147)),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: InkWell(
                              onTap: () async {
                                await showDialog(
                                  context: context,
                                  builder: (context) => ShowDialogContent(
                                    type: DialogType.number,
                                    title: "Incomes Amount",
                                    hint: expense.amount.toString(),
                                  ),
                                ).then((value) {
                                  if (value != '' && value != null) {
                                    setState(() {
                                      expense.amount = double.parse(value);
                                      ref
                                          .watch(addincomeProvider.notifier)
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
                                      .watch(addincomeProvider.notifier)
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
                              },
                              controller: dateController,
                              focusNode: _focusNodeDate,
                              decoration: InputDecoration(
                                focusColor: const Color(0xFF00696c),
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
                            onEditingComplete: () {
                              setState(() {
                                expense.discreption = commentController.text;
                                ref.watch(addincomeProvider.notifier).state =
                                    expense;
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
