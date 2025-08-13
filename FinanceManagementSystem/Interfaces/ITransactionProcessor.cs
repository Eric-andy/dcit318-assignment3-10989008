namespace FinanceApp.Interfaces;

using FinanceApp.Models;

public interface ITransactionProcessor
{
    void Process(Transaction transaction);
}
