namespace Hondenclub.Models;

public class Person
{
    public int Id { get; set; }
    public string Firstname { get; set; }
    public string Lastname { get; set; }
    public string Phone { get; set; }
    public string Email { get; set; }
    public int ClubId { get; set; }
    public int CityId { get; set; }

    public Club Club { get; set; }
    public City City { get; set; }

    public List<Dog> Dogs { get; set; }

    public string Info
    {
        get
        {
            return $"{Lastname} {Firstname} heeft {Dogs.Count} honden.\n";
        }
    }

    public override string ToString()
    {
        return $"{Lastname} {Firstname} is aangesloten bij {Club} en woont in {City.Name}.";
    }
    public override bool Equals(object? obj)
    {
        return obj is Person person && person.Id == Id;
    }
}