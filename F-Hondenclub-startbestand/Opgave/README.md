# F- Hondenclub

Vul in het MainPageViewModel je gegevens aan: naam, r-nummer en klasgroep.

## Vooraleer je start
De opgave is opgebouwd uit verschillende delen:
- Setup
- Bestudeer starterscode
- Deel 1 - Clubs tonen
- Deel 2 - Club details tonen
- Deel 3 - Personen managen
- Screenshots

Het is aangeraden om de opgave eerst volledig door te nemen en de screenshots te bekijken om een goede indruk te krijgen van wat er verwacht wordt.

## Setup
### Database
- Voer het bestand `hondenclub_data.sql` uit om de database aan te maken. Lukt dit niet, vraag dan even je docent om mee te kijken.
  - Dit bestand zal de database aanmaken die nodig is voor deze opdracht
  - Het bestand bevat ook data die je kunt gebruiken om de applicatie te testen

Hieronder vind je het ERD dat bij de database hoort:

![ERD](erd.png)
  
### Modellen
Maak modellen aan voor de tabellen in de database:
- `Club.cs`
- `Person.cs`
- `Dog.cs`
- `City.cs`

Voeg in deze modellen de nodige properties, navigatie properties, `ToString` en `Equals` methodes toe. Zie hieronder voor extra uitleg.

#### Person
- De `ToString` methode van de persoon moet de volledige naam van de persoon teruggeven, de club waarvan de persoon lid is en de stad waarin de persoon woont.
- Twee personen zijn gelijk aan elkaar als hun `Id` gelijk is.
- Voeg naast de nodige (database)properties en navigatieproperties ook een `string Info` property toe
  - Deze property geeft een string terug met daarin de familienaam en voornaam van de persoon alsook het aantal honden dat de persoon heeft. Hieronder een voorbeeld:
    ```
    Janssens Jan heeft 2 honden.
    ```

#### Club
- De `ToString` methode van de club moet de naam van de club teruggeven.
- Twee clubs zijn gelijk aan elkaar als hun `Id` gelijk is.
- Voeg naast de nodige (database)properties en navigatieproperties ook een `string Info` property toe
  - Deze property geeft een string terug met daarin de naam van de club en de id. Daarnaast geeft het ook het aantal leden van de club terug. Voor elk lid wordt de familienaam en voornaam getoond alsook het aantal honden dat de persoon heeft. Hieronder een voorbeeld:
    ```
    Hondenclub De Trouwe Honden (1)
    Aantal leden: 2

    Leden:
    - Janssens Jan heeft 2 hoonden.
    - Peeters Piet heeft 1 honden
    - ...
    ```
#### City
- De `ToString` methode van de stad moet de naam van de stad en de postcode teruggeven.
- Twee steden zijn gelijk aan elkaar als hun `Id` gelijk is.

## Bestudeer starterscode
Bestudeer de starterscode.
- Alle repositories zijn reeds aangemaakt.
- Alle views zijn reeds aangemaakt.
- Alle viewmodels zijn reeds aangemaakt.
- De registratie in het MauiProgram is reeds gebeurd.
- Er zijn enkele queries reeds voorzien in de repositories.

## Deel 1 - Clubs tonen
Zorg dat op de `ClubPage` een overzicht getoond wordt van alle clubs na het klikken op de knop `CLubs ophalen`. De clubs worden getoond in de collectionview. Wanneer er in het invulveld een clubnaam wordt ingegeven en op de knop `Zoeken` wordt geklikt, worden enkel de clubs getoond die de ingegeven clubnaam bevatten. Wanneer het invuld leeg is, worden alle clubs getoond (screenshot 1 en 2).

Voorzie hiervoor het volgende:
- Correcte code in de betreffende repositories
- Correcte code in het betreffende viewmodel
- Correcte code en bindings in de betreffende view

## Deel 2 - Club details tonen
Wanneer in de lijst van clubs een club geselecteerd wordt, worden de details van de club getoond aan de rechterkant van de pagina. Toon hier alles wat de `Info` property van de club teruggeeft (screenshot 3).

Voorzie hiervoor het volgende:
- Correcte code in het betreffende viewmodel
- Correcte code en bindings in de betreffende view

## Deel 3 - Personen managen
### Deel 3.1 - Personen tonen
Zorg dat op de `CrudPage` een overzicht wordt getoond van alle personen bij het opstarten van het scherm. Voor elke persoon wordt de `ToString` methode getoond (screenshot 4).

Zorg er voor dat de pickers (dropdown) worden opgevuld met clubs en cities (screenshot 5).

Voorzie hiervoor het volgende:
- Correcte code in de betreffende repositories
- Correcte code in het betreffende viewmodel
- Correcte code en bindings in de betreffende view

### Deel 3.2 - Persoon toevoegen
Aan de rechterkant van het scherm zijn alle velden voorzien om een persoon toe te voegen. Wanneer er op de knop `Add person` wordt geklikt, wordt de persoon toegevoegd aan de database.

Indien het toevoegen mislukt, wordt er een foutmelding getoond. Indien het toevoegen gelukt is, wordt er een melding getoond, de velden leeggemaakt en de lijst van personen gerefreshed.

### Deel 3.3 - Persoon aanpassen
Wanneer een persoon geselecteerd wordt in de lijst van personen, worden alle velden ingevuld met de gegevens van de persoon. Wanneer de gegevens aangepast worden en er op de knop `Update person` wordt geklikt, worden de gegevens van de persoon aangepast in de database en wordt de lijst van personen geüpdatet.

Indien het aanpassen gelukt is, wordt er een melding getoond, worden de velden leeggemaakt en wordt de lijst van personen gerefreshed. Indien het aanpassen mislukt, wordt er een foutmelding getoond.

### Deel 3.4 - Persoon verwijderen
Wanneer een persoon geselecteerd wordt in de lijst van personen, kan deze persoon verwijderd worden door op de knop `Delete person` te klikken.Verwijderen gebeurt op basis van de `Id` van de persoon.

Indien het verwijderen mislukt, wordt er een foutmelding getoond. Indien het verwijderen gelukt is, wordt er een melding getoond en wordt de lijst van personen gerefreshed.

Voorzie voor deel 3.2, 3.3 en 3.4 het volgende:
- Correcte code in de betreffende repositories
- Correcte code in het betreffende viewmodel
- Correcte code en bindings in de betreffende view

## Screenshots

Overzicht van alle clubs na het ophalen.

![Clubs](screenshot-1.png)

Overzicht van alle clubs na het ophalen met een filter.

![Clubs met filter](screenshot-2.png)

Overzicht van de details van een club na het klikken op een club in de lijst

![Club details](screenshot-3.png)

Overzicht van alle personen op de editeerpagina

![Personen](screenshot-4.png)

Overzicht van de ingevulde picker

![Picker](screenshot-5.png)