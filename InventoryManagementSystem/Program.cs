using System;

namespace WarehouseSystem;

class Program
{
    static void Main()
    {
        var manager = new WareHouseManager();

        manager.SeedData();

        Console.WriteLine("--- Grocery Items ---");
        manager.PrintAllItems(manager.Groceries);

        Console.WriteLine("\n--- Electronic Items ---");
        manager.PrintAllItems(manager.Electronics);

        Console.WriteLine("\n--- Exception Demonstrations ---");

        try
        {
            var duplicate = new ElectronicItem(1, "Laptop", 5, "Dell", 24);
            manager.Electronics.AddItem(duplicate);
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Error: {ex.Message}");
        }

        try
        {
            manager.RemoveItemById(manager.Groceries, 999);
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Error: {ex.Message}");
        }

        try
        {
            manager.IncreaseStock(manager.Electronics, 1, -50);
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Error: {ex.Message}");
        }
    }
}
