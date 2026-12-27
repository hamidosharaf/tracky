// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:state_management/Providers/bottom_navbar_provider.dart';
import 'package:state_management/Views/add_account_page_view.dart';

import 'category_page_view.dart';
import 'home_page.dart';

class BasePage extends ConsumerStatefulWidget {
  const BasePage({super.key});

  @override
  ConsumerState<BasePage> createState() => _BasePageState();
}

class _BasePageState extends ConsumerState<BasePage> {
  final List<Widget> _pages = [
    const HomePage(),
    const HomePage(),
    const CategoryPage(),
    const AddAccountPage(),
    const HomePage()
  ];

  List<BottomNavigationBarItem> bottomNavBarItems = [
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        'assets/icons/nav bar items/home.svg',
        color: const Color(0xAA666666),
        width: 24,
        height: 24,
      ),
      activeIcon: SvgPicture.asset(
        'assets/icons/nav bar items/home.svg',
        color: const Color(0xAA00696c),
        width: 24,
        height: 24,
      ),
      label: "Home",
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        'assets/icons/nav bar items/wallet.svg',
        color: const Color(0xAA666666),
        width: 24,
        height: 24,
      ),
      activeIcon: SvgPicture.asset(
        'assets/icons/nav bar items/wallet.svg',
        color: const Color(0xAA00696c),
        width: 24,
        height: 24,
      ),
      label: "Budget",
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        'assets/icons/nav bar items/categories.svg',
        color: const Color(0xAA666666),
        width: 30,
        height: 30,
      ),
      activeIcon: SvgPicture.asset(
        'assets/icons/nav bar items/categories.svg',
        color: const Color(0xAA00696c),
        width: 30,
        height: 30,
      ),
      label: "Category",
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        'assets/icons/nav bar items/statistics.svg',
        color: const Color(0xAA666666),
        width: 24,
        height: 24,
      ),
      activeIcon: SvgPicture.asset(
        'assets/icons/nav bar items/statistics.svg',
        color: const Color(0xAA00696c),
        width: 24,
        height: 24,
      ),
      label: "Statistics",
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        'assets/icons/nav bar items/user.svg',
        color: const Color(0xAA666666),
        width: 24,
        height: 24,
      ),
      activeIcon: SvgPicture.asset(
        'assets/icons/nav bar items/user.svg',
        color: const Color(0xAA00696c),
        width: 24,
        height: 24,
      ),
      label: "Profile",
    ),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    
    int _selectedIndex = ref.watch(bottomNavBarProvider.notifier).state;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: BottomNavigationBar(
        
        selectedItemColor: const Color(0xaa00696c),
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (value) {
          setState(() {
            ref.watch(bottomNavBarProvider.notifier).update((state) => value);
          });
        },
        items: bottomNavBarItems,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: Color(0xAA00686B)),
        unselectedLabelStyle: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: Color(0xAA666666)),
      ),
      body: _pages[_selectedIndex],
    );
  }
}
