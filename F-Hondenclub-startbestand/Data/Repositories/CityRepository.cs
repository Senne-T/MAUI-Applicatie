using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Hondenclub.Data.Repositories
{
    public class CityRepository : BaseRepository, ICityRepository
    {
        public IEnumerable<City> GetAll()
        {
            var sql = @"SELECT * FROM City 
                        ORDER BY name";
            using IDbConnection db = new SqlConnection(ConnectionString);
            return db.Query<City>(sql);
        }
    }
}
