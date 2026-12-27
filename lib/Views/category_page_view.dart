import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:state_management/Providers/category_provider.dart';
import 'package:state_management/Views/Widgets/category_group_view.dart';

import '../Utils/svg_icon_strings.dart';

class CategoryPage extends ConsumerStatefulWidget {
  const CategoryPage({super.key});

  @override
  ConsumerState<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends ConsumerState<CategoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        titleSpacing: .1,
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 41, 45, 50)),
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 250, 249, 246),
        centerTitle: true,
        title: const Text(
          'Categories',
          style: TextStyle(
              color: Color.fromARGB(255, 41, 45, 50),
              fontSize: 20,
              fontWeight: FontWeight.w700),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: IconButton(
                onPressed: () {},
                icon: SvgPicture.string(
                  add_icon_string,
                  color: const Color.fromARGB(255, 41, 45, 50),
                  height: 24,
                  width: 24,
                )),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: ListView(
         padding: const EdgeInsets.only(bottom: 16),
          children: [
            CategoryGroupCard(
              group: CategoryGroup.foodshopping,
            ),
            CategoryGroupCard(
              group: CategoryGroup.transportation,
            ),
            CategoryGroupCard(
              group: CategoryGroup.health,
            ),
            CategoryGroupCard(
              group: CategoryGroup.education,
            ),
            CategoryGroupCard(
              group: CategoryGroup.bills,
            ),
            CategoryGroupCard(
              group: CategoryGroup.others,
            ),
          ],
        ),
      ),
    );
  }
}
