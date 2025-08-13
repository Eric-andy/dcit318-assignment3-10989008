# Create folder structure
New-Item -ItemType Directory -Force -Name "Products" | Out-Null
New-Item -ItemType Directory -Force -Name "Exceptions" | Out-Null

# Program.cs
@"
using System;

namespace WarehouseSystem

class Program
{
    static void Main()
    {
        var manager = new WareHouseManager();

        manager.SeedData();

        Console.WriteLine(\"\\n--- Grocery Items ---\");
        manager.PrintAllItems(manager.Groceries);

        Console.WriteLine(\"\\n--- Electronic Items ---\");
        manager.PrintAllItems(manager.Electronics);

        Console.WriteLine(\"\\n--- Exception Demonstrations ---\");

        try
        {
            var duplicate = new ElectronicItem(1, \"Laptop\", 5, \"Dell\", 24);
            manager.Electronics.AddItem(duplicate);
        }
        catch (Exception ex)
        {
            Console.WriteLine($\"Error: {ex.Message}\");
        }

        try
        {
            manager.RemoveItemById(manager.Groceries, 999);
        }
        catch (Exception ex)
        {
            Console.WriteLine($\"Error: {ex.Message}\");
        }

        try
        {
            manager.IncreaseStock(manager.Electronics, 1, -50);
        }
        catch (Exception ex)
        {
            Console.WriteLine($\"Error: {ex.Message}\");
        }
    }
}
"@ | Set-Content .\Program.cs

# IInventoryItem.cs
@"
namespace WarehouseSystem

public interface IInventoryItem
{
    int Id { get; }
    string Name { get; }
    int Quantity { get; set; }
}
"@ | Set-Content .\IInventoryItem.cs

# InventoryRepository.cs
@"
using System;
using System.Collections.Generic;

namespace WarehouseSystem

public class InventoryRepository<T> where T : IInventoryItem
{
    private readonly Dictionary<int, T> _items = new();

    public void AddItem(T item)
    {
        if (_items.ContainsKey(item.Id))
            throw new DuplicateItemException($""Item with ID {item.Id} already exists."");

        _items[item.Id] = item;
    }

    public T GetItemById(int id)
    {
        if (!_items.ContainsKey(id))
            throw new ItemNotFoundException($""Item with ID {id} not found."");

        return _items[id];
    }

    public void RemoveItem(int id)
    {
        if (!_items.ContainsKey(id))
            throw new ItemNotFoundException($""Item with ID {id} not found."");

        _items.Remove(id);
    }

    public List<T> GetAllItems() => new(_items.Values);

    public void UpdateQuantity(int id, int newQuantity)
    {
        if (newQuantity < 0)
            throw new InvalidQuantityException(""Quantity cannot be negative."");

        var item = GetItemById(id);
        item.Quantity = newQuantity;
    }
}
"@ | Set-Content .\InventoryRepository.cs

# Products/ElectronicItem.cs
@"
namespace WarehouseSystem

public class ElectronicItem : IInventoryItem
{
    public int Id { get; }
    public string Name { get; }
    public int Quantity { get; set; }
    public string Brand { get; }
    public int WarrantyMonths { get; }

    public ElectronicItem(int id, string name, int quantity, string brand, int warrantyMonths)
    {
        Id = id;
        Name = name;
        Quantity = quantity;
        Brand = brand;
        WarrantyMonths = warrantyMonths;
    }

    public override string ToString() =>
        $""[Electronic] ID:{Id}, Name:{Name}, Qty:{Quantity}, Brand:{Brand}, Warranty:{WarrantyMonths} months"";
}
"@ | Set-Content .\Products\ElectronicItem.cs

# Products/GroceryItem.cs
@"
using System;

namespace WarehouseSystem

public class GroceryItem : IInventoryItem
{
    public int Id { get; }
    public string Name { get; }
    public int Quantity { get; set; }
    public DateTime ExpiryDate { get; }

    public GroceryItem(int id, string name, int quantity, DateTime expiryDate)
    {
        Id = id;
        Name = name;
        Quantity = quantity;
        ExpiryDate = expiryDate;
    }

    public override string ToString() =>
        $""[Grocery] ID:{Id}, Name:{Name}, Qty:{Quantity}, Expiry:{ExpiryDate:d}"";
}
"@ | Set-Content .\Products\GroceryItem.cs

# WareHouseManager.cs
@"
using System;
using System.Collections.Generic;

namespace WarehouseSystem

public class WareHouseManager
{
    public InventoryRepository<ElectronicItem> Electronics { get; } = new();
    public InventoryRepository<GroceryItem> Groceries { get; } = new();

    public void SeedData()
    {
        Electronics.AddItem(new ElectronicItem(1, ""Laptop"", 10, ""Dell"", 24));
        Electronics.AddItem(new ElectronicItem(2, ""Smartphone"", 25, ""Samsung"", 12));

        Groceries.AddItem(new GroceryItem(1, ""Milk"", 50, DateTime.Now.AddDays(10)));
        Groceries.AddItem(new GroceryItem(2, ""Bread"", 30, DateTime.Now.AddDays(5)));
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
                throw new InvalidQuantityException(""Quantity to increase cannot be negative."");

            item.Quantity += quantity;
            Console.WriteLine($""Stock updated for {item.Name}, new quantity: {item.Quantity}"");
        }
        catch (Exception ex)
        {
            Console.WriteLine($""Error updating stock: {ex.Message}"");
            throw;
        }
    }

    public void RemoveItemById<T>(InventoryRepository<T> repo, int id) where T : IInventoryItem
    {
        try
        {
            repo.RemoveItem(id);
            Console.WriteLine($""Item with ID {id} removed successfully."");
        }
        catch (Exception ex)
        {
            Console.WriteLine($""Error removing item: {ex.Message}"");
            throw;
        }
    }
}
"@ | Set-Content .\WareHouseManager.cs

# Exceptions
@"
using System;

namespace WarehouseSystem

public class DuplicateItemException : Exception
{
    public DuplicateItemException(string message) : base(message) { }
}
"@ | Set-Content .\Exceptions\DuplicateItemException.cs

@"
using System;

namespace WarehouseSystem

public class ItemNotFoundException : Exception
{
    public ItemNotFoundException(string message) : base(message) { }
}
"@ | Set-Content .\Exceptions\ItemNotFoundException.cs

@"
using System;

namespace WarehouseSystem

public class InvalidQuantityException : Exception
{
    public InvalidQuantityException(string message) : base(message) { }
}
"@ | Set-Content .\Exceptions\InvalidQuantityException.cs

Write-Host "Warehouse inventory system files created successfully!"
