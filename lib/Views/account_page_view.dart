// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import 'package:state_management/Models/account.dart';
import 'package:state_management/Providers/account_provider.dart';
import 'package:state_management/Views/Widgets/custom_card_container_view.dart';

import '../Utils/svg_icon_strings.dart';

class AccountPage extends ConsumerStatefulWidget {
  Account account;

  AccountPage({
    super.key,
    required this.account,
  });

  @override
  ConsumerState<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends ConsumerState<AccountPage> {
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
          'Account Details',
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
                  ref.watch(accountProvider).deleteAccount(widget.account);
                  Navigator.of(context).pop();
                },
                icon: SvgPicture.string(
                  remove_icon_String,
                  color: const Color.fromARGB(255, 41, 45, 50),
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
                  AccountTypeIcon(type: widget.account.type),
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      widget.account.name!,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color.fromARGB(255, 153, 147, 147)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      'E£ ${widget.account.balance}',
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color.fromARGB(255, 153, 147, 147)),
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
  final _uris = <AccountType, String>{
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
