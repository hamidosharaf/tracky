// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_management/Providers/category_provider.dart';

import '../../Models/expense.dart';

class CategoryIcon extends ConsumerWidget {
  ExpenseCategory category;
  bool isInCardOrCategoryPage;
  final double _iconSize = 30;
  final double _size = 48;
  CategoryIcon(
      {Key? key, required this.category, this.isInCardOrCategoryPage = true})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final details =
        ref.watch(categoryDetailsProvider).getIconsDetails(category);
    return Container(
      width: isInCardOrCategoryPage ? _size : 60,
      height: isInCardOrCategoryPage ? _size : 60,
      decoration: BoxDecoration(
          color: details.color.withOpacity(.25), shape: BoxShape.circle),
      child: Image.asset(
        details.iconUrl,
        width: _iconSize,
        height: _iconSize,
      ),
    );
  }
}
