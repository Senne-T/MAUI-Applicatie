using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Hondenclub.Data.Repositories
{
    public class PersonRepository : BaseRepository, IPersonRepository
    {
        public IEnumerable<Person> GetAll()
        {
            string sql = @"SELECT *
                           FROM Person P
                           LEFT JOIN City CI ON P.CityId = CI.Id
                           LEFT JOIN Club CL ON P.ClubId = CL.Id
                           ORDER BY Lastname, Firstname";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                List<Person> Persons = db.Query<Person, City, Club, Person>(
                    sql,
                    (person, city, club) =>
                    {
                        person.City = city;
                        person.Club = club;
                        return person;
                    },
                    splitOn: "id").ToList();
                return Persons;
            }
        }
        public bool AddPerson(Person persoon)
        {
            string sql = @"INSERT INTO Person (Firstname, Lastname, Phone, Email, ClubId, CityId)
                           VALUES (@firstname, @lastname, @phone, @email, @clubId, @cityId)";

            var parameters = new
            {
                @firstname = persoon.Firstname,
                @lastname = persoon.Lastname,
                @phone = persoon.Phone,
                @email = persoon.Email,
                @clubId = persoon.ClubId,
                @cityId = persoon.CityId
            };

            using(IDbConnection db = new SqlConnection(ConnectionString))
            {
                var affectedRows = db.Execute(sql, parameters);

                return affectedRows == 1;
            }
        }

        public bool UpdatePerson(Person persoon)
        {
            string sql = @"UPDATE Person
                           SET Firstname = @firstname,
                               Lastname = @lastname,
                               Phone = @phone,
                               Email = @email,
                               ClubId = @clubId,
                               CityId = @cityId
                           WHERE Id = @id";

            var parameters = new
            {
                @firstname = persoon.Firstname,
                @lastname = persoon.Lastname,
                @phone = persoon.Phone,
                @email = persoon.Email,
                @clubId = persoon.ClubId,
                @cityId = persoon.CityId,
                @id = persoon.Id
            };

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var affectedRows = db.Execute(sql, parameters);

                return affectedRows == 1;
            }
        }

        public bool DeletePerson(int id)
        {
            string sql = @"DELETE FROM Person
                           WHERE Id = @id";

            var parameters = new { @id = id };

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var affectedRows = db.Execute(sql, parameters);

                return affectedRows == 1;
            }
        }
    }
}
