namespace Hondenclub.Models;

public class City
{
    public int Id { get; set; }
    public string Name { get; set; }
    public string PostalCode { get; set; }

    public override string ToString()
    {
        return $"{Name} {PostalCode}";
    }
    public override bool Equals(object? obj)
    {
        return obj is City city && city.Id == Id;
    }
}