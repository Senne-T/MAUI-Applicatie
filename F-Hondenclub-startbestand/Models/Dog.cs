namespace Hondenclub.Models;

public class Dog
{
    public int Id { get; set; }
    public string Name { get; set; }
    public int Age { get; set; }
    public int PersonId { get; set; }

    public Person Person { get; set; }
}