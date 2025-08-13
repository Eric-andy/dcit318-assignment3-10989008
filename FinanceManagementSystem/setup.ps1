# Create folder structure
New-Item -ItemType Directory -Force -Name "Models"
New-Item -ItemType Directory -Force -Name "Interfaces"
New-Item -ItemType Directory -Force -Name "Processors"
New-Item -ItemType Directory -Force -Name "Accounts"

# Create Transaction record
@"
namespace FinanceApp.Models;

public record Transaction(
    int Id,
    DateTime Date,
    decimal Amount,
    string Category
);
"@ | Set-Content .\Models\Transaction.cs

# Create ITransactionProcessor interface
@"
namespace FinanceApp.Interfaces;

using FinanceApp.Models;

public interface ITransactionProcessor
{
    void Process(Transaction transaction);
}
"@ | Set-Content .\Interfaces\ITransactionProcessor.cs

# Create BankTransferProcessor
@"
namespace FinanceApp.Processors;

using FinanceApp.Models;
using FinanceApp.Interfaces;

public class BankTransferProcessor : ITransactionProcessor
{
    public void Process(Transaction transaction)
    {
        Console.WriteLine($""[Bank Transfer] Processed {transaction.Amount:C} for {transaction.Category}"");
    }
}
"@ | Set-Content .\Processors\BankTransferProcessor.cs

# Create MobileMoneyProcessor
@"
namespace FinanceApp.Processors;

using FinanceApp.Models;
using FinanceApp.Interfaces;

public class MobileMoneyProcessor : ITransactionProcessor
{
    public void Process(Transaction transaction)
    {
        Console.WriteLine($""[Mobile Money] Processed {transaction.Amount:C} for {transaction.Category}"");
    }
}
"@ | Set-Content .\Processors\MobileMoneyProcessor.cs

# Create CryptoWalletProcessor
@"
namespace FinanceApp.Processors;

using FinanceApp.Models;
using FinanceApp.Interfaces;

public class CryptoWalletProcessor : ITransactionProcessor
{
    public void Process(Transaction transaction)
    {
        Console.WriteLine($""[Crypto Wallet] Processed {transaction.Amount:C} for {transaction.Category}"");
    }
}
"@ | Set-Content .\Processors\CryptoWalletProcessor.cs

# Create Account base class
@"
namespace FinanceApp.Accounts;

using FinanceApp.Models;

public class Account
{
    public string AccountNumber { get; }
    public decimal Balance { get; protected set; }

    public Account(string accountNumber, decimal initialBalance)
    {
        AccountNumber = accountNumber;
        Balance = initialBalance;
    }

    // Virtual so it can be overridden
    public virtual void ApplyTransaction(Transaction transaction)
    {
        Balance -= transaction.Amount;
    }
}
"@ | Set-Content .\Accounts\Account.cs

# Create SavingsAccount sealed class
@"
namespace FinanceApp.Accounts;

using FinanceApp.Models;

public sealed class SavingsAccount : Account
{
    public SavingsAccount(string accountNumber, decimal initialBalance)
        : base(accountNumber, initialBalance) { }

    public override void ApplyTransaction(Transaction transaction)
    {
        if (transaction.Amount > Balance)
        {
            Console.WriteLine(""Insufficient funds"");
            return;
        }

        Balance -= transaction.Amount;
        Console.WriteLine($""Transaction applied. New balance: {Balance:C}"");
    }
}
"@ | Set-Content .\Accounts\SavingsAccount.cs

# Create Program.cs (app entry point)
@"
using FinanceApp.Models;
using FinanceApp.Processors;
using FinanceApp.Accounts;

var transactions = new List<Transaction>
{
    new Transaction(1, DateTime.Now, 200, ""Groceries""),
    new Transaction(2, DateTime.Now, 150, ""Utilities""),
    new Transaction(3, DateTime.Now, 50, ""Entertainment"")
};

// Create account with initial balance
var account = new SavingsAccount(""ACC12345"", 1000);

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

Console.WriteLine(""All transactions processed."");
"@ | Set-Content .\Program.cs
