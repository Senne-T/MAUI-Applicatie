using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Hondenclub.ViewModels
{
    public partial class CrudViewModel : BaseViewModel
    {
        private readonly IPersonRepository _personRepository;
        private readonly ICityRepository _cityRepository;
        private readonly IClubRepository _clubRepoisotry;

        [ObservableProperty]
        ObservableCollection<Person> personen;

        [ObservableProperty]
        ObservableCollection<City> steden;

        [ObservableProperty]
        ObservableCollection<Club> clubs;

        [ObservableProperty]
        private Person selectedPersoon;

        public CrudViewModel(
            PersonRepository personRepository, 
            CityRepository cityRepository, 
            ClubRepository clubRepository)
        {
            _personRepository = personRepository;
            _cityRepository = cityRepository;
            _clubRepoisotry = clubRepository;

            Title = "Personen";

            Steden = new ObservableCollection<City>(_cityRepository.GetAll());
            Clubs = new ObservableCollection<Club>(_clubRepoisotry.GetAll());
            ClearFields();

            PersonenTonen();
        }

        private void PersonenTonen()
        {
            Personen = new ObservableCollection<Person>(_personRepository.GetAll());
        }

        [RelayCommand]
        private void PersoonToevoegen()
        {
            if (!ValidateFields())
                return;

            SelectedPersoon.CityId = SelectedPersoon.City.Id;
            SelectedPersoon.ClubId = SelectedPersoon.Club.Id;

            if (_personRepository.AddPerson(SelectedPersoon))
            {
                PersonenTonen();
                ClearFields();
                Shell.Current.DisplayAlert("Success", "Person added", "OK");
            }
            else
            {
                Shell.Current.DisplayAlert("Error", "Person not added", "OK");
            }
        }

        [RelayCommand]
        private void PersoonAanpassen()
        {
            if (!ValidateFields())
                return;

            SelectedPersoon.CityId = SelectedPersoon.City.Id;
            SelectedPersoon.ClubId = SelectedPersoon.Club.Id;

            if (_personRepository.UpdatePerson(SelectedPersoon))
            {
                PersonenTonen();
                ClearFields();
                Shell.Current.DisplayAlert("Success", "Person updated", "OK");
            }
            else
            {
                Shell.Current.DisplayAlert("Error", "Person not updated", "OK");
            }
        }

        [RelayCommand]
        private void PersoonVerwijderen()
        {
            if (_personRepository.DeletePerson(SelectedPersoon.Id))
            {
                PersonenTonen();
                ClearFields();
                Shell.Current.DisplayAlert("Success", "Person deleted", "OK");
            }
            else
            {
                Shell.Current.DisplayAlert("Error", "Person not deleted", "OK");
            }
        }

        [RelayCommand]
        private void ClearFields()
        {
            SelectedPersoon = new Person();
        }

        private bool ValidateFields()
        {
            var errorMessage = string.Empty;
            if (SelectedPersoon.City == null)
                errorMessage += "City is required\n";
            if (SelectedPersoon.Club == null)
                errorMessage += "Club is required\n";
            if (string.IsNullOrWhiteSpace(errorMessage))
                return true;
            else
            {
                Shell.Current.DisplayAlert("Error", errorMessage, "OK");
                return false;
            }
        }
    }
}
