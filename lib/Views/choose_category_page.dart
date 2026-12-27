// ignore_for_file: must_be_immutable, no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_management/Models/expense.dart';
import 'package:state_management/Providers/category_provider.dart';
import 'Widgets/category_icon_view.dart';

class ChooseCategoryPage extends ConsumerStatefulWidget {
  const ChooseCategoryPage({super.key});

  @override
  ConsumerState<ChooseCategoryPage> createState() => _ChooseCategoryPageState();
}

class _ChooseCategoryPageState extends ConsumerState<ChooseCategoryPage> {
  @override
  Widget build(BuildContext context) {
    final List<ExpenseCategory> _categories =
        ref.watch(categoryDetailsProvider).getAllCategories;
    return Scaffold(
        appBar: AppBar(
          titleSpacing: .1,
          iconTheme:
              const IconThemeData(color: Color.fromARGB(255, 41, 45, 50)),
          elevation: 0,
          backgroundColor: const Color.fromARGB(255, 250, 249, 246),
          centerTitle: true,
          title: const Text(
            'Choose Ecxpenses Category',
            style: TextStyle(
                color: Color.fromARGB(255, 41, 45, 50),
                fontSize: 20,
                fontWeight: FontWeight.w700),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
            ),
            shrinkWrap: true,
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              return SizedBox(
                height: 80,
                width: 75,
                child: Column(
                  children: [
                    InkWell(
                        onTap: () {
                          Navigator.of(context).pop(_categories[index]);
                        },
                        child: CategoryIcon(category: _categories[index])),
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        ref
                            .watch(categoryDetailsProvider)
                            .getCategoryTitle(_categories[index]),
                        softWrap: true,
                        maxLines: 2,
                        style: const TextStyle(
                            color: Color.fromARGB(255, 41, 45, 50),
                            fontSize: 11,
                            fontWeight: FontWeight.w500),
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ));
  }
}
