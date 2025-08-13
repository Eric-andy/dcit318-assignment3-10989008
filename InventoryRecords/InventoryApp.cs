using System;

namespace InventorySystem;

public class InventoryApp
{
    private readonly InventoryLogger<InventoryItem> _logger;

    public InventoryApp(string filePath)
    {
        _logger = new InventoryLogger<InventoryItem>(filePath);
    }

    public void SeedSampleData()
    {
        _logger.Add(new InventoryItem(1, "Laptop", 10, DateTime.Now));
        _logger.Add(new InventoryItem(2, "Monitor", 15, DateTime.Now));
        _logger.Add(new InventoryItem(3, "Keyboard", 25, DateTime.Now));
        _logger.Add(new InventoryItem(4, "Mouse", 30, DateTime.Now));
        _logger.Add(new InventoryItem(5, "Printer", 5, DateTime.Now));
    }

    public void SaveData() => _logger.SaveToFile();

    public void LoadData() => _logger.LoadFromFile();

    public void PrintAllItems()
    {
        foreach (var item in _logger.GetAll())
        {
            Console.WriteLine($"{item.Id}: {item.Name}, Quantity: {item.Quantity}, Added: {item.DateAdded}");
        }
    }
}
