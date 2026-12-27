// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import 'package:state_management/Models/account.dart';
import 'package:state_management/Providers/account_provider.dart';
import 'package:state_management/Views/Widgets/custom_card_container_view.dart';

import '../Utils/svg_icon_strings.dart';
import 'Widgets/show_dialog_content_view.dart';

final _accountTypeTitles = <AccountType, String>{
  AccountType.bank: "Bank",
  AccountType.cash: "Cash",
  AccountType.ewallet: "E-Wallet"
};

class AddAccountPage extends ConsumerStatefulWidget {
  const AddAccountPage({super.key});

  @override
  ConsumerState<AddAccountPage> createState() => _AddAccountPageState();
}

class _AddAccountPageState extends ConsumerState<AddAccountPage> {
  Account account = Account(balance: 0, type: AccountType.cash);

  String getAccountTitlebyType(AccountType type) {
    return _accountTypeTitles[type]!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: .1,
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 41, 45, 50)),
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 250, 249, 246),
        centerTitle: true,
        title: const Text(
          'Add New Account',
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
                  ref.watch(accountProvider).addAccount(account);
                  Navigator.of(context).pop();
                },
                icon: SvgPicture.string(
                  ok_icon_string,
                  color: const Color.fromARGB(255, 41, 45, 50),
                  height: 16,
                  width: 16,
                )),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomCardContainer(
                child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  InkWell(
                      onTap: () async {
                        await showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                                    title: const Text("Choose Account Type",
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Color.fromARGB(
                                                255, 41, 45, 50))),
                                    content: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        ..._accountTypeTitles.keys
                                            .toList()
                                            .map((e) {
                                          return InkWell(
                                            onTap: () {
                                              Navigator.of(context).pop(e);
                                            },
                                            child: AccountTypeIcon(
                                              type: e,
                                            ),
                                          );
                                        })
                                      ],
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: const Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 6, horizontal: 8),
                                          child: Text(
                                            "Cancel",
                                            style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF00696c)),
                                          ),
                                        ),
                                      ),
                                    ])).then((value) {
                          setState(() {
                            account.type = value;
                            account.name = account.type.name;
                          });
                        });
                      },
                      child: AccountTypeIcon(type: account.type)),
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: InkWell(
                      onTap: () async {
                        await showDialog(
                          context: context,
                          builder: (context) => ShowDialogContent(
                            type: DialogType.text,
                            title: "Account Name",
                            hint: account.name!,
                          ),
                        ).then((value) {
                          if (value != '' && value != null) {
                            setState(() {
                              account.name = value;
                            });
                          }
                          return null;
                        });
                      },
                      child: Text(
                        account.name! == account.type.name
                            ? getAccountTitlebyType(account.type)
                            : account.name!,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Color.fromARGB(255, 153, 147, 147)),
                      ),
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
                            title: "Account Balance",
                            hint: account.balance.toString(),
                          ),
                        ).then((value) {
                          if (value != '' && value != null) {
                            setState(() {
                              account.balance = double.parse(value);
                            });
                          }
                          return null;
                        });
                      },
                      child: Text(
                        'E£ ${account.balance}',
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Color.fromARGB(255, 153, 147, 147)),
                      ),
                    ),
                  )
                ],
              ),
            ))
          ],
        ),
      ),
    );
  }
}

class AccountTypeIcon extends StatefulWidget {
  AccountType type;

  AccountTypeIcon({
    Key? key,
    required this.type,
  }) : super(key: key);

  @override
  State<AccountTypeIcon> createState() => _AccountTypeIconState();
}

class _AccountTypeIconState extends State<AccountTypeIcon> {
  final _uris = <dynamic, String>{
    AccountType.bank: 'assets/icons/categories icons/bank.png',
    AccountType.cash: 'assets/icons/categories icons/cash.png',
    AccountType.ewallet: 'assets/icons/categories icons/ewallet.png',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
          color: const Color(0xFF00696c).withOpacity(.25),
          shape: BoxShape.circle),
      child: Image.asset(
        _uris[widget.type]!,
        width: 37.5,
        height: 37.5,
      ),
    );
  }
}
