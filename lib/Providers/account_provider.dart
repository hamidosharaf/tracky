// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Models/account.dart';

List<Account> _accounts = [];

double _totalBalance = 0;

class AccountNotifier extends ChangeNotifier {
  List<Account> get getAllAccounts => _accounts;

  double get gatTotalBalance => _totalBalance;

  bool atLeastOneAccount() {
    if (_accounts.isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }

  void addAccount(Account account) {
    _accounts.add(account);
    calcTotalBalance();
    notifyListeners();
  }

  void deleteAccount(Account account) {
    _accounts.remove(account);
    notifyListeners();
  }

  void calcTotalBalance() {
    double t = 0;
    for (var element in _accounts) {
      t += element.balance;
    }
    _totalBalance = t;
    notifyListeners();
  }

  void updateAccountBalance(Account account, double amount, bool isIncome) {
    Account _target = _accounts.where((element) => element == account).first;

    if (isIncome) {
      _accounts[_accounts.indexOf(_target)].increaseBalance(amount);
      calcTotalBalance();
      notifyListeners();
    } else {
      _accounts[_accounts.indexOf(_target)].decreaseBalance(amount);
      calcTotalBalance();
      notifyListeners();
    }
  }
}

final accountProvider = ChangeNotifierProvider((ref) => AccountNotifier());
