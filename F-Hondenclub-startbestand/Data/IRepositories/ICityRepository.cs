using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Hondenclub.Data.IRepositories
{
    public interface ICityRepository
    {
        public IEnumerable<City> GetAll();
    }
}
