namespace FinanceApp.Processors;

using FinanceApp.Models;
using FinanceApp.Interfaces;

public class CryptoWalletProcessor : ITransactionProcessor
{
    public void Process(Transaction transaction)
    {
        Console.WriteLine($"[Crypto Wallet] Processed {transaction.Amount:C} for {transaction.Category}");
    }
}
