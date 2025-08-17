//Q5
abstract class BankAccount {
  void deposit(double amount);

  void withdraw(double amount);

  void interestCalculation(double balance);
}

class SavingsAccount extends BankAccount {
  double balance = 3000;

  @override
  void deposit(double amount) {
    {
      balance = balance + amount;
      print('account balance after deposit $amount =$balance');
    }
  }

  @override
  void withdraw(double amount) {
    if (balance >= amount) {
      balance = balance - amount;
      print('account balance after withdraw$amount =$balance');
    } else
      print('sorry! money in your account not enough');
  }

  @override
  void interestCalculation(double balance) {
    double interest = balance * 0.10;
    balance = balance + interest;
    print('balance after interest $interest =$balance');
  }
}

class CurrentAccount extends BankAccount {
  double balance = 3000;
  @override
  void deposit(double amount) {
    {
      balance = balance + amount;
      print('account balance after deposit $amount =$balance');
    }
  }

  @override
  void withdraw(double amount) {
    if (balance >= amount) {
      balance = balance - amount;
      print('account balance after withdraw =$balance');
    } else
      print('sorry! money in your account not enough');
  }

  @override
  void interestCalculation(double balance) {
    print('this type of account is not interested for this type');
  }
}

void main() {
  SavingsAccount savingsAccount = SavingsAccount();
  CurrentAccount currentAccount = CurrentAccount();
  currentAccount.deposit(200);
  savingsAccount.withdraw(300);
}
