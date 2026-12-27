// ignore_for_file: no_leading_underscores_for_local_identifiers, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:state_management/Providers/account_provider.dart';
import 'package:state_management/Views/Widgets/account_card_view.dart';
import 'package:state_management/Views/account_page_view.dart';
import 'package:state_management/Views/add_account_page_view.dart';

import '../Models/account.dart';
import '../Utils/svg_icon_strings.dart';

class AllAccountsPage extends ConsumerStatefulWidget {
  const AllAccountsPage({super.key});

  @override
  ConsumerState<AllAccountsPage> createState() => _AllAccountsPageState();
}

class _AllAccountsPageState extends ConsumerState<AllAccountsPage> {
  @override
  Widget build(BuildContext context) {
    final List<Account> _accounts = ref.watch(accountProvider).getAllAccounts;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: .1,
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 41, 45, 50)),
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 250, 249, 246),
        centerTitle: true,
        title: const Text(
          'All Accounts',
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
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddAccountPage(),
                      ));
                },
                icon: SvgPicture.string(
                  add_icon_string,
                  color: const Color.fromARGB(255, 41, 45, 50),
                )),
          )
        ],
      ),
      body: ref.watch(accountProvider).getAllAccounts.isEmpty
          ? const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    "No accounts yet ",
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 153, 147, 147)),
                  ),
                ),
              ],
            )
          : Container(
              child: ListView.builder(
                itemCount: _accounts.length,
                itemBuilder: (context, index) => InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AccountPage(account: _accounts[index]),
                          ));
                    },
                    child: AccountCard(account: _accounts[index])),
              ),
            ),
    );
  }
}
