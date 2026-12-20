#include <iostream>
#include <string>
#include <cmath>

using namespace std;

class BankAccount{
private:
    int AccountNumber;
    string Name;
    double Balance;
public:
    BankAccount(int AccNo, string Owner, double Money){
        AccountNumber = AccNo;
        Name = Owner;
        Balance = Money;
    }
    void Deposit(double amount){
        if (!(amount >= 0)){
            cout << Name << ": Invalid deposit amount." << endl;
            return;
        }
        Balance += amount;
    }
    void Withdraw(double amount){
        if (!(amount >= 0)){
            cout << Name << ": Invalid withdrawal amount." << endl;
            return;
        }
        if (amount > Balance){
            cout << Name << ": Insufficient balance." << endl;
            return;
        }
        Balance -= amount;
    }
    void DisplayAccountDetails(){
        cout << Name << "'s Final Account Details: " << endl;
        cout << "Account Number: " << AccountNumber << endl;
        cout << "Account Holder's Name: " << Name << endl;
        cout << "Balance: $" << Balance << endl;
        cout << "" << endl;
    }
    void Transfer(BankAccount& toAccount, double amount){
        if (!(amount >= 0)){
            cout << Name << ": Invalid transfer amount." << endl;
            return;
        }
        if (amount > Balance){
            cout << Name << ": Insufficient balance." << endl;
            return;
        }
        Balance -= amount;
        toAccount.Balance += amount;
    }
    void CalculateInterest(int years){
        Balance = Balance*pow(1.03, years);
        cout<< Name<<"'s Final Account Details: " << endl;
        cout<< "Account Number: " << AccountNumber << endl;
        cout<< "Account Holder's Name: " << Name << endl;
        cout<< "Balance: $" << Balance << endl;
        cout<< "" << endl;
    }
};

int main(){
    BankAccount Alice = BankAccount(12345, "Alice", 1000);
    BankAccount Bob = BankAccount(54321,"Bob", 500);
    Alice.Deposit(200);
    Bob.Withdraw(100);
    Alice.DisplayAccountDetails();
    Bob.DisplayAccountDetails();
    Alice.Transfer(Bob, 300);
    
    cout << "After 5 years of interest: " << endl;
    Alice.CalculateInterest(5);
    Bob.CalculateInterest(5);
    
    return 0;
}
