using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Hondenclub.Data.IRepositories
{
    public interface IClubRepository
    {
        public IEnumerable<Club> GetAll();
        public IEnumerable<Club> GetClubsViaName(string naam);
    }
}
