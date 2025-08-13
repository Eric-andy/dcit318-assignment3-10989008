# Create folder structure
New-Item -ItemType Directory -Force -Name "Interfaces" | Out-Null

# InventoryItem.cs
@"
using System;

namespace InventorySystem

public record InventoryItem(int Id, string Name, int Quantity, DateTime DateAdded) : IInventoryEntity;
"@ | Set-Content .\InventoryItem.cs

# Interfaces/IInventoryEntity.cs
@"
namespace InventorySystem

public interface IInventoryEntity
{
    int Id { get; }
}
"@ | Set-Content .\Interfaces\IInventoryEntity.cs

# InventoryLogger.cs
@"
using System;
using System.Collections.Generic;
using System.IO;
using System.Text.Json;

namespace InventorySystem

public class InventoryLogger<T> where T : IInventoryEntity
{
    private readonly List<T> _log = new();
    private readonly string _filePath;

    public InventoryLogger(string filePath)
    {
        _filePath = filePath;
    }

    public void Add(T item) => _log.Add(item);

    public List<T> GetAll() => new(_log);

    public void SaveToFile()
    {
        try
        {
            var json = JsonSerializer.Serialize(_log, new JsonSerializerOptions { WriteIndented = true });
            File.WriteAllText(_filePath, json);
        }
        catch (Exception ex)
        {
            Console.WriteLine($""Error saving to file: {ex.Message}"");
        }
    }

    public void LoadFromFile()
    {
        try
        {
            if (!File.Exists(_filePath))
            {
                Console.WriteLine(""File not found. No data loaded."");
                return;
            }

            var json = File.ReadAllText(_filePath);
            var items = JsonSerializer.Deserialize<List<T>>(json);
            if (items is not null)
            {
                _log.Clear();
                _log.AddRange(items);
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($""Error loading from file: {ex.Message}"");
        }
    }
}
"@ | Set-Content .\InventoryLogger.cs

# InventoryApp.cs
@"
using System;

namespace InventorySystem

public class InventoryApp
{
    private readonly InventoryLogger<InventoryItem> _logger;

    public InventoryApp(string filePath)
    {
        _logger = new InventoryLogger<InventoryItem>(filePath);
    }

    public void SeedSampleData()
    {
        _logger.Add(new InventoryItem(1, ""Laptop"", 10, DateTime.Now));
        _logger.Add(new InventoryItem(2, ""Monitor"", 15, DateTime.Now));
        _logger.Add(new InventoryItem(3, ""Keyboard"", 25, DateTime.Now));
        _logger.Add(new InventoryItem(4, ""Mouse"", 30, DateTime.Now));
        _logger.Add(new InventoryItem(5, ""Printer"", 5, DateTime.Now));
    }

    public void SaveData() => _logger.SaveToFile();

    public void LoadData() => _logger.LoadFromFile();

    public void PrintAllItems()
    {
        foreach (var item in _logger.GetAll())
        {
            Console.WriteLine($""{item.Id}: {item.Name}, Quantity: {item.Quantity}, Added: {item.DateAdded}"");
        }
    }
}
"@ | Set-Content .\InventoryApp.cs

# Program.cs
@"
using System;

namespace InventorySystem

class Program
{
    static void Main()
    {
        string filePath = ""inventory.json"";

        var app = new InventoryApp(filePath);

        app.SeedSampleData();
        app.SaveData();
        Console.WriteLine(""Sample data saved to disk.\n"");

        Console.WriteLine(""Simulating new session...\n"");

        var newAppSession = new InventoryApp(filePath);
        newAppSession.LoadData();
        newAppSession.PrintAllItems();
    }
}
"@ | Set-Content .\Program.cs

Write-Host "Inventory system files created successfully!"
