

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Models/expense.dart';

final addexpenseProvider = StateProvider<Expense?>((ref) => null);
final addincomeProvider = StateProvider<Expense?>((ref) => null);