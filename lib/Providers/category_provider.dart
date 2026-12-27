import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../Models/expense.dart';

enum CategoryGroup {
  foodshopping,
  transportation,
  health,
  education,
  bills,
  others
}

class ExpenseCategoryDetails {
  CategoryGroup categoryGroup;
  String iconUrl;
  Color color;

  ExpenseCategoryDetails(
      {required this.categoryGroup,
      required this.iconUrl,
      required this.color});
}

// books , bus , carpayment , doctor , drink , elecricitybill , fees , food , garbagebill , gasbill, grocery , healthcheck , internetbill ,
// maintainance  , medicine , parking , phonebill , rent , shopping , supplies

final _details = <ExpenseCategory, ExpenseCategoryDetails>{
  ExpenseCategory.books: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.education,
      iconUrl: 'assets/icons/categories icons/books.png',
      color: const Color(0xAABEBD7F)),
  ExpenseCategory.bus: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.transportation,
      iconUrl: 'assets/icons/categories icons/bus.png',
      color: const Color(0xAA5F48D2)),
  ExpenseCategory.carpayment: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.transportation,
      iconUrl: 'assets/icons/categories icons/car payment.png',
      color: const Color(0xAA497E76)),
  ExpenseCategory.doctor: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.health,
      iconUrl: 'assets/icons/categories icons/doctor.png',
      color: const Color(0xAA2271B3)),
  ExpenseCategory.drink: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.foodshopping,
      iconUrl: 'assets/icons/categories icons/drink.png',
      color: const Color(0xAAED760E)),
  ExpenseCategory.elecricitybill: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.bills,
      iconUrl: 'assets/icons/categories icons/electricity bill.png',
      color: const Color(0xAAE1CC4F)),
  ExpenseCategory.fees: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.education,
      iconUrl: 'assets/icons/categories icons/fees.png',
      color: const Color(0xAA3AD262)),
  ExpenseCategory.food: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.foodshopping,
      iconUrl: 'assets/icons/categories icons/food.png',
      color: const Color(0xAAFFC93A)),
  ExpenseCategory.garbagebill: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.bills,
      iconUrl: 'assets/icons/categories icons/garbage bill.png',
      color: const Color(0xAA252850)),
  ExpenseCategory.gasbill: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.bills,
      iconUrl: 'assets/icons/categories icons/gas bill.png',
      color: const Color(0xAAEDA412)),
  ExpenseCategory.grocery: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.foodshopping,
      iconUrl: 'assets/icons/categories icons/grocery.png',
      color: const Color(0xAA01C105)),
  ExpenseCategory.healthcheck: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.health,
      iconUrl: 'assets/icons/categories icons/health check.png',
      color: const Color(0xAA84C3BE)),
  ExpenseCategory.internetbill: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.bills,
      iconUrl: 'assets/icons/categories icons/internet bill.png',
      color: const Color(0xAA063971)),
  ExpenseCategory.maintainance: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.transportation,
      iconUrl: 'assets/icons/categories icons/maintainance.png',
      color: const Color(0xAA332F2C)),
  ExpenseCategory.medicine: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.health,
      iconUrl: 'assets/icons/categories icons/medicine.png',
      color: const Color(0xAA3CB5E5)),
  ExpenseCategory.parking: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.transportation,
      iconUrl: 'assets/icons/categories icons/parking.png',
      color: const Color(0xAA924E7D)),
  ExpenseCategory.phonebill: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.bills,
      iconUrl: 'assets/icons/categories icons/phone bill.png',
      color: const Color(0xAA721422)),
  ExpenseCategory.rent: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.bills,
      iconUrl: 'assets/icons/categories icons/rent.png',
      color: const Color(0xAA7FB5B5)),
  ExpenseCategory.shopping: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.foodshopping,
      iconUrl: 'assets/icons/categories icons/shopping.png',
      color: const Color(0xAA287233)),
  ExpenseCategory.supplies: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.education,
      iconUrl: 'assets/icons/categories icons/supplies.png',
      color: const Color(0xAAA65E2E)),
  ExpenseCategory.teacoffee: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.foodshopping,
      iconUrl: 'assets/icons/categories icons/tea&coffee.png',
      color: const Color(0xAA634832)),
  ExpenseCategory.waterbill: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.bills,
      iconUrl: 'assets/icons/categories icons/water bill.png',
      color: const Color(0xAA3B83BD)),
  ExpenseCategory.other: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.others,
      iconUrl: 'assets/icons/categories icons/other.png',
      color: const Color(0xAA666666)),
  ExpenseCategory.income: ExpenseCategoryDetails(
      categoryGroup: CategoryGroup.others,
      iconUrl: 'assets/icons/categories icons/income.png',
      color: const Color(0xAA00696C)),
};

final _groupsTitles = <CategoryGroup, String>{
  CategoryGroup.bills: "Bills",
  CategoryGroup.education: "Education",
  CategoryGroup.foodshopping: "Food & Shopping",
  CategoryGroup.health: "Health",
  CategoryGroup.transportation: "Transportation",
  CategoryGroup.others: "Others",
};

final _categoriesTitles = <ExpenseCategory, String>{
  ExpenseCategory.books: 'Books',
  ExpenseCategory.bus: 'Bus',
  ExpenseCategory.carpayment: 'Car Payment',
  ExpenseCategory.doctor: 'Doctor',
  ExpenseCategory.drink: 'Drinck',
  ExpenseCategory.elecricitybill: 'Electricity Bill',
  ExpenseCategory.fees: 'Fees',
  ExpenseCategory.food: 'Food',
  ExpenseCategory.garbagebill: 'Garbage Bill',
  ExpenseCategory.gasbill: 'Gas Bill',
  ExpenseCategory.grocery: 'Grocery',
  ExpenseCategory.healthcheck: 'Health Check',
  ExpenseCategory.internetbill: 'Internet Bill',
  ExpenseCategory.maintainance: 'MAintainance',
  ExpenseCategory.medicine: 'Medicine',
  ExpenseCategory.parking: 'Parking',
  ExpenseCategory.phonebill: 'Phone bill',
  ExpenseCategory.rent: 'Rent',
  ExpenseCategory.shopping: 'Shopping',
  ExpenseCategory.supplies: 'Supplies',
  ExpenseCategory.teacoffee: 'Tea & Coffee',
  ExpenseCategory.waterbill: 'Water Bill',
  ExpenseCategory.other: "Other",
  
};

// this map holds the categories of each category group
final _groupsCategories = <CategoryGroup, List<ExpenseCategory>>{
  CategoryGroup.bills: [
    ExpenseCategory.phonebill,
    ExpenseCategory.waterbill,
    ExpenseCategory.elecricitybill,
    ExpenseCategory.internetbill,
    ExpenseCategory.gasbill,
    ExpenseCategory.garbagebill,
    ExpenseCategory.rent
  ],
  CategoryGroup.education: [
    ExpenseCategory.books,
    ExpenseCategory.supplies,
    ExpenseCategory.fees
  ],
  CategoryGroup.foodshopping: [
    ExpenseCategory.food,
    ExpenseCategory.teacoffee,
    ExpenseCategory.grocery,
    ExpenseCategory.shopping,
    ExpenseCategory.drink
  ],
  CategoryGroup.health: [
    ExpenseCategory.medicine,
    ExpenseCategory.doctor,
    ExpenseCategory.healthcheck
  ],
  CategoryGroup.transportation: [
    ExpenseCategory.bus,
    ExpenseCategory.carpayment,
    ExpenseCategory.maintainance,
    ExpenseCategory.parking
  ],
  CategoryGroup.others: [ExpenseCategory.other]
};

class CategoryIconDetailsNotifier extends ChangeNotifier {
  List<ExpenseCategory> get getAllCategories => _details.keys.toList().where((element) => element != ExpenseCategory.income).toList();

  ExpenseCategoryDetails getIconsDetails(ExpenseCategory expenseCategory) {
    return _details[expenseCategory]!;
  }

  String getGroupTitle(CategoryGroup group) {
    return _groupsTitles[group]!;
  }

  List<ExpenseCategory> getGroupsCategories(CategoryGroup group) {
    return _groupsCategories[group]!;
  }

  String getCategoryTitle(ExpenseCategory category) {
    return _categoriesTitles[category]!;
  }
}

final categoryDetailsProvider =
    Provider((ref) => CategoryIconDetailsNotifier());
