


import 'account.dart';

enum ExpenseCategory{
  books , bus , carpayment , doctor , drink , elecricitybill , fees , food , garbagebill , gasbill, grocery , healthcheck , internetbill ,
  maintainance  , medicine , parking , phonebill , rent , shopping , supplies , teacoffee , waterbill , other , income
}
class Expense  {
  
  late String? id;
  late Account account;
  late ExpenseCategory category;
  late String title;
  late String? discreption ;
  late double amount;
  late DateTime date ;
  Expense({
    required this.title,
    this.discreption='',
    required this.amount,
    required this.category,
    required this.date,
  });
  Expense.withAccount({
    required this.account,
    required this.title,
    this.discreption='',
    required this.amount,
    required this.category,
    required this.date,
  });

  void updateCategory(Expense updated){
    category = updated.category;
  }

  void updateTitle(Expense updated){
    title = updated.title;
  }
  void updateAmount(Expense updated){
    amount = updated.amount;
  }
  void updateDate(Expense updated){
    date = updated.date;
  }
  void updateDiscreption(Expense updated){
    discreption = updated.discreption;
  }

  void setId(String id){
    this.id = id;
  }

  get getId{
    if(id != null){
      return id!;
    }
  }

}