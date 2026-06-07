using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Hondenclub.Data.Repositories
{
    public class ClubRepository : BaseRepository, IClubRepository
    {
        public IEnumerable<Club> GetAll()
        {
            string sql = @"SELECT *
                           FROM Club
                           ORDER BY Name";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                return db.Query<Club>(sql);
            }
        }
        
        public IEnumerable<Club> GetClubsViaName(string naam)
        {
            var sql = @"SELECT C.*, '' AS SplitCol, P.*, '' AS SplitCol, D.*
                        FROM Club C
                        LEFT JOIN Person P ON C.Id = P.ClubId
                        LEFT JOIN Dog D ON P.Id = D.PersonId
                        WHERE C.Name LIKE '%' + @naam + '%'
                        ORDER BY C.Name, P.Lastname, P.Firstname";

            var parameters = new { @naam = naam };

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var clubs = db.Query<Club, Person, Dog, Club>(
                    sql,
                    (club, person, dog) =>
                    {
                        dog.Person = person;
                        person.Club = club;
                        club.Persons = [person];
                        person.Dogs = [dog];

                        return club;
                    },
                    parameters,
                    splitOn: "SplitCol").ToList();

                var gegroepeerdeClubs = GroepeerClubs(clubs);

                return gegroepeerdeClubs.Select(c =>
                {
                    c.Persons = GroepeerPersons(c.Persons);
                    return c;
                });
            }
        }

        private static List<Club> GroepeerClubs (List<Club> clubs)
        {
            var gegroepeerd = clubs.GroupBy(c => c.Id);
            return gegroepeerd.Select(g =>
            {
                var club = g.First();
                club.Persons = g.Select(c => c.Persons.Single()).ToList();
                return club;
            }).ToList();
        }

        private static List<Person> GroepeerPersons(List<Person> persons)
        {
            var gegroepeerd = persons.GroupBy(p => p.Id);
            return gegroepeerd.Select(g =>
            {
                var person = g.First();
                person.Dogs = g.Select(p => p.Dogs.Single()).ToList();
                return person;
            }).ToList();
        }
    }
}
