using System;

namespace WarehouseSystem;

public class InvalidQuantityException : Exception
{
    public InvalidQuantityException(string message) : base(message) { }
}
