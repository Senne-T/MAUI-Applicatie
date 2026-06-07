using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Hondenclub.Data.IRepositories
{
    public interface IPersonRepository
    {
        public IEnumerable<Person> GetAll();

        public bool AddPerson(Person persoon);
        public bool UpdatePerson(Person persoon);
        public bool DeletePerson(int id);
    }
}
