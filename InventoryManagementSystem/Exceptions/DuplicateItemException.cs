using System;

namespace WarehouseSystem;

public class DuplicateItemException : Exception
{
    public DuplicateItemException(string message) : base(message) { }
}
