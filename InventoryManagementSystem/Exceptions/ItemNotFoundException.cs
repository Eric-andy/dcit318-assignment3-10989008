using System;

namespace WarehouseSystem;

public class ItemNotFoundException : Exception
{
    public ItemNotFoundException(string message) : base(message) { }
}
