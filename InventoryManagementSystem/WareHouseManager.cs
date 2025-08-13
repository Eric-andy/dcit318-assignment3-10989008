using System;
using System.Collections.Generic;

namespace WarehouseSystem;

public class WareHouseManager
{
    public InventoryRepository<ElectronicItem> Electronics { get; } = new();
    public InventoryRepository<GroceryItem> Groceries { get; } = new();

    public void SeedData()
    {
        Electronics.AddItem(new ElectronicItem(1, "Laptop", 10, "Dell", 24));
        Electronics.AddItem(new ElectronicItem(2, "Smartphone", 25, "Samsung", 12));

        Groceries.AddItem(new GroceryItem(1, "Milk", 50, DateTime.Now.AddDays(10)));
        Groceries.AddItem(new GroceryItem(2, "Bread", 30, DateTime.Now.AddDays(5)));
    }

    public void PrintAllItems<T>(InventoryRepository<T> repo) where T : IInventoryItem
    {
        foreach (var item in repo.GetAllItems())
            Console.WriteLine(item);
    }

    public void IncreaseStock<T>(InventoryRepository<T> repo, int id, int quantity) where T : IInventoryItem
    {
        try
        {
            var item = repo.GetItemById(id);
            if (quantity < 0)
                throw new InvalidQuantityException("Quantity to increase cannot be negative.");

            item.Quantity += quantity;
            Console.WriteLine($"Stock updated for {item.Name}, new quantity: {item.Quantity}");
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Error updating stock: {ex.Message}");
            throw;
        }
    }

    public void RemoveItemById<T>(InventoryRepository<T> repo, int id) where T : IInventoryItem
    {
        try
        {
            repo.RemoveItem(id);
            Console.WriteLine($"Item with ID {id} removed successfully.");
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Error removing item: {ex.Message}");
            throw;
        }
    }
}
