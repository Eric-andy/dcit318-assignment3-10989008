using System;

namespace InventorySystem;

class Program
{
    static void Main()
    {
        string filePath = "inventory.json";

        var app = new InventoryApp(filePath);

        app.SeedSampleData();
        app.SaveData();
        Console.WriteLine("Sample data saved to disk.\n");

        Console.WriteLine("Simulating new session...\n");

        var newAppSession = new InventoryApp(filePath);
        newAppSession.LoadData();
        newAppSession.PrintAllItems();
    }
}
