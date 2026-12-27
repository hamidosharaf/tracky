

enum AccountType {bank , cash , ewallet}

class Account {

  String? name;
  double balance ;
  AccountType type ;

  Account({
    required this.balance , 
    required this.type
  }){
    name = type.name;
  }

  void increaseBalance (double amount){
    balance += amount;
  }

  void decreaseBalance (double amount){
    balance -= amount;
  }
  


}