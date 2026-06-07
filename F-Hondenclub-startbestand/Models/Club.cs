namespace Hondenclub.Models;

public class Club
{
    public int Id { get; set; }
    public string Name { get; set; }

    public List<Person> Persons { get; set; }

    public string Info
    {
        get
        {
            string result = $"{Name} ({Id})\nAantal leden: {Persons.Count}\n\nLeden:\n";

            if (Persons.Count() > 1)
            {
                foreach (Person person in Persons)
                {
                    result += $"- {person.Info}\n";
                }
            }
            else
            {
                result += $"{Name} heeft geen leden.";
            }
            return result;
        }
    }

    public override string ToString()
    {
        return Name;
    }
    public override bool Equals(object? obj)
    {
        return obj is Club club && club.Id == Id;
    }
}