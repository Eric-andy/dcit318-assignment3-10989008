using FinanceApp.Models;
using FinanceApp.Processors;
using FinanceApp.Accounts;

var transactions = new List<Transaction>
{
    new Transaction(1, DateTime.Now, 200, "Groceries"),
    new Transaction(2, DateTime.Now, 150, "Utilities"),
    new Transaction(3, DateTime.Now, 50, "Entertainment")
};

// Create account with initial balance
var account = new SavingsAccount("ACC12345", 1000);

// Processors
var mobileProcessor = new MobileMoneyProcessor();
var bankProcessor = new BankTransferProcessor();
var cryptoProcessor = new CryptoWalletProcessor();

// Process and apply each transaction
mobileProcessor.Process(transactions[0]);
account.ApplyTransaction(transactions[0]);

bankProcessor.Process(transactions[1]);
account.ApplyTransaction(transactions[1]);

cryptoProcessor.Process(transactions[2]);
account.ApplyTransaction(transactions[2]);

Console.WriteLine("All transactions processed.");
