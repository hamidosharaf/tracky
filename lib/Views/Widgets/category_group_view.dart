// ignore_for_file: must_be_immutable, no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:state_management/Models/expense.dart';
import 'package:state_management/Providers/category_provider.dart';
import 'package:state_management/Views/Widgets/category_icon_view.dart';
import 'package:state_management/Views/Widgets/custom_card_container_view.dart';

class CategoryGroupCard extends ConsumerWidget {
  CategoryGroup group;
  bool inChoosingCategoryPage = false;
  CategoryGroupCard({super.key, 
    required this.group,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<ExpenseCategory> _categories =
        ref.watch(categoryDetailsProvider).getGroupsCategories(group);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: CustomCardContainer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ref.watch(categoryDetailsProvider).getGroupTitle(group),
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: .2,
                  color: Color.fromARGB(255, 41, 45, 50)),
            ),
            const SizedBox(
              height: 12,
            ),
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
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
                          onTap:(){
      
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
            )
          ],
        ),
      ),
    );
  }
}
