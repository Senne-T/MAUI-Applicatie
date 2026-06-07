using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Hondenclub.ViewModels
{
    public partial class MainViewModel : BaseViewModel
    {
        [ObservableProperty]
        string name, studentNumber, group;

        public MainViewModel()
        {
            Title = "Eindexamen Hondenclub";

            Name = "Senne Tegenbosch";
            StudentNumber = "r0901360";
            Group = "TTI GPR d1.1";
        }
    }
}
