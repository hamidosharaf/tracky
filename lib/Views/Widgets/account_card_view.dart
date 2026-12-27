// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:state_management/Models/account.dart';

import '../add_account_page_view.dart';
import 'custom_card_container_view.dart';

class AccountCard extends ConsumerStatefulWidget {
  Account account;

  AccountCard({
    super.key,
    required this.account,
  });

  @override
  ConsumerState<AccountCard> createState() => _AccountCardState();
}

class _AccountCardState extends ConsumerState<AccountCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: CustomCardContainer(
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
      )),
    );
  }
}
