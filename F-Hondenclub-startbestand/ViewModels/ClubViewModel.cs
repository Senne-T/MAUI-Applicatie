using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Hondenclub.ViewModels
{
    public partial class ClubViewModel : BaseViewModel
    {
        private readonly IClubRepository _clubsRepository;

        [ObservableProperty]
        ObservableCollection<Club> clubs;

        [ObservableProperty]
        private string naam;

        [ObservableProperty]
        private Club selectedClub;

        public ClubViewModel(ClubRepository clubRepository)
        {
            _clubsRepository = clubRepository;

            Title = "Clubs";
            Naam = "";
        }

        [RelayCommand]
        private void OphalenClubs()
        {
            Clubs = new ObservableCollection<Club>(_clubsRepository.GetClubsViaName(Naam));
        }
    }
}
