IF NOT EXISTS(SELECT *
FROM sys.databases
WHERE name = 'Dogclub')
BEGIN
    CREATE DATABASE [Dogclub]
END

GO
USE [Dogclub]
GO

SET NOCOUNT ON;
GO

DROP TABLE IF EXISTS [Dog]
DROP TABLE IF EXISTS [Person]
DROP TABLE IF EXISTS [City]
DROP TABLE IF EXISTS [Club]
GO

CREATE TABLE [Club]
(
    [id] integer IDENTITY(1,1) PRIMARY KEY,
    [name] nvarchar(255)
)
GO

CREATE TABLE [Person]
(
    [id] integer IDENTITY(1,1) PRIMARY KEY,
    [firstname] nvarchar(255),
    [lastname] nvarchar(255),
    [phone] nvarchar(255),
    [email] nvarchar(255),
    [clubId] integer,
    [cityId] integer
)
GO

CREATE TABLE [Dog]
(
    [id] integer IDENTITY(1,1) PRIMARY KEY,
    [name] nvarchar(255),
    [age] integer,
    [personId] integer
)
GO

CREATE TABLE [City]
(
    [id] integer IDENTITY(1,1) PRIMARY KEY,
    [name] nvarchar(255),
    [postalCode] nvarchar(255)
)
GO

ALTER TABLE [Person] ADD CONSTRAINT [club_persons] FOREIGN KEY ([clubId]) REFERENCES [Club] ([id])
GO

ALTER TABLE [Dog] ADD CONSTRAINT [person_dogs] FOREIGN KEY ([personId]) REFERENCES [Person] ([id])
GO

ALTER TABLE [Person] ADD CONSTRAINT [city_persons] FOREIGN KEY ([cityId]) REFERENCES [City] ([id])
GO

-- Insert some clubs
insert into Club
    (name)
values
    ('Bergnaum-Skiles');
insert into Club
    (name)
values
    ('Wunsch-Kunde');
insert into Club
    (name)
values
    ('Gislason and Sons');
insert into Club
    (name)
values
    ('Daniel-Kuhlman');
insert into Club
    (name)
values
    ('Kemmer LLC');
insert into Club
    (name)
values
    ('Braun-Reichel');
insert into Club
    (name)
values
    ('Prohaska, Yundt and Botsford');
insert into Club
    (name)
values
    ('Anderson-Conroy');
insert into Club
    (name)
values
    ('Walsh, Gleason and Williamson');
insert into Club
    (name)
values
    ('Murazik, Kuvalis and Champlin');
insert into Club
    (name)
values
    ('Bauch-Maggio');
insert into Club
    (name)
values
    ('Spencer and Sons');
insert into Club
    (name)
values
    ('Crooks, O''Conner and Brown');
insert into Club
    (name)
values
    ('Okuneva-Weimann');
insert into Club
    (name)
values
    ('Conn-Stehr');
insert into Club
    (name)
values
    ('Upton, Ziemann and Rippin');
insert into Club
    (name)
values
    ('Walsh-Champlin');
insert into Club
    (name)
values
    ('Schuppe, Cremin and Keeling');
insert into Club
    (name)
values
    ('Lowe-Terry');
insert into Club
    (name)
values
    ('Ruecker Inc');
insert into Club
    (name)
values
    ('Boehm, Schaefer and Effertz');
insert into Club
    (name)
values
    ('Donnelly-Powlowski');
insert into Club
    (name)
values
    ('Hand, Kulas and Kautzer');
insert into Club
    (name)
values
    ('Green-Lehner');
insert into Club
    (name)
values
    ('Koepp, Kerluke and Walker');
insert into Club
    (name)
values
    ('Botsford Group');
insert into Club
    (name)
values
    ('Johnson-Feil');
insert into Club
    (name)
values
    ('Williamson-Sawayn');
insert into Club
    (name)
values
    ('Mayer, DuBuque and Powlowski');
insert into Club
    (name)
values
    ('Brown, Cummings and Hermann');

-- Insert some cities
insert into City
    (name, postalCode)
values
    ('Rybache', null);
insert into City
    (name, postalCode)
values
    ('Feteira Grande', '9630-305');
insert into City
    (name, postalCode)
values
    ('Petrovo-Dal’neye', '143422');
insert into City
    (name, postalCode)
values
    ('Okayama-shi', '709-0844');
insert into City
    (name, postalCode)
values
    ('Montor Timur', null);
insert into City
    (name, postalCode)
values
    ('Pokhvistnevo', '446490');
insert into City
    (name, postalCode)
values
    ('Pernå', '63530');
insert into City
    (name, postalCode)
values
    ('Alejal', '9205');
insert into City
    (name, postalCode)
values
    ('Atães', '4800-230');
insert into City
    (name, postalCode)
values
    ('Teófilo Otoni', '39800-000');
insert into City
    (name, postalCode)
values
    ('Springfield', '65810');
insert into City
    (name, postalCode)
values
    ('Sergeyevka', '142516');
insert into City
    (name, postalCode)
values
    ('Srostki', '659375');
insert into City
    (name, postalCode)
values
    ('Jiangjia', null);
insert into City
    (name, postalCode)
values
    ('Cabatuan', '5031');
insert into City
    (name, postalCode)
values
    ('Burgersdorp', '9744');
insert into City
    (name, postalCode)
values
    ('Masku', '21251');
insert into City
    (name, postalCode)
values
    ('Innoshima', '794-2550');
insert into City
    (name, postalCode)
values
    ('Hanyin Chengguanzhen', null);
insert into City
    (name, postalCode)
values
    ('San Roque', '6415');
insert into City
    (name, postalCode)
values
    ('Borlänge', '781 81');
insert into City
    (name, postalCode)
values
    ('Langue', null);
insert into City
    (name, postalCode)
values
    ('Jbaïl', null);
insert into City
    (name, postalCode)
values
    ('Innisfil', 'L9S');
insert into City
    (name, postalCode)
values
    ('Fukiage-fujimi', '369-0137');
insert into City
    (name, postalCode)
values
    ('Frederiksberg', '1812');
insert into City
    (name, postalCode)
values
    ('Niaojin', null);
insert into City
    (name, postalCode)
values
    ('Ålesund', '6015');
insert into City
    (name, postalCode)
values
    ('Medzhibozh', null);
insert into City
    (name, postalCode)
values
    ('Bilovods''k', null);
insert into City
    (name, postalCode)
values
    ('Sainte-Anne-de-Bellevue', 'H9X');
insert into City
    (name, postalCode)
values
    ('Alor Setar', '05460');
insert into City
    (name, postalCode)
values
    ('San Juan', '6227');
insert into City
    (name, postalCode)
values
    ('Xinchengzi', null);
insert into City
    (name, postalCode)
values
    ('Kenamoen', null);
insert into City
    (name, postalCode)
values
    ('Amarillo', '79105');
insert into City
    (name, postalCode)
values
    ('Fukui-shi', '919-0486');
insert into City
    (name, postalCode)
values
    ('Pueblo Nuevo', '233009');
insert into City
    (name, postalCode)
values
    ('Banga', '9511');
insert into City
    (name, postalCode)
values
    ('Matsushima', '981-0213');
insert into City
    (name, postalCode)
values
    ('Nový Bor', '473 01');
insert into City
    (name, postalCode)
values
    ('Morocelí', null);
insert into City
    (name, postalCode)
values
    ('Pindangan Centro', '8603');
insert into City
    (name, postalCode)
values
    ('Hairag', null);
insert into City
    (name, postalCode)
values
    ('Skała', '32-043');
insert into City
    (name, postalCode)
values
    ('Tuusula', '04380');
insert into City
    (name, postalCode)
values
    ('Berat', null);
insert into City
    (name, postalCode)
values
    ('Lusambo', null);
insert into City
    (name, postalCode)
values
    ('Eloúnda', null);
insert into City
    (name, postalCode)
values
    ('Yalukou', null);

-- Insert some persons
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Marie-hélène', 'Margetson', '3075528773', 'bmargetson0@oakley.com', 29, 19);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Salomé', 'Jendricke', '3112922901', 'djendricke1@miibeian.gov.cn', 26, 28);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Loïca', 'Dochon', '6838864162', 'kdochon2@behance.net', 25, 19);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Marie-françoise', 'Skally', '7535608245', 'tskally3@photobucket.com', 30, 24);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Eloïse', 'Licciardiello', '9775511163', 'alicciardiello4@example.com', 21, 27);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Marie-noël', 'Duffree', '2142548048', 'sduffree5@si.edu', 17, 18);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Hélène', 'Pridie', '2832897972', 'lpridie6@bluehost.com', 24, 34);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Lauréna', 'Nisard', '5063360686', 'dnisard7@newsvine.com', 18, 23);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Yénora', 'Tipple', '7301721409', 'ktipple8@uol.com.br', 9, 22);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Alizée', 'Trayes', '5484754571', 'mtrayes9@wufoo.com', 2, 11);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Nuó', 'Hyam', '9701159694', 'dhyama@wikimedia.org', 29, 24);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maéna', 'Ismail', '7101657676', 'rismailb@squarespace.com', 25, 45);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Garçon', 'Wickes', '9701019549', 'swickesc@bloglovin.com', 5, 10);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Pénélope', 'Causon', '7826311615', 'mcausond@delicious.com', 3, 28);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Réjane', 'Broomhead', '7319682179', 'ebroomheade@nytimes.com', 27, 29);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Lài', 'Llywarch', '6486870308', 'hllywarchf@purevolume.com', 17, 27);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mélanie', 'Bodsworth', '7527962096', 'bbodsworthg@boston.com', 4, 48);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Personnalisée', 'Gemnett', '3371996776', 'rgemnetth@bizjournals.com', 30, 14);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Edmée', 'Paquet', '8282008630', 'jpaqueti@engadget.com', 23, 11);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Bérénice', 'Burstow', '4192281920', 'mburstowj@issuu.com', 25, 42);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Cloé', 'Kelner', '7062186109', 'lkelnerk@google.co.uk', 10, 2);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Ophélie', 'Wimp', '2994479320', 'awimpl@bluehost.com', 16, 44);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Gaëlle', 'Canfer', '8483844018', 'kcanferm@java.com', 1, 38);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Françoise', 'Filipiak', '7062629252', 'ffilipiakn@cloudflare.com', 13, 3);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Håkan', 'Leynagh', '7413799779', 'dleynagho@bluehost.com', 11, 42);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Åke', 'Shipperbottom', '4843462397', 'kshipperbottomp@cisco.com', 5, 41);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Loïs', 'Feeney', '3223027059', 'cfeeneyq@arizona.edu', 20, 10);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Magdalène', 'Beardsdale', '6846029181', 'gbeardsdaler@storify.com', 13, 4);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Dù', 'Larenson', '4096164761', 'nlarensons@yellowpages.com', 14, 10);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Gaétane', 'McVicker', '4963849563', 'tmcvickert@seesaa.net', 30, 6);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mélys', 'Kassidy', '4498455587', 'mkassidyu@wiley.com', 16, 15);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maëlyss', 'Fluck', '9434354904', 'afluckv@trellian.com', 10, 4);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mélodie', 'Primo', '4151422550', 'aprimow@ibm.com', 22, 27);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Aimée', 'Hordell', '3539362767', 'chordellx@pbs.org', 3, 34);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Cléopatre', 'Foreman', '9775913376', 'aforemany@privacy.gov.au', 13, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Cléa', 'McAless', '4634390431', 'bmcalessz@multiply.com', 23, 9);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Michèle', 'Sackett', '6375627119', 'dsackett10@cnet.com', 23, 2);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Léonore', 'Hegden', '2622538943', 'shegden11@pinterest.com', 7, 19);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Thérèsa', 'Seppey', '3015455568', 'dseppey12@mit.edu', 2, 2);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mylène', 'Oene', '8059143114', 'qoene13@webs.com', 1, 8);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Loïca', 'Rimour', '9117858188', 'lrimour14@miibeian.gov.cn', 2, 18);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Léone', 'Kewzick', '4158481557', 'pkewzick15@webeden.co.uk', 24, 5);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Pélagie', 'Webber', '4337489839', 'awebber16@timesonline.co.uk', 3, 28);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Cléa', 'Libbie', '7935380536', 'clibbie17@bluehost.com', 17, 43);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maïlys', 'Howard', '7186133745', 'rhoward18@thetimes.co.uk', 15, 20);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Uò', 'Bristo', '6084885337', 'gbristo19@shinystat.com', 23, 23);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Yénora', 'Sherwyn', '8717107866', 'gsherwyn1a@mozilla.org', 18, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Sélène', 'Veeler', '5741150137', 'bveeler1b@japanpost.jp', 30, 8);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Judicaël', 'Bracken', '3253486214', 'abracken1c@e-recht24.de', 5, 13);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Geneviève', 'Matt', '9595075725', 'cmatt1d@google.ru', 2, 32);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Naéva', 'Lebbon', '3829747952', 'llebbon1e@yahoo.co.jp', 12, 33);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Naëlle', 'Yushin', '1902869101', 'eyushin1f@hp.com', 18, 17);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Personnalisée', 'Fookes', '4392983064', 'jfookes1g@sogou.com', 21, 48);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Noëlla', 'Youngman', '1725593613', 'gyoungman1h@oakley.com', 16, 15);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Eugénie', 'Hadgkiss', '4614215690', 'ehadgkiss1i@nature.com', 15, 33);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Aí', 'Goodlad', '8558395286', 'rgoodlad1j@foxnews.com', 5, 16);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Judicaël', 'Picardo', '7871231064', 'lpicardo1k@ehow.com', 25, 30);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Géraldine', 'Kitchingman', '5076954779', 'fkitchingman1l@1688.com', 30, 7);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Åke', 'Arne', '2878959526', 'tarne1m@engadget.com', 28, 22);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Intéressant', 'Emett', '4354513688', 'bemett1n@blogtalkradio.com', 24, 11);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Tú', 'Athey', '9198909691', 'pathey1o@tinypic.com', 30, 44);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Camélia', 'Tippler', '3221415229', 'ltippler1p@slate.com', 19, 44);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Estée', 'Bresnahan', '5301408968', 'cbresnahan1q@nydailynews.com', 2, 34);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Valérie', 'Yakovlev', '3725732631', 'myakovlev1r@g.co', 10, 31);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Aloïs', 'Sweet', '3349432189', 'ssweet1s@last.fm', 9, 30);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Geneviève', 'Wisdish', '2531434880', 'swisdish1t@usda.gov', 25, 15);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Gwenaëlle', 'Norvell', '3129241196', 'rnorvell1u@hibu.com', 13, 4);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Intéressant', 'Middlemiss', '2833477962', 'smiddlemiss1v@ameblo.jp', 1, 34);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Valérie', 'Rowbrey', '1005123631', 'growbrey1w@howstuffworks.com', 8, 24);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maëlle', 'Sperring', '2949582891', 'csperring1x@reuters.com', 11, 21);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Illustrée', 'Jahncke', '5908845962', 'gjahncke1y@vinaora.com', 10, 20);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maëlla', 'Napier', '4523864451', 'tnapier1z@cocolog-nifty.com', 22, 25);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mårten', 'Hockell', '7233300627', 'ehockell20@quantcast.com', 1, 26);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Solène', 'Brandli', '9489256273', 'pbrandli21@cafepress.com', 10, 37);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Aurélie', 'Alliband', '4806516360', 'kalliband22@illinois.edu', 27, 48);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Léonie', 'Hanscomb', '9643899393', 'hhanscomb23@alibaba.com', 4, 13);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Ophélie', 'Idenden', '8603045262', 'pidenden24@cnn.com', 2, 24);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Ophélie', 'Crack', '6789921211', 'acrack25@ox.ac.uk', 18, 38);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Intéressant', 'Frizell', '9064391596', 'sfrizell26@amazon.de', 1, 25);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Léa', 'Mower', '8989559542', 'imower27@symantec.com', 6, 17);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Noëlla', 'Walczak', '3286320472', 'awalczak28@tinypic.com', 2, 8);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Yóu', 'Dron', '7619137917', 'adron29@biblegateway.com', 23, 49);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Gisèle', 'Dibnah', '9077988785', 'mdibnah2a@marketwatch.com', 23, 5);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Anaé', 'Kelinge', '3313146685', 'hkelinge2b@flavors.me', 3, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mélodie', 'Farge', '5135261289', 'sfarge2c@cisco.com', 14, 46);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Bérangère', 'Noell', '9092319650', 'inoell2d@360.cn', 8, 36);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Félicie', 'Ablitt', '4814627806', 'tablitt2e@drupal.org', 18, 36);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Andréa', 'Gorham', '8816165961', 'cgorham2f@people.com.cn', 9, 27);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Björn', 'Tigner', '2885137345', 'itigner2g@google.ca', 23, 26);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Aí', 'Methingam', '5703610293', 'lmethingam2h@geocities.com', 16, 38);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Méng', 'Seabert', '3504290550', 'fseabert2i@addthis.com', 2, 32);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Lauréna', 'Hadley', '1356872664', 'phadley2j@facebook.com', 25, 38);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Irène', 'Rivelin', '2214746509', 'grivelin2k@lulu.com', 24, 32);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Dà', 'Westby', '9937783246', 'gwestby2l@trellian.com', 18, 1);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Bérénice', 'Heball', '7552878518', 'fheball2m@amazon.de', 19, 47);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Solène', 'Brisset', '8064073036', 'mbrisset2n@aol.com', 14, 41);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Bénédicte', 'Kisbee', '4139069395', 'dkisbee2o@samsung.com', 7, 32);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Pål', 'Kubica', '2808380170', 'okubica2p@mapquest.com', 14, 46);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Hélène', 'Ginie', '4547524808', 'hginie2q@census.gov', 16, 13);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maëlann', 'Winwood', '3786556501', 'fwinwood2r@sciencedaily.com', 28, 20);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Clémence', 'Blaksley', '7628245738', 'gblaksley2s@sciencedaily.com', 28, 50);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Loïs', 'Paolini', '9288433650', 'bpaolini2t@bandcamp.com', 15, 29);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Clémentine', 'Skerritt', '4538104472', 'eskerritt2u@elegantthemes.com', 26, 20);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Adélie', 'Fonzone', '4186246050', 'bfonzone2v@parallels.com', 7, 28);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Solène', 'Lavielle', '1977100592', 'alavielle2w@zdnet.com', 20, 5);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Médiamass', 'MacConnel', '3022375555', 'dmacconnel2x@pbs.org', 29, 22);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Estée', 'Wraight', '2297935371', 'cwraight2y@umn.edu', 28, 3);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Märta', 'Vaz', '1734002519', 'hvaz2z@twitpic.com', 16, 18);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Clémentine', 'Kennett', '6888572990', 'hkennett30@theguardian.com', 6, 45);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Håkan', 'Meltetal', '1633072982', 'fmeltetal31@soundcloud.com', 14, 1);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Andréa', 'Plaister', '3579111660', 'iplaister32@icq.com', 1, 1);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Hélène', 'Moxon', '7074234815', 'smoxon33@oaic.gov.au', 22, 25);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Béatrice', 'Pallent', '5121266252', 'mpallent34@is.gd', 24, 28);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Lorène', 'Gosalvez', '5023543068', 'tgosalvez35@pinterest.com', 11, 36);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Pénélope', 'Grossman', '3423193099', 'jgrossman36@google.es', 18, 46);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Lauréna', 'Dumpleton', '2911475819', 'wdumpleton37@telegraph.co.uk', 19, 6);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Noémie', 'Teasey', '6274762661', 'kteasey38@google.fr', 13, 25);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Publicité', 'Lomb', '1169082524', 'glomb39@live.com', 13, 16);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Rébecca', 'Blindermann', '3035462518', 'iblindermann3a@cocolog-nifty.com', 4, 6);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Laurène', 'Slorance', '9565092741', 'cslorance3b@over-blog.com', 26, 38);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Athéna', 'Balmer', '3272314462', 'cbalmer3c@devhub.com', 3, 35);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Clémentine', 'Rottenbury', '9045141868', 'lrottenbury3d@tamu.edu', 6, 38);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Cécilia', 'Aird', '7329597988', 'laird3e@nps.gov', 18, 13);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maïté', 'Chinnock', '2643074617', 'lchinnock3f@msu.edu', 20, 18);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Loïca', 'Egdale', '7834697372', 'aegdale3g@dion.ne.jp', 21, 32);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Hélèna', 'Amesbury', '6627259321', 'kamesbury3h@cbslocal.com', 4, 36);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Hélène', 'Dron', '7816817855', 'tdron3i@i2i.jp', 18, 45);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Gaétane', 'Prince', '7438925684', 'jprince3j@bigcartel.com', 30, 5);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Angèle', 'Mapledoore', '4833189470', 'amapledoore3k@cloudflare.com', 4, 47);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Agnès', 'Draycott', '2748154694', 'jdraycott3l@i2i.jp', 17, 28);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Stévina', 'Leonarde', '8219716512', 'aleonarde3m@privacy.gov.au', 17, 14);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Lóng', 'Spinley', '8553328495', 'cspinley3n@bandcamp.com', 8, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Nélie', 'Simson', '9112790134', 'msimson3o@rakuten.co.jp', 28, 36);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Yáo', 'O''Dyvoy', '4478186138', 'fodyvoy3p@qq.com', 4, 37);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Célia', 'Zienkiewicz', '5128986995', 'rzienkiewicz3q@huffingtonpost.com', 16, 42);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Eloïse', 'Burchell', '2135399667', 'kburchell3r@earthlink.net', 18, 3);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Noémie', 'Girardetti', '7487392922', 'cgirardetti3s@rediff.com', 1, 43);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Méghane', 'Feragh', '9824827955', 'lferagh3t@51.la', 28, 47);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Médiamass', 'Bickmore', '7288988413', 'tbickmore3u@theglobeandmail.com', 7, 10);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Marie-josée', 'Pautot', '6285323102', 'fpautot3v@bizjournals.com', 24, 6);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Michèle', 'Huffey', '5882962119', 'thuffey3w@cdc.gov', 22, 29);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Ruì', 'Martinovic', '2398306690', 'nmartinovic3x@cafepress.com', 9, 41);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Estève', 'McGowan', '5943895020', 'tmcgowan3y@ucsd.edu', 10, 20);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Laurélie', 'Bowhay', '9107684290', 'jbowhay3z@psu.edu', 12, 40);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Marylène', 'Carter', '9463211860', 'bcarter40@theglobeandmail.com', 29, 7);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Vérane', 'Polycote', '9103682165', 'epolycote41@aboutads.info', 20, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Athéna', 'Gathwaite', '4478251465', 'bgathwaite42@accuweather.com', 26, 50);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Méryl', 'Wyard', '7253643819', 'jwyard43@ning.com', 12, 11);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Yè', 'Gibbeson', '2437021332', 'hgibbeson44@delicious.com', 9, 11);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Gwenaëlle', 'Antal', '4642806533', 'eantal45@telegraph.co.uk', 30, 48);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Marylène', 'O''Doherty', '4339734523', 'lodoherty46@webs.com', 24, 40);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maïly', 'Syversen', '4687680803', 'lsyversen47@ning.com', 24, 32);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Märta', 'Bufton', '7384928554', 'cbufton48@livejournal.com', 27, 18);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Béatrice', 'Brinsford', '4846536980', 'mbrinsford49@deliciousdays.com', 3, 30);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Médiamass', 'Charpin', '7501956949', 'mcharpin4a@umich.edu', 23, 13);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Garçon', 'Wilkin', '7434383196', 'hwilkin4b@amazon.de', 25, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Loïca', 'Salisbury', '5643747154', 'gsalisbury4c@oracle.com', 19, 33);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Magdalène', 'Bakhrushin', '5976030542', 'bbakhrushin4d@uiuc.edu', 30, 47);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Ráo', 'Esp', '7776191848', 'sesp4e@rambler.ru', 2, 40);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Yóu', 'McIan', '8616340072', 'gmcian4f@usatoday.com', 18, 9);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Océanne', 'Vell', '3168266577', 'lvell4g@upenn.edu', 9, 41);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Annotée', 'Childrens', '1811741745', 'tchildrens4h@examiner.com', 20, 46);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Adèle', 'Thurlow', '9349200524', 'sthurlow4i@shareasale.com', 28, 22);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Naéva', 'Jurczak', '5039475962', 'bjurczak4j@people.com.cn', 27, 32);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Gösta', 'Crippen', '4261817118', 'mcrippen4k@blogger.com', 25, 1);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Camélia', 'Slyme', '4317584983', 'mslyme4l@pcworld.com', 15, 2);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Tán', 'Corbitt', '9061360268', 'ccorbitt4m@ovh.net', 13, 30);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Agnès', 'Beazleigh', '3261374577', 'pbeazleigh4n@twitter.com', 7, 15);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Françoise', 'Heater', '1924812263', 'gheater4o@woothemes.com', 3, 8);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Annotés', 'Kanwell', '6644858169', 'ckanwell4p@rediff.com', 12, 10);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Göran', 'Le Prevost', '9654434675', 'aleprevost4q@cam.ac.uk', 23, 15);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maïlis', 'Ielden', '9258380708', 'mielden4r@opensource.org', 29, 20);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maëlyss', 'Edgin', '3182968727', 'redgin4s@tripadvisor.com', 6, 16);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Gwenaëlle', 'Draco', '1461944009', 'sdraco4t@slashdot.org', 14, 21);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Björn', 'Ioselevich', '5406664221', 'hioselevich4u@hhs.gov', 2, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Lóng', 'Pamphilon', '6992197356', 'kpamphilon4v@yale.edu', 2, 24);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Léonie', 'Dilliston', '4669233410', 'adilliston4w@fema.gov', 21, 5);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Magdalène', 'Kenward', '5777740789', 'ckenward4x@earthlink.net', 21, 26);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Marlène', 'Exter', '5016723509', 'gexter4y@feedburner.com', 3, 39);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Andrée', 'Ginglell', '5139212472', 'cginglell4z@cisco.com', 6, 39);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maï', 'Begin', '3013737714', 'ebegin50@geocities.jp', 6, 27);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Gaïa', 'Leinster', '8199973534', 'pleinster51@example.com', 22, 42);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Bérengère', 'Furst', '6987154954', 'mfurst52@usa.gov', 23, 49);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Cinéma', 'Blabie', '2616613665', 'eblabie53@typepad.com', 7, 20);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Miléna', 'Willmore', '1553077357', 'jwillmore54@mashable.com', 2, 34);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Håkan', 'LeEstut', '6024647539', 'lleestut55@dagondesign.com', 5, 31);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Agnès', 'Reame', '7181264752', 'kreame56@hud.gov', 16, 24);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Alizée', 'Thuillier', '2423350629', 'gthuillier57@addtoany.com', 18, 7);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Léandre', 'Rait', '4824478464', 'wrait58@phoca.cz', 10, 37);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Annotés', 'Casewell', '7584627154', 'rcasewell59@privacy.gov.au', 25, 2);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Loïs', 'Yakunkin', '6107635366', 'myakunkin5a@posterous.com', 8, 40);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Yénora', 'Van Eeden', '7349303337', 'cvaneeden5b@ow.ly', 15, 36);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Liè', 'Rylett', '9189503942', 'lrylett5c@berkeley.edu', 25, 44);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Estève', 'Klimkowski', '9412745494', 'fklimkowski5d@bluehost.com', 30, 17);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Torbjörn', 'Gentner', '9965787087', 'dgentner5e@edublogs.org', 7, 38);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Styrbjörn', 'Bache', '9205854775', 'gbache5f@stumbleupon.com', 26, 28);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Ruì', 'Redit', '9513430041', 'eredit5g@economist.com', 28, 22);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mégane', 'Nend', '5179865795', 'hnend5h@npr.org', 10, 14);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Océanne', 'Faustian', '9877925006', 'lfaustian5i@taobao.com', 4, 19);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Angèle', 'Humphrys', '5539817606', 'hhumphrys5j@wisc.edu', 11, 37);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Yáo', 'McLuckie', '3051503585', 'lmcluckie5k@nymag.com', 15, 23);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Béatrice', 'Chace', '7589816574', 'mchace5l@vkontakte.ru', 13, 49);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Clémence', 'Olivia', '4202682145', 'solivia5m@indiegogo.com', 25, 1);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Célestine', 'Tassaker', '8068821447', 'stassaker5n@google.cn', 10, 39);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mélia', 'Foli', '6294017693', 'rfoli5o@yellowpages.com', 2, 28);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Célestine', 'McAleese', '3691297136', 'amcaleese5p@reddit.com', 23, 24);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Céline', 'Leale', '2546242260', 'cleale5q@facebook.com', 15, 11);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Renée', 'Kitley', '2358543024', 'gkitley5r@networksolutions.com', 30, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Rachèle', 'Santacrole', '3476021035', 'nsantacrole5s@cdc.gov', 9, 37);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Andrée', 'McLenahan', '9905017748', 'rmclenahan5t@zdnet.com', 7, 8);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Börje', 'Swatradge', '8321798862', 'aswatradge5u@state.tx.us', 6, 19);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mélanie', 'Leaves', '4665592066', 'jleaves5v@cbslocal.com', 9, 18);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Régine', 'Domelow', '7295809796', 'gdomelow5w@goo.ne.jp', 28, 21);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Marie-ève', 'O''Cridigan', '7572174506', 'rocridigan5x@comsenz.com', 11, 29);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Táng', 'De''Vere - Hunt', '5856908758', 'sdeverehunt5y@rambler.ru', 10, 42);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Laurène', 'Baline', '4142921402', 'mbaline5z@bloglovin.com', 6, 26);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Naéva', 'Itzcovichch', '3225654336', 'aitzcovichch60@irs.gov', 18, 6);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Ophélie', 'Paolino', '4779161297', 'wpaolino61@biblegateway.com', 18, 3);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Aimée', 'Josephoff', '2588564537', 'ljosephoff62@narod.ru', 26, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maëlys', 'Domange', '2935442582', 'fdomange63@tuttocitta.it', 1, 20);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Bérénice', 'Giacomelli', '7711282542', 'cgiacomelli64@alibaba.com', 19, 13);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Naëlle', 'Broske', '7448310742', 'kbroske65@sfgate.com', 13, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maïwenn', 'McGrath', '7268834263', 'nmcgrath66@sourceforge.net', 3, 19);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Nuó', 'Groneway', '9659956738', 'lgroneway67@bandcamp.com', 28, 27);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Lorène', 'Berthelmot', '4629439635', 'gberthelmot68@home.pl', 24, 4);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Célestine', 'Audry', '6438894489', 'caudry69@barnesandnoble.com', 8, 29);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Publicité', 'Dewsbury', '4829086596', 'edewsbury6a@archive.org', 8, 23);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Ruò', 'Martinets', '7015203455', 'tmartinets6b@telegraph.co.uk', 3, 49);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Anaïs', 'Greenly', '4712870578', 'sgreenly6c@pagesperso-orange.fr', 11, 33);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maïly', 'Dodgshun', '6807803405', 'kdodgshun6d@addtoany.com', 14, 36);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Anaëlle', 'Cater', '1992941557', 'dcater6e@msn.com', 8, 5);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Tán', 'Overil', '8704118192', 'moveril6f@indiegogo.com', 23, 37);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Håkan', 'Gomer', '3123280965', 'rgomer6g@psu.edu', 25, 24);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Mégane', 'Nelthrop', '8193736014', 'hnelthrop6h@berkeley.edu', 11, 18);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Cunégonde', 'Clemmett', '1261198984', 'mclemmett6i@mapquest.com', 11, 25);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Personnalisée', 'MacKnocker', '4998027279', 'smacknocker6j@clickbank.net', 18, 31);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Camélia', 'Scoggins', '5185840225', 'rscoggins6k@jimdo.com', 14, 23);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Eloïse', 'Monsey', '2967152071', 'dmonsey6l@artisteer.com', 8, 38);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Eloïse', 'Ciottoi', '5721449393', 'yciottoi6m@forbes.com', 16, 5);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maïlis', 'Crippen', '3376579585', 'fcrippen6n@elegantthemes.com', 16, 12);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Océane', 'Instrell', '7611628906', 'hinstrell6o@go.com', 4, 2);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Lài', 'Paniman', '3176226240', 'apaniman6p@bloglines.com', 6, 19);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Maëlann', 'Dearness', '5618340136', 'mdearness6q@newyorker.com', 28, 41);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Yóu', 'Merrgen', '1126142053', 'fmerrgen6r@studiopress.com', 23, 46);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Stéphanie', 'O''Hagerty', '2498405802', 'rohagerty6s@altervista.org', 25, 13);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Andrée', 'Hubatsch', '7446587669', 'yhubatsch6t@alexa.com', 14, 32);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Géraldine', 'Witch', '3244195623', 'rwitch6u@sciencedaily.com', 9, 43);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Illustrée', 'Vesty', '6229007359', 'jvesty6v@rakuten.co.jp', 22, 10);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Marlène', 'Redmond', '7993408263', 'sredmond6w@altervista.org', 6, 40);
insert into Person
    (firstname, lastname, phone, email, clubId, cityId)
values
    ('Michèle', 'Land', '7502108427', 'lland6x@cargocollective.com', 3, 38);

-- Insert some dogs
insert into Dog
    (name, age, personId)
values
    ('Sela', 4, 32);
insert into Dog
    (name, age, personId)
values
    ('Rosabel', 7, 219);
insert into Dog
    (name, age, personId)
values
    ('Benedetto', 12, 1);
insert into Dog
    (name, age, personId)
values
    ('Kayla', 3, 39);
insert into Dog
    (name, age, personId)
values
    ('Ike', 13, 119);
insert into Dog
    (name, age, personId)
values
    ('Tracy', 12, 135);
insert into Dog
    (name, age, personId)
values
    ('Pepillo', 6, 25);
insert into Dog
    (name, age, personId)
values
    ('Therese', 12, 83);
insert into Dog
    (name, age, personId)
values
    ('Arnuad', 11, 89);
insert into Dog
    (name, age, personId)
values
    ('Jaclin', 13, 235);
insert into Dog
    (name, age, personId)
values
    ('Dermot', 13, 13);
insert into Dog
    (name, age, personId)
values
    ('Alyda', 3, 13);
insert into Dog
    (name, age, personId)
values
    ('Kyle', 2, 231);
insert into Dog
    (name, age, personId)
values
    ('Minette', 7, 241);
insert into Dog
    (name, age, personId)
values
    ('Mechelle', 10, 236);
insert into Dog
    (name, age, personId)
values
    ('Mitchell', 5, 35);
insert into Dog
    (name, age, personId)
values
    ('Banky', 13, 74);
insert into Dog
    (name, age, personId)
values
    ('Emerson', 2, 46);
insert into Dog
    (name, age, personId)
values
    ('Turner', 6, 137);
insert into Dog
    (name, age, personId)
values
    ('Cordell', 6, 82);
insert into Dog
    (name, age, personId)
values
    ('Zacharie', 10, 51);
insert into Dog
    (name, age, personId)
values
    ('Hynda', 12, 144);
insert into Dog
    (name, age, personId)
values
    ('Broderick', 1, 63);
insert into Dog
    (name, age, personId)
values
    ('Jonathon', 5, 48);
insert into Dog
    (name, age, personId)
values
    ('Adam', 1, 83);
insert into Dog
    (name, age, personId)
values
    ('Iolande', 3, 99);
insert into Dog
    (name, age, personId)
values
    ('Ash', 4, 58);
insert into Dog
    (name, age, personId)
values
    ('Allsun', 6, 246);
insert into Dog
    (name, age, personId)
values
    ('Seana', 2, 220);
insert into Dog
    (name, age, personId)
values
    ('Dody', 5, 136);
insert into Dog
    (name, age, personId)
values
    ('Alfi', 12, 26);
insert into Dog
    (name, age, personId)
values
    ('Imojean', 3, 182);
insert into Dog
    (name, age, personId)
values
    ('Ozzie', 7, 149);
insert into Dog
    (name, age, personId)
values
    ('Farrell', 7, 95);
insert into Dog
    (name, age, personId)
values
    ('Tobi', 10, 119);
insert into Dog
    (name, age, personId)
values
    ('Cathlene', 6, 20);
insert into Dog
    (name, age, personId)
values
    ('Nolly', 8, 162);
insert into Dog
    (name, age, personId)
values
    ('Freddy', 13, 145);
insert into Dog
    (name, age, personId)
values
    ('Byron', 12, 239);
insert into Dog
    (name, age, personId)
values
    ('Tedman', 10, 19);
insert into Dog
    (name, age, personId)
values
    ('Rheba', 10, 165);
insert into Dog
    (name, age, personId)
values
    ('Victoir', 4, 52);
insert into Dog
    (name, age, personId)
values
    ('Noella', 8, 30);
insert into Dog
    (name, age, personId)
values
    ('Elia', 13, 130);
insert into Dog
    (name, age, personId)
values
    ('Wendel', 10, 170);
insert into Dog
    (name, age, personId)
values
    ('Cecilia', 2, 201);
insert into Dog
    (name, age, personId)
values
    ('Dunstan', 9, 210);
insert into Dog
    (name, age, personId)
values
    ('Mia', 12, 41);
insert into Dog
    (name, age, personId)
values
    ('Grannie', 4, 223);
insert into Dog
    (name, age, personId)
values
    ('Marcy', 2, 231);
insert into Dog
    (name, age, personId)
values
    ('Durand', 8, 114);
insert into Dog
    (name, age, personId)
values
    ('Wilma', 12, 143);
insert into Dog
    (name, age, personId)
values
    ('Sean', 8, 143);
insert into Dog
    (name, age, personId)
values
    ('Lanita', 5, 121);
insert into Dog
    (name, age, personId)
values
    ('Adey', 10, 30);
insert into Dog
    (name, age, personId)
values
    ('Greer', 3, 61);
insert into Dog
    (name, age, personId)
values
    ('Janice', 3, 59);
insert into Dog
    (name, age, personId)
values
    ('Burlie', 10, 49);
insert into Dog
    (name, age, personId)
values
    ('Reilly', 4, 209);
insert into Dog
    (name, age, personId)
values
    ('Carma', 11, 189);
insert into Dog
    (name, age, personId)
values
    ('Jodie', 1, 235);
insert into Dog
    (name, age, personId)
values
    ('Ingra', 11, 221);
insert into Dog
    (name, age, personId)
values
    ('Emmalee', 12, 8);
insert into Dog
    (name, age, personId)
values
    ('Crystie', 4, 117);
insert into Dog
    (name, age, personId)
values
    ('Gradeigh', 5, 82);
insert into Dog
    (name, age, personId)
values
    ('Margy', 6, 77);
insert into Dog
    (name, age, personId)
values
    ('Pennie', 13, 229);
insert into Dog
    (name, age, personId)
values
    ('Valentina', 11, 179);
insert into Dog
    (name, age, personId)
values
    ('Hope', 11, 2);
insert into Dog
    (name, age, personId)
values
    ('Mavra', 5, 23);
insert into Dog
    (name, age, personId)
values
    ('Edouard', 5, 227);
insert into Dog
    (name, age, personId)
values
    ('Lombard', 3, 181);
insert into Dog
    (name, age, personId)
values
    ('Clea', 13, 113);
insert into Dog
    (name, age, personId)
values
    ('Lane', 6, 168);
insert into Dog
    (name, age, personId)
values
    ('Biron', 7, 230);
insert into Dog
    (name, age, personId)
values
    ('Vitoria', 11, 141);
insert into Dog
    (name, age, personId)
values
    ('Freddy', 5, 154);
insert into Dog
    (name, age, personId)
values
    ('Hodge', 10, 17);
insert into Dog
    (name, age, personId)
values
    ('Kelli', 4, 126);
insert into Dog
    (name, age, personId)
values
    ('Urbanus', 10, 96);
insert into Dog
    (name, age, personId)
values
    ('Lavina', 11, 80);
insert into Dog
    (name, age, personId)
values
    ('Truman', 11, 159);
insert into Dog
    (name, age, personId)
values
    ('Domeniga', 2, 52);
insert into Dog
    (name, age, personId)
values
    ('Rudiger', 5, 58);
insert into Dog
    (name, age, personId)
values
    ('Priscella', 5, 162);
insert into Dog
    (name, age, personId)
values
    ('Moria', 10, 89);
insert into Dog
    (name, age, personId)
values
    ('Frazier', 8, 13);
insert into Dog
    (name, age, personId)
values
    ('Darcy', 3, 182);
insert into Dog
    (name, age, personId)
values
    ('Amandie', 6, 15);
insert into Dog
    (name, age, personId)
values
    ('Raine', 10, 52);
insert into Dog
    (name, age, personId)
values
    ('Mill', 12, 166);
insert into Dog
    (name, age, personId)
values
    ('Ruthie', 3, 219);
insert into Dog
    (name, age, personId)
values
    ('Jaquelyn', 8, 204);
insert into Dog
    (name, age, personId)
values
    ('Karilynn', 3, 113);
insert into Dog
    (name, age, personId)
values
    ('Maighdiln', 2, 190);
insert into Dog
    (name, age, personId)
values
    ('Freddi', 3, 238);
insert into Dog
    (name, age, personId)
values
    ('Lulita', 8, 180);
insert into Dog
    (name, age, personId)
values
    ('Michael', 13, 57);
insert into Dog
    (name, age, personId)
values
    ('Keane', 4, 115);
insert into Dog
    (name, age, personId)
values
    ('Bryce', 3, 143);
insert into Dog
    (name, age, personId)
values
    ('Fairleigh', 7, 181);
insert into Dog
    (name, age, personId)
values
    ('Kyrstin', 5, 240);
insert into Dog
    (name, age, personId)
values
    ('Alis', 13, 66);
insert into Dog
    (name, age, personId)
values
    ('Buddie', 10, 100);
insert into Dog
    (name, age, personId)
values
    ('Virge', 7, 119);
insert into Dog
    (name, age, personId)
values
    ('Cesar', 6, 26);
insert into Dog
    (name, age, personId)
values
    ('Nahum', 8, 152);
insert into Dog
    (name, age, personId)
values
    ('Huberto', 1, 49);
insert into Dog
    (name, age, personId)
values
    ('Gerri', 8, 190);
insert into Dog
    (name, age, personId)
values
    ('Hilde', 13, 62);
insert into Dog
    (name, age, personId)
values
    ('Chevy', 2, 188);
insert into Dog
    (name, age, personId)
values
    ('Cristiano', 7, 122);
insert into Dog
    (name, age, personId)
values
    ('Susanne', 8, 26);
insert into Dog
    (name, age, personId)
values
    ('Revkah', 5, 207);
insert into Dog
    (name, age, personId)
values
    ('Asia', 4, 224);
insert into Dog
    (name, age, personId)
values
    ('Boyce', 11, 109);
insert into Dog
    (name, age, personId)
values
    ('Chrissie', 5, 106);
insert into Dog
    (name, age, personId)
values
    ('Loydie', 9, 236);
insert into Dog
    (name, age, personId)
values
    ('Iolande', 3, 52);
insert into Dog
    (name, age, personId)
values
    ('Noel', 2, 186);
insert into Dog
    (name, age, personId)
values
    ('Charmaine', 8, 38);
insert into Dog
    (name, age, personId)
values
    ('Jessa', 1, 3);
insert into Dog
    (name, age, personId)
values
    ('Lefty', 9, 105);
insert into Dog
    (name, age, personId)
values
    ('Alvina', 5, 151);
insert into Dog
    (name, age, personId)
values
    ('Sephira', 4, 188);
insert into Dog
    (name, age, personId)
values
    ('Frederico', 10, 246);
insert into Dog
    (name, age, personId)
values
    ('Zack', 9, 52);
insert into Dog
    (name, age, personId)
values
    ('Tarah', 11, 22);
insert into Dog
    (name, age, personId)
values
    ('Maiga', 4, 72);
insert into Dog
    (name, age, personId)
values
    ('Danyette', 13, 84);
insert into Dog
    (name, age, personId)
values
    ('Baudoin', 3, 207);
insert into Dog
    (name, age, personId)
values
    ('Alta', 1, 162);
insert into Dog
    (name, age, personId)
values
    ('Terrijo', 2, 106);
insert into Dog
    (name, age, personId)
values
    ('Venita', 4, 217);
insert into Dog
    (name, age, personId)
values
    ('Nealson', 1, 46);
insert into Dog
    (name, age, personId)
values
    ('Jamesy', 6, 36);
insert into Dog
    (name, age, personId)
values
    ('Joyce', 4, 128);
insert into Dog
    (name, age, personId)
values
    ('Aline', 3, 83);
insert into Dog
    (name, age, personId)
values
    ('Read', 7, 236);
insert into Dog
    (name, age, personId)
values
    ('Caresse', 8, 170);
insert into Dog
    (name, age, personId)
values
    ('Maybelle', 9, 86);
insert into Dog
    (name, age, personId)
values
    ('Lionel', 11, 56);
insert into Dog
    (name, age, personId)
values
    ('Dorothea', 4, 106);
insert into Dog
    (name, age, personId)
values
    ('Sanderson', 5, 169);
insert into Dog
    (name, age, personId)
values
    ('Elmira', 2, 93);
insert into Dog
    (name, age, personId)
values
    ('Eba', 10, 156);
insert into Dog
    (name, age, personId)
values
    ('Clarisse', 1, 130);
insert into Dog
    (name, age, personId)
values
    ('Billy', 2, 30);
insert into Dog
    (name, age, personId)
values
    ('Bart', 4, 148);
insert into Dog
    (name, age, personId)
values
    ('Murry', 5, 8);
insert into Dog
    (name, age, personId)
values
    ('Frank', 1, 245);
insert into Dog
    (name, age, personId)
values
    ('Frayda', 4, 126);
insert into Dog
    (name, age, personId)
values
    ('Christabel', 6, 248);
insert into Dog
    (name, age, personId)
values
    ('Paige', 4, 69);
insert into Dog
    (name, age, personId)
values
    ('Hort', 1, 5);
insert into Dog
    (name, age, personId)
values
    ('Giles', 2, 180);
insert into Dog
    (name, age, personId)
values
    ('Carola', 3, 67);
insert into Dog
    (name, age, personId)
values
    ('Janean', 9, 134);
insert into Dog
    (name, age, personId)
values
    ('Barbabra', 10, 66);
insert into Dog
    (name, age, personId)
values
    ('Shelton', 11, 117);
insert into Dog
    (name, age, personId)
values
    ('Bil', 7, 191);
insert into Dog
    (name, age, personId)
values
    ('Mitchell', 1, 84);
insert into Dog
    (name, age, personId)
values
    ('Heindrick', 7, 46);
insert into Dog
    (name, age, personId)
values
    ('Leigha', 3, 117);
insert into Dog
    (name, age, personId)
values
    ('Robenia', 9, 158);
insert into Dog
    (name, age, personId)
values
    ('Cleo', 9, 72);
insert into Dog
    (name, age, personId)
values
    ('Tabor', 1, 219);
insert into Dog
    (name, age, personId)
values
    ('Merrilee', 2, 229);
insert into Dog
    (name, age, personId)
values
    ('Joann', 1, 211);
insert into Dog
    (name, age, personId)
values
    ('Laurella', 11, 220);
insert into Dog
    (name, age, personId)
values
    ('Nollie', 8, 210);
insert into Dog
    (name, age, personId)
values
    ('Amandie', 12, 142);
insert into Dog
    (name, age, personId)
values
    ('Beilul', 7, 28);
insert into Dog
    (name, age, personId)
values
    ('Allyce', 9, 227);
insert into Dog
    (name, age, personId)
values
    ('Fiona', 10, 72);
insert into Dog
    (name, age, personId)
values
    ('Rosalind', 5, 61);
insert into Dog
    (name, age, personId)
values
    ('Jemmy', 1, 75);
insert into Dog
    (name, age, personId)
values
    ('Nicola', 5, 85);
insert into Dog
    (name, age, personId)
values
    ('Rossy', 4, 61);
insert into Dog
    (name, age, personId)
values
    ('Boone', 1, 64);
insert into Dog
    (name, age, personId)
values
    ('Kincaid', 8, 118);
insert into Dog
    (name, age, personId)
values
    ('Jammal', 3, 217);
insert into Dog
    (name, age, personId)
values
    ('Ailee', 1, 12);
insert into Dog
    (name, age, personId)
values
    ('Staffard', 8, 246);
insert into Dog
    (name, age, personId)
values
    ('Celia', 12, 191);
insert into Dog
    (name, age, personId)
values
    ('Mayne', 11, 176);
insert into Dog
    (name, age, personId)
values
    ('Morry', 3, 237);
insert into Dog
    (name, age, personId)
values
    ('Cinda', 1, 244);
insert into Dog
    (name, age, personId)
values
    ('Pepito', 2, 86);
insert into Dog
    (name, age, personId)
values
    ('Mari', 5, 73);
insert into Dog
    (name, age, personId)
values
    ('Sybila', 12, 134);
insert into Dog
    (name, age, personId)
values
    ('Shena', 2, 78);
insert into Dog
    (name, age, personId)
values
    ('Dionysus', 11, 116);
insert into Dog
    (name, age, personId)
values
    ('Frieda', 8, 20);
insert into Dog
    (name, age, personId)
values
    ('Olga', 5, 101);
insert into Dog
    (name, age, personId)
values
    ('Juliane', 6, 237);
insert into Dog
    (name, age, personId)
values
    ('Flss', 5, 202);
insert into Dog
    (name, age, personId)
values
    ('Steffane', 8, 109);
insert into Dog
    (name, age, personId)
values
    ('Marjie', 4, 42);
insert into Dog
    (name, age, personId)
values
    ('Minni', 13, 208);
insert into Dog
    (name, age, personId)
values
    ('Locke', 5, 46);
insert into Dog
    (name, age, personId)
values
    ('Phil', 12, 238);
insert into Dog
    (name, age, personId)
values
    ('Isa', 11, 18);
insert into Dog
    (name, age, personId)
values
    ('Jill', 3, 83);
insert into Dog
    (name, age, personId)
values
    ('Cyndia', 11, 79);
insert into Dog
    (name, age, personId)
values
    ('Freida', 12, 237);
insert into Dog
    (name, age, personId)
values
    ('Kikelia', 4, 19);
insert into Dog
    (name, age, personId)
values
    ('Emlynne', 12, 63);
insert into Dog
    (name, age, personId)
values
    ('Stanwood', 9, 136);
insert into Dog
    (name, age, personId)
values
    ('Doroteya', 5, 178);
insert into Dog
    (name, age, personId)
values
    ('Reinaldo', 5, 163);
insert into Dog
    (name, age, personId)
values
    ('Erwin', 11, 77);
insert into Dog
    (name, age, personId)
values
    ('Christoper', 2, 170);
insert into Dog
    (name, age, personId)
values
    ('Derry', 13, 175);
insert into Dog
    (name, age, personId)
values
    ('Liv', 3, 71);
insert into Dog
    (name, age, personId)
values
    ('Lorelei', 4, 140);
insert into Dog
    (name, age, personId)
values
    ('Cordelie', 7, 19);
insert into Dog
    (name, age, personId)
values
    ('Viviene', 2, 211);
insert into Dog
    (name, age, personId)
values
    ('Coral', 6, 187);
insert into Dog
    (name, age, personId)
values
    ('Edvard', 10, 113);
insert into Dog
    (name, age, personId)
values
    ('Mora', 11, 9);
insert into Dog
    (name, age, personId)
values
    ('Parker', 2, 153);
insert into Dog
    (name, age, personId)
values
    ('Tobiah', 6, 106);
insert into Dog
    (name, age, personId)
values
    ('Luciana', 4, 157);
insert into Dog
    (name, age, personId)
values
    ('Shani', 6, 241);
insert into Dog
    (name, age, personId)
values
    ('Janith', 9, 183);
insert into Dog
    (name, age, personId)
values
    ('Billy', 2, 36);
insert into Dog
    (name, age, personId)
values
    ('Elisabetta', 4, 46);
insert into Dog
    (name, age, personId)
values
    ('Jodie', 2, 70);
insert into Dog
    (name, age, personId)
values
    ('Isidoro', 6, 111);
insert into Dog
    (name, age, personId)
values
    ('Winnie', 13, 97);
insert into Dog
    (name, age, personId)
values
    ('Isaiah', 7, 236);
insert into Dog
    (name, age, personId)
values
    ('Aeriela', 8, 77);
insert into Dog
    (name, age, personId)
values
    ('Minette', 11, 110);
insert into Dog
    (name, age, personId)
values
    ('Darcy', 1, 231);
insert into Dog
    (name, age, personId)
values
    ('Kaia', 3, 94);
insert into Dog
    (name, age, personId)
values
    ('Rhiamon', 8, 240);
insert into Dog
    (name, age, personId)
values
    ('Brockie', 13, 42);
insert into Dog
    (name, age, personId)
values
    ('Elsa', 10, 116);
insert into Dog
    (name, age, personId)
values
    ('Win', 5, 76);
insert into Dog
    (name, age, personId)
values
    ('Rosette', 9, 76);
insert into Dog
    (name, age, personId)
values
    ('Cristian', 10, 109);
insert into Dog
    (name, age, personId)
values
    ('Hillel', 8, 1);
insert into Dog
    (name, age, personId)
values
    ('Nessy', 11, 207);
insert into Dog
    (name, age, personId)
values
    ('Stefano', 3, 62);
insert into Dog
    (name, age, personId)
values
    ('Bucky', 13, 246);
insert into Dog
    (name, age, personId)
values
    ('Tobe', 4, 96);
insert into Dog
    (name, age, personId)
values
    ('Farah', 2, 191);
insert into Dog
    (name, age, personId)
values
    ('Danna', 9, 140);
insert into Dog
    (name, age, personId)
values
    ('Paxton', 8, 144);
insert into Dog
    (name, age, personId)
values
    ('Doro', 1, 230);
insert into Dog
    (name, age, personId)
values
    ('Ashil', 10, 246);
insert into Dog
    (name, age, personId)
values
    ('Wenda', 6, 157);
insert into Dog
    (name, age, personId)
values
    ('Packston', 12, 87);
insert into Dog
    (name, age, personId)
values
    ('Beaufort', 6, 26);
insert into Dog
    (name, age, personId)
values
    ('Kerrie', 4, 132);
insert into Dog
    (name, age, personId)
values
    ('Christina', 12, 2);
insert into Dog
    (name, age, personId)
values
    ('Westley', 10, 41);
insert into Dog
    (name, age, personId)
values
    ('Kali', 8, 190);
insert into Dog
    (name, age, personId)
values
    ('Ammamaria', 5, 121);
insert into Dog
    (name, age, personId)
values
    ('Rhonda', 4, 91);
insert into Dog
    (name, age, personId)
values
    ('Iolande', 1, 219);
insert into Dog
    (name, age, personId)
values
    ('Gale', 4, 115);
insert into Dog
    (name, age, personId)
values
    ('Ranique', 3, 250);
insert into Dog
    (name, age, personId)
values
    ('Marlowe', 12, 58);
insert into Dog
    (name, age, personId)
values
    ('Jonie', 12, 206);
insert into Dog
    (name, age, personId)
values
    ('Spenser', 5, 25);
insert into Dog
    (name, age, personId)
values
    ('Thomasine', 9, 195);
insert into Dog
    (name, age, personId)
values
    ('Uriah', 6, 199);
insert into Dog
    (name, age, personId)
values
    ('Stephi', 11, 206);
insert into Dog
    (name, age, personId)
values
    ('Marcelo', 7, 203);
insert into Dog
    (name, age, personId)
values
    ('Emili', 5, 73);
insert into Dog
    (name, age, personId)
values
    ('Gray', 12, 201);
insert into Dog
    (name, age, personId)
values
    ('Jemima', 10, 60);
insert into Dog
    (name, age, personId)
values
    ('Douglas', 11, 155);
insert into Dog
    (name, age, personId)
values
    ('Donia', 8, 106);
insert into Dog
    (name, age, personId)
values
    ('Jemimah', 8, 15);
insert into Dog
    (name, age, personId)
values
    ('Vincenz', 8, 95);
insert into Dog
    (name, age, personId)
values
    ('Darby', 7, 198);
insert into Dog
    (name, age, personId)
values
    ('Martina', 11, 87);
insert into Dog
    (name, age, personId)
values
    ('Annis', 8, 108);
insert into Dog
    (name, age, personId)
values
    ('Terrel', 2, 100);
insert into Dog
    (name, age, personId)
values
    ('Tirrell', 6, 26);
insert into Dog
    (name, age, personId)
values
    ('Goober', 5, 128);
insert into Dog
    (name, age, personId)
values
    ('Quintina', 4, 178);
insert into Dog
    (name, age, personId)
values
    ('Boothe', 2, 7);
insert into Dog
    (name, age, personId)
values
    ('Brion', 8, 143);
insert into Dog
    (name, age, personId)
values
    ('Nikoletta', 3, 231);
insert into Dog
    (name, age, personId)
values
    ('Ingelbert', 1, 158);
insert into Dog
    (name, age, personId)
values
    ('Clarette', 9, 70);
insert into Dog
    (name, age, personId)
values
    ('Armand', 6, 197);
insert into Dog
    (name, age, personId)
values
    ('Bord', 1, 156);
insert into Dog
    (name, age, personId)
values
    ('Welch', 10, 36);
insert into Dog
    (name, age, personId)
values
    ('Alford', 6, 7);
insert into Dog
    (name, age, personId)
values
    ('Nikki', 7, 208);
insert into Dog
    (name, age, personId)
values
    ('Damon', 10, 178);
insert into Dog
    (name, age, personId)
values
    ('Marietta', 9, 59);
insert into Dog
    (name, age, personId)
values
    ('Aguie', 3, 233);
insert into Dog
    (name, age, personId)
values
    ('Betsy', 1, 202);
insert into Dog
    (name, age, personId)
values
    ('Sandi', 5, 76);
insert into Dog
    (name, age, personId)
values
    ('Andreas', 7, 144);
insert into Dog
    (name, age, personId)
values
    ('Perl', 11, 126);
insert into Dog
    (name, age, personId)
values
    ('Maryellen', 2, 86);
insert into Dog
    (name, age, personId)
values
    ('Ninnetta', 3, 209);
insert into Dog
    (name, age, personId)
values
    ('Rey', 13, 98);
insert into Dog
    (name, age, personId)
values
    ('Andreana', 8, 227);
insert into Dog
    (name, age, personId)
values
    ('Shelly', 7, 119);
insert into Dog
    (name, age, personId)
values
    ('Frasier', 10, 54);
insert into Dog
    (name, age, personId)
values
    ('Analise', 6, 223);
insert into Dog
    (name, age, personId)
values
    ('Stormi', 7, 5);
insert into Dog
    (name, age, personId)
values
    ('Rebbecca', 2, 30);
insert into Dog
    (name, age, personId)
values
    ('Elliott', 8, 95);
insert into Dog
    (name, age, personId)
values
    ('Valentino', 6, 35);
insert into Dog
    (name, age, personId)
values
    ('Juditha', 1, 229);
insert into Dog
    (name, age, personId)
values
    ('Ferrel', 2, 4);
insert into Dog
    (name, age, personId)
values
    ('Dalenna', 11, 6);
insert into Dog
    (name, age, personId)
values
    ('Boone', 4, 137);
insert into Dog
    (name, age, personId)
values
    ('Livy', 1, 58);
insert into Dog
    (name, age, personId)
values
    ('Peggy', 13, 3);
insert into Dog
    (name, age, personId)
values
    ('Selie', 11, 187);
insert into Dog
    (name, age, personId)
values
    ('Gerladina', 6, 111);
insert into Dog
    (name, age, personId)
values
    ('Biddie', 5, 89);
insert into Dog
    (name, age, personId)
values
    ('Bunnie', 7, 82);
insert into Dog
    (name, age, personId)
values
    ('Sargent', 2, 217);
insert into Dog
    (name, age, personId)
values
    ('Noella', 9, 235);
insert into Dog
    (name, age, personId)
values
    ('Mab', 8, 181);
insert into Dog
    (name, age, personId)
values
    ('Berthe', 1, 248);
insert into Dog
    (name, age, personId)
values
    ('Malcolm', 3, 177);
insert into Dog
    (name, age, personId)
values
    ('Mirabel', 8, 100);
insert into Dog
    (name, age, personId)
values
    ('Val', 1, 217);
insert into Dog
    (name, age, personId)
values
    ('Sissie', 6, 128);
insert into Dog
    (name, age, personId)
values
    ('Walsh', 8, 217);
insert into Dog
    (name, age, personId)
values
    ('Jody', 8, 150);
insert into Dog
    (name, age, personId)
values
    ('Nappy', 2, 57);
insert into Dog
    (name, age, personId)
values
    ('Rivy', 8, 163);
insert into Dog
    (name, age, personId)
values
    ('Hoebart', 13, 230);
insert into Dog
    (name, age, personId)
values
    ('Konstanze', 2, 85);
insert into Dog
    (name, age, personId)
values
    ('Dex', 1, 176);
insert into Dog
    (name, age, personId)
values
    ('Creighton', 6, 226);
insert into Dog
    (name, age, personId)
values
    ('Idelle', 8, 6);
insert into Dog
    (name, age, personId)
values
    ('Mac', 6, 104);
insert into Dog
    (name, age, personId)
values
    ('Richie', 10, 183);
insert into Dog
    (name, age, personId)
values
    ('Cynthia', 8, 121);
insert into Dog
    (name, age, personId)
values
    ('Carce', 12, 133);
insert into Dog
    (name, age, personId)
values
    ('Lotta', 6, 66);
insert into Dog
    (name, age, personId)
values
    ('Ira', 4, 166);
insert into Dog
    (name, age, personId)
values
    ('Cathi', 10, 52);
insert into Dog
    (name, age, personId)
values
    ('Albertine', 10, 19);
insert into Dog
    (name, age, personId)
values
    ('Killy', 12, 204);
insert into Dog
    (name, age, personId)
values
    ('Liana', 10, 244);
insert into Dog
    (name, age, personId)
values
    ('Sherie', 13, 167);
insert into Dog
    (name, age, personId)
values
    ('Karalee', 2, 44);
insert into Dog
    (name, age, personId)
values
    ('Yevette', 11, 176);
insert into Dog
    (name, age, personId)
values
    ('Karon', 3, 120);
insert into Dog
    (name, age, personId)
values
    ('Jarrid', 4, 156);
insert into Dog
    (name, age, personId)
values
    ('Alfonso', 10, 138);
insert into Dog
    (name, age, personId)
values
    ('Ernestus', 5, 167);
insert into Dog
    (name, age, personId)
values
    ('Beltran', 1, 74);
insert into Dog
    (name, age, personId)
values
    ('Gale', 8, 248);
insert into Dog
    (name, age, personId)
values
    ('Teriann', 5, 229);
insert into Dog
    (name, age, personId)
values
    ('Theressa', 10, 9);
insert into Dog
    (name, age, personId)
values
    ('Leonhard', 10, 53);
insert into Dog
    (name, age, personId)
values
    ('Carline', 3, 94);
insert into Dog
    (name, age, personId)
values
    ('Padraic', 5, 128);
insert into Dog
    (name, age, personId)
values
    ('Coop', 12, 56);
insert into Dog
    (name, age, personId)
values
    ('Merlina', 5, 45);
insert into Dog
    (name, age, personId)
values
    ('Rosmunda', 7, 158);
insert into Dog
    (name, age, personId)
values
    ('Tamera', 4, 142);
insert into Dog
    (name, age, personId)
values
    ('Maxy', 12, 124);
insert into Dog
    (name, age, personId)
values
    ('Valera', 13, 232);
insert into Dog
    (name, age, personId)
values
    ('Johanna', 7, 143);
insert into Dog
    (name, age, personId)
values
    ('Valaria', 9, 235);
insert into Dog
    (name, age, personId)
values
    ('Lissi', 11, 147);
insert into Dog
    (name, age, personId)
values
    ('Maurizio', 6, 27);
insert into Dog
    (name, age, personId)
values
    ('Somerset', 12, 17);
insert into Dog
    (name, age, personId)
values
    ('Dorian', 11, 23);
insert into Dog
    (name, age, personId)
values
    ('Jacynth', 3, 1);
insert into Dog
    (name, age, personId)
values
    ('Merl', 11, 211);
insert into Dog
    (name, age, personId)
values
    ('Maurizio', 3, 199);
insert into Dog
    (name, age, personId)
values
    ('Stacee', 13, 128);
insert into Dog
    (name, age, personId)
values
    ('Lonnie', 4, 55);
insert into Dog
    (name, age, personId)
values
    ('Mauricio', 12, 33);
insert into Dog
    (name, age, personId)
values
    ('Larisa', 1, 65);
insert into Dog
    (name, age, personId)
values
    ('Michal', 10, 233);
insert into Dog
    (name, age, personId)
values
    ('Freeman', 1, 130);
insert into Dog
    (name, age, personId)
values
    ('Ed', 8, 114);
insert into Dog
    (name, age, personId)
values
    ('Elliott', 13, 177);
insert into Dog
    (name, age, personId)
values
    ('Zonda', 2, 233);
insert into Dog
    (name, age, personId)
values
    ('Herculie', 11, 237);
insert into Dog
    (name, age, personId)
values
    ('Sylvan', 2, 7);
insert into Dog
    (name, age, personId)
values
    ('Bernard', 10, 94);
insert into Dog
    (name, age, personId)
values
    ('Aigneis', 11, 78);
insert into Dog
    (name, age, personId)
values
    ('Binni', 6, 95);
insert into Dog
    (name, age, personId)
values
    ('Bealle', 5, 66);
insert into Dog
    (name, age, personId)
values
    ('Lurette', 10, 82);
insert into Dog
    (name, age, personId)
values
    ('Clair', 5, 47);
insert into Dog
    (name, age, personId)
values
    ('Barnabe', 3, 143);
insert into Dog
    (name, age, personId)
values
    ('Rodie', 3, 219);
insert into Dog
    (name, age, personId)
values
    ('Angie', 13, 136);
insert into Dog
    (name, age, personId)
values
    ('Margie', 6, 219);
insert into Dog
    (name, age, personId)
values
    ('Mandie', 6, 67);
insert into Dog
    (name, age, personId)
values
    ('Zaneta', 13, 103);
insert into Dog
    (name, age, personId)
values
    ('Court', 1, 232);
insert into Dog
    (name, age, personId)
values
    ('Farrah', 9, 153);
insert into Dog
    (name, age, personId)
values
    ('Merrill', 13, 210);
insert into Dog
    (name, age, personId)
values
    ('Gertruda', 8, 37);
insert into Dog
    (name, age, personId)
values
    ('Terrell', 9, 114);
insert into Dog
    (name, age, personId)
values
    ('Beau', 6, 241);
insert into Dog
    (name, age, personId)
values
    ('Vaughn', 5, 18);
insert into Dog
    (name, age, personId)
values
    ('Renado', 7, 50);
insert into Dog
    (name, age, personId)
values
    ('Thom', 11, 23);
insert into Dog
    (name, age, personId)
values
    ('Desmund', 13, 231);
insert into Dog
    (name, age, personId)
values
    ('Harald', 12, 152);
insert into Dog
    (name, age, personId)
values
    ('Elaine', 6, 132);
insert into Dog
    (name, age, personId)
values
    ('Saloma', 11, 16);
insert into Dog
    (name, age, personId)
values
    ('Christie', 9, 165);
insert into Dog
    (name, age, personId)
values
    ('Arielle', 7, 170);
insert into Dog
    (name, age, personId)
values
    ('Matias', 11, 74);
insert into Dog
    (name, age, personId)
values
    ('Ailene', 13, 159);
insert into Dog
    (name, age, personId)
values
    ('Eustacia', 7, 3);
insert into Dog
    (name, age, personId)
values
    ('Saundra', 2, 217);
insert into Dog
    (name, age, personId)
values
    ('Taffy', 10, 234);
insert into Dog
    (name, age, personId)
values
    ('Dominic', 10, 76);
insert into Dog
    (name, age, personId)
values
    ('Steffi', 6, 242);
insert into Dog
    (name, age, personId)
values
    ('Anstice', 1, 61);
insert into Dog
    (name, age, personId)
values
    ('Carri', 1, 48);
insert into Dog
    (name, age, personId)
values
    ('Lacy', 3, 177);
insert into Dog
    (name, age, personId)
values
    ('Jami', 2, 248);
insert into Dog
    (name, age, personId)
values
    ('Harman', 12, 182);
insert into Dog
    (name, age, personId)
values
    ('Delcine', 6, 31);
insert into Dog
    (name, age, personId)
values
    ('Nevins', 4, 174);
insert into Dog
    (name, age, personId)
values
    ('Ashbey', 5, 24);
insert into Dog
    (name, age, personId)
values
    ('Harriette', 4, 180);
insert into Dog
    (name, age, personId)
values
    ('Jenna', 13, 119);
insert into Dog
    (name, age, personId)
values
    ('Amalle', 12, 147);
insert into Dog
    (name, age, personId)
values
    ('Philis', 5, 204);
insert into Dog
    (name, age, personId)
values
    ('Karola', 5, 55);
insert into Dog
    (name, age, personId)
values
    ('Oran', 3, 163);
insert into Dog
    (name, age, personId)
values
    ('Nettie', 3, 24);
insert into Dog
    (name, age, personId)
values
    ('Justino', 7, 14);
insert into Dog
    (name, age, personId)
values
    ('Daveta', 11, 126);
insert into Dog
    (name, age, personId)
values
    ('Leeland', 10, 203);
insert into Dog
    (name, age, personId)
values
    ('Glory', 13, 107);
insert into Dog
    (name, age, personId)
values
    ('Carmelia', 5, 21);
insert into Dog
    (name, age, personId)
values
    ('Prent', 4, 221);
insert into Dog
    (name, age, personId)
values
    ('Brendon', 5, 228);
insert into Dog
    (name, age, personId)
values
    ('Ham', 9, 121);
insert into Dog
    (name, age, personId)
values
    ('Herminia', 7, 194);
insert into Dog
    (name, age, personId)
values
    ('Berk', 13, 3);
insert into Dog
    (name, age, personId)
values
    ('Gloria', 4, 161);
insert into Dog
    (name, age, personId)
values
    ('Maddie', 11, 212);
insert into Dog
    (name, age, personId)
values
    ('Donia', 4, 9);
insert into Dog
    (name, age, personId)
values
    ('Hadley', 12, 14);
insert into Dog
    (name, age, personId)
values
    ('Wilden', 1, 228);
insert into Dog
    (name, age, personId)
values
    ('Conny', 7, 15);
insert into Dog
    (name, age, personId)
values
    ('Benedict', 5, 19);
insert into Dog
    (name, age, personId)
values
    ('Towney', 10, 107);
insert into Dog
    (name, age, personId)
values
    ('Sophey', 5, 24);
insert into Dog
    (name, age, personId)
values
    ('Mella', 3, 50);
insert into Dog
    (name, age, personId)
values
    ('Salim', 9, 49);
insert into Dog
    (name, age, personId)
values
    ('Annabel', 10, 223);
insert into Dog
    (name, age, personId)
values
    ('Rochell', 8, 46);
insert into Dog
    (name, age, personId)
values
    ('Lanae', 1, 56);
insert into Dog
    (name, age, personId)
values
    ('Nikolos', 13, 222);
insert into Dog
    (name, age, personId)
values
    ('Ernestus', 12, 20);
insert into Dog
    (name, age, personId)
values
    ('Garnette', 9, 110);
insert into Dog
    (name, age, personId)
values
    ('Barbara', 1, 129);
insert into Dog
    (name, age, personId)
values
    ('Essy', 4, 134);
insert into Dog
    (name, age, personId)
values
    ('Micki', 4, 183);
insert into Dog
    (name, age, personId)
values
    ('Michel', 7, 175);
insert into Dog
    (name, age, personId)
values
    ('Ring', 7, 221);
insert into Dog
    (name, age, personId)
values
    ('Karole', 9, 94);
insert into Dog
    (name, age, personId)
values
    ('Christine', 1, 13);
insert into Dog
    (name, age, personId)
values
    ('Francisca', 8, 74);
insert into Dog
    (name, age, personId)
values
    ('Adolphus', 3, 171);
insert into Dog
    (name, age, personId)
values
    ('Marv', 10, 190);
insert into Dog
    (name, age, personId)
values
    ('Ignaz', 12, 90);
insert into Dog
    (name, age, personId)
values
    ('Byrann', 2, 101);
insert into Dog
    (name, age, personId)
values
    ('Normand', 6, 107);
insert into Dog
    (name, age, personId)
values
    ('Jodi', 4, 13);
insert into Dog
    (name, age, personId)
values
    ('Nickolai', 5, 211);
insert into Dog
    (name, age, personId)
values
    ('Ortensia', 7, 99);
insert into Dog
    (name, age, personId)
values
    ('Agnese', 6, 233);
insert into Dog
    (name, age, personId)
values
    ('Joellen', 2, 184);
insert into Dog
    (name, age, personId)
values
    ('Drugi', 11, 125);
insert into Dog
    (name, age, personId)
values
    ('Amity', 6, 206);
insert into Dog
    (name, age, personId)
values
    ('Kenton', 5, 50);
insert into Dog
    (name, age, personId)
values
    ('Leontyne', 1, 102);
insert into Dog
    (name, age, personId)
values
    ('Bunnie', 6, 190);
insert into Dog
    (name, age, personId)
values
    ('Culver', 8, 9);
insert into Dog
    (name, age, personId)
values
    ('Joline', 5, 4);
insert into Dog
    (name, age, personId)
values
    ('Nerita', 6, 105);
insert into Dog
    (name, age, personId)
values
    ('Oswald', 2, 16);
insert into Dog
    (name, age, personId)
values
    ('Xylina', 7, 188);
insert into Dog
    (name, age, personId)
values
    ('Meg', 9, 234);
insert into Dog
    (name, age, personId)
values
    ('Farrel', 13, 50);
insert into Dog
    (name, age, personId)
values
    ('Diena', 1, 101);
insert into Dog
    (name, age, personId)
values
    ('Nanice', 1, 150);
insert into Dog
    (name, age, personId)
values
    ('Zabrina', 13, 29);
insert into Dog
    (name, age, personId)
values
    ('Corty', 10, 53);
insert into Dog
    (name, age, personId)
values
    ('Wolfie', 10, 237);
insert into Dog
    (name, age, personId)
values
    ('Merilee', 1, 112);
insert into Dog
    (name, age, personId)
values
    ('Ash', 10, 181);
insert into Dog
    (name, age, personId)
values
    ('Corrine', 12, 151);
insert into Dog
    (name, age, personId)
values
    ('Ida', 7, 9);
insert into Dog
    (name, age, personId)
values
    ('Beverlie', 4, 1);
insert into Dog
    (name, age, personId)
values
    ('Sheila', 2, 57);
insert into Dog
    (name, age, personId)
values
    ('Townsend', 2, 172);
insert into Dog
    (name, age, personId)
values
    ('Kristoffer', 12, 28);
insert into Dog
    (name, age, personId)
values
    ('Christie', 2, 112);
insert into Dog
    (name, age, personId)
values
    ('Irena', 10, 78);
insert into Dog
    (name, age, personId)
values
    ('Willie', 11, 55);
insert into Dog
    (name, age, personId)
values
    ('Budd', 7, 91);
insert into Dog
    (name, age, personId)
values
    ('Kaye', 5, 224);
insert into Dog
    (name, age, personId)
values
    ('Sauveur', 7, 64);
insert into Dog
    (name, age, personId)
values
    ('Rubie', 4, 213);
insert into Dog
    (name, age, personId)
values
    ('Tally', 10, 163);
insert into Dog
    (name, age, personId)
values
    ('Ranice', 4, 239);
insert into Dog
    (name, age, personId)
values
    ('Jodie', 12, 56);
insert into Dog
    (name, age, personId)
values
    ('Hurlee', 1, 149);
insert into Dog
    (name, age, personId)
values
    ('Yehudit', 5, 156);
insert into Dog
    (name, age, personId)
values
    ('Eduard', 7, 72);
insert into Dog
    (name, age, personId)
values
    ('Maris', 7, 197);
insert into Dog
    (name, age, personId)
values
    ('Elonore', 2, 16);
insert into Dog
    (name, age, personId)
values
    ('Betsy', 11, 221);
insert into Dog
    (name, age, personId)
values
    ('Dulcinea', 11, 79);
insert into Dog
    (name, age, personId)
values
    ('Natalee', 5, 69);
insert into Dog
    (name, age, personId)
values
    ('Mathilda', 10, 159);
insert into Dog
    (name, age, personId)
values
    ('Alfonse', 7, 32);
insert into Dog
    (name, age, personId)
values
    ('Sol', 3, 4);
insert into Dog
    (name, age, personId)
values
    ('Marga', 4, 41);
insert into Dog
    (name, age, personId)
values
    ('L;urette', 1, 76);
insert into Dog
    (name, age, personId)
values
    ('Heath', 8, 139);
insert into Dog
    (name, age, personId)
values
    ('Caty', 9, 88);
insert into Dog
    (name, age, personId)
values
    ('Murry', 1, 21);
insert into Dog
    (name, age, personId)
values
    ('Gunilla', 12, 18);
insert into Dog
    (name, age, personId)
values
    ('Walker', 6, 51);
insert into Dog
    (name, age, personId)
values
    ('Arabele', 7, 186);
insert into Dog
    (name, age, personId)
values
    ('Cherlyn', 7, 29);
insert into Dog
    (name, age, personId)
values
    ('Maryann', 5, 94);
insert into Dog
    (name, age, personId)
values
    ('Tony', 11, 189);
insert into Dog
    (name, age, personId)
values
    ('Alberta', 8, 186);
insert into Dog
    (name, age, personId)
values
    ('Gilberta', 10, 155);
insert into Dog
    (name, age, personId)
values
    ('Eudora', 11, 32);
insert into Dog
    (name, age, personId)
values
    ('Nicol', 3, 49);
insert into Dog
    (name, age, personId)
values
    ('Shandee', 8, 17);
insert into Dog
    (name, age, personId)
values
    ('Rahel', 8, 80);
insert into Dog
    (name, age, personId)
values
    ('Rebecca', 11, 224);
insert into Dog
    (name, age, personId)
values
    ('Felita', 3, 197);
insert into Dog
    (name, age, personId)
values
    ('Antoinette', 7, 149);
insert into Dog
    (name, age, personId)
values
    ('Olimpia', 12, 243);
insert into Dog
    (name, age, personId)
values
    ('Gusella', 8, 141);
insert into Dog
    (name, age, personId)
values
    ('Cleavland', 11, 196);
insert into Dog
    (name, age, personId)
values
    ('Wake', 10, 61);
insert into Dog
    (name, age, personId)
values
    ('Morgen', 13, 227);
insert into Dog
    (name, age, personId)
values
    ('Mariette', 11, 138);
insert into Dog
    (name, age, personId)
values
    ('Shandie', 3, 2);
insert into Dog
    (name, age, personId)
values
    ('Eugene', 5, 157);
insert into Dog
    (name, age, personId)
values
    ('Kennan', 13, 92);
insert into Dog
    (name, age, personId)
values
    ('Christoph', 13, 174);
insert into Dog
    (name, age, personId)
values
    ('Elisabet', 5, 62);
insert into Dog
    (name, age, personId)
values
    ('Dacey', 6, 215);
insert into Dog
    (name, age, personId)
values
    ('Ivette', 7, 32);
insert into Dog
    (name, age, personId)
values
    ('Thaddeus', 10, 230);
insert into Dog
    (name, age, personId)
values
    ('Lazar', 6, 111);
insert into Dog
    (name, age, personId)
values
    ('Wendi', 4, 223);
insert into Dog
    (name, age, personId)
values
    ('Halsy', 10, 246);
insert into Dog
    (name, age, personId)
values
    ('Dode', 12, 73);
insert into Dog
    (name, age, personId)
values
    ('Hamlen', 10, 226);
insert into Dog
    (name, age, personId)
values
    ('Alec', 4, 29);
insert into Dog
    (name, age, personId)
values
    ('Isabella', 13, 204);
insert into Dog
    (name, age, personId)
values
    ('Lezley', 12, 24);
insert into Dog
    (name, age, personId)
values
    ('Eden', 7, 198);
insert into Dog
    (name, age, personId)
values
    ('Agretha', 9, 236);
insert into Dog
    (name, age, personId)
values
    ('Fan', 7, 215);
insert into Dog
    (name, age, personId)
values
    ('Diana', 4, 25);
insert into Dog
    (name, age, personId)
values
    ('Thia', 2, 225);
insert into Dog
    (name, age, personId)
values
    ('Hewitt', 1, 74);
insert into Dog
    (name, age, personId)
values
    ('Daveta', 5, 42);
insert into Dog
    (name, age, personId)
values
    ('Stewart', 12, 86);
insert into Dog
    (name, age, personId)
values
    ('Jenny', 6, 165);
insert into Dog
    (name, age, personId)
values
    ('Andee', 3, 135);
insert into Dog
    (name, age, personId)
values
    ('Charissa', 6, 89);
insert into Dog
    (name, age, personId)
values
    ('Violetta', 13, 152);
insert into Dog
    (name, age, personId)
values
    ('Bertie', 9, 223);
insert into Dog
    (name, age, personId)
values
    ('Christabella', 8, 204);
insert into Dog
    (name, age, personId)
values
    ('Chevalier', 10, 37);
insert into Dog
    (name, age, personId)
values
    ('Madalena', 1, 67);
insert into Dog
    (name, age, personId)
values
    ('Seumas', 7, 100);
insert into Dog
    (name, age, personId)
values
    ('Evelina', 9, 198);
insert into Dog
    (name, age, personId)
values
    ('Rozamond', 4, 3);
insert into Dog
    (name, age, personId)
values
    ('Berkie', 7, 223);
insert into Dog
    (name, age, personId)
values
    ('Percival', 1, 143);
insert into Dog
    (name, age, personId)
values
    ('Bruce', 5, 240);
insert into Dog
    (name, age, personId)
values
    ('Charlotte', 1, 88);
insert into Dog
    (name, age, personId)
values
    ('Rafaelia', 12, 121);
insert into Dog
    (name, age, personId)
values
    ('Germain', 1, 149);
insert into Dog
    (name, age, personId)
values
    ('Glory', 8, 241);
insert into Dog
    (name, age, personId)
values
    ('Rickey', 10, 136);
insert into Dog
    (name, age, personId)
values
    ('Linnie', 9, 73);
insert into Dog
    (name, age, personId)
values
    ('Kandace', 2, 148);
insert into Dog
    (name, age, personId)
values
    ('Lou', 3, 47);
insert into Dog
    (name, age, personId)
values
    ('Moore', 2, 192);
insert into Dog
    (name, age, personId)
values
    ('Tillie', 5, 249);
insert into Dog
    (name, age, personId)
values
    ('Hetty', 12, 247);
insert into Dog
    (name, age, personId)
values
    ('Jacinta', 4, 101);
insert into Dog
    (name, age, personId)
values
    ('Kirby', 11, 21);
insert into Dog
    (name, age, personId)
values
    ('Lars', 11, 53);
insert into Dog
    (name, age, personId)
values
    ('Kerry', 2, 50);
insert into Dog
    (name, age, personId)
values
    ('Ema', 1, 53);
insert into Dog
    (name, age, personId)
values
    ('Dusty', 9, 58);
insert into Dog
    (name, age, personId)
values
    ('Ree', 10, 114);
insert into Dog
    (name, age, personId)
values
    ('Barb', 13, 179);
insert into Dog
    (name, age, personId)
values
    ('Jocko', 6, 26);
insert into Dog
    (name, age, personId)
values
    ('Tomlin', 9, 63);
insert into Dog
    (name, age, personId)
values
    ('Jared', 1, 3);
insert into Dog
    (name, age, personId)
values
    ('Waneta', 6, 46);
insert into Dog
    (name, age, personId)
values
    ('Zola', 9, 224);
insert into Dog
    (name, age, personId)
values
    ('Zak', 13, 161);
insert into Dog
    (name, age, personId)
values
    ('Leon', 13, 233);
insert into Dog
    (name, age, personId)
values
    ('Krishna', 10, 27);
insert into Dog
    (name, age, personId)
values
    ('Arlyne', 7, 161);
insert into Dog
    (name, age, personId)
values
    ('Thom', 11, 192);
insert into Dog
    (name, age, personId)
values
    ('Stace', 12, 39);
insert into Dog
    (name, age, personId)
values
    ('Abbe', 3, 111);
insert into Dog
    (name, age, personId)
values
    ('Christine', 11, 186);
insert into Dog
    (name, age, personId)
values
    ('Barty', 13, 231);
insert into Dog
    (name, age, personId)
values
    ('Ciel', 9, 141);
insert into Dog
    (name, age, personId)
values
    ('Olav', 2, 8);
insert into Dog
    (name, age, personId)
values
    ('Ilyssa', 12, 143);
insert into Dog
    (name, age, personId)
values
    ('Anstice', 13, 206);
insert into Dog
    (name, age, personId)
values
    ('Jerrine', 10, 139);
insert into Dog
    (name, age, personId)
values
    ('Emmott', 10, 143);
insert into Dog
    (name, age, personId)
values
    ('Vanny', 13, 177);
insert into Dog
    (name, age, personId)
values
    ('Letitia', 9, 154);
insert into Dog
    (name, age, personId)
values
    ('Rollo', 13, 94);
insert into Dog
    (name, age, personId)
values
    ('Elnore', 9, 209);
insert into Dog
    (name, age, personId)
values
    ('Iris', 3, 144);
insert into Dog
    (name, age, personId)
values
    ('Allsun', 6, 142);
insert into Dog
    (name, age, personId)
values
    ('Trudy', 2, 67);
insert into Dog
    (name, age, personId)
values
    ('Anatol', 12, 68);
insert into Dog
    (name, age, personId)
values
    ('Sherri', 11, 43);
insert into Dog
    (name, age, personId)
values
    ('Penrod', 8, 184);
insert into Dog
    (name, age, personId)
values
    ('Bren', 9, 204);
insert into Dog
    (name, age, personId)
values
    ('Daphne', 2, 54);
insert into Dog
    (name, age, personId)
values
    ('Georgie', 2, 250);
insert into Dog
    (name, age, personId)
values
    ('Ingaberg', 10, 196);
insert into Dog
    (name, age, personId)
values
    ('Charles', 3, 248);
insert into Dog
    (name, age, personId)
values
    ('Gregorius', 7, 51);
insert into Dog
    (name, age, personId)
values
    ('Tami', 13, 138);
insert into Dog
    (name, age, personId)
values
    ('Rebbecca', 12, 6);
insert into Dog
    (name, age, personId)
values
    ('Corabel', 13, 4);
insert into Dog
    (name, age, personId)
values
    ('Genvieve', 11, 214);
insert into Dog
    (name, age, personId)
values
    ('Borg', 9, 17);
insert into Dog
    (name, age, personId)
values
    ('Berti', 3, 74);
insert into Dog
    (name, age, personId)
values
    ('Vivie', 11, 141);
insert into Dog
    (name, age, personId)
values
    ('Wyatt', 6, 155);
insert into Dog
    (name, age, personId)
values
    ('Fin', 12, 160);
insert into Dog
    (name, age, personId)
values
    ('Weidar', 8, 72);
insert into Dog
    (name, age, personId)
values
    ('Ad', 8, 36);
insert into Dog
    (name, age, personId)
values
    ('Analise', 10, 20);
insert into Dog
    (name, age, personId)
values
    ('Erinna', 11, 35);
insert into Dog
    (name, age, personId)
values
    ('Jermain', 1, 54);
insert into Dog
    (name, age, personId)
values
    ('Leda', 2, 8);
insert into Dog
    (name, age, personId)
values
    ('Rolph', 1, 7);
insert into Dog
    (name, age, personId)
values
    ('Janessa', 4, 31);
insert into Dog
    (name, age, personId)
values
    ('Noel', 13, 64);
insert into Dog
    (name, age, personId)
values
    ('Emlyn', 3, 196);
insert into Dog
    (name, age, personId)
values
    ('Flint', 10, 248);
insert into Dog
    (name, age, personId)
values
    ('Giana', 3, 146);
insert into Dog
    (name, age, personId)
values
    ('Dimitri', 12, 187);
insert into Dog
    (name, age, personId)
values
    ('Cicily', 5, 193);
insert into Dog
    (name, age, personId)
values
    ('Ellynn', 5, 216);
insert into Dog
    (name, age, personId)
values
    ('Rora', 10, 32);
insert into Dog
    (name, age, personId)
values
    ('Crin', 7, 56);
insert into Dog
    (name, age, personId)
values
    ('Helyn', 12, 175);
insert into Dog
    (name, age, personId)
values
    ('Maddi', 3, 209);
insert into Dog
    (name, age, personId)
values
    ('Kalli', 6, 182);
insert into Dog
    (name, age, personId)
values
    ('Raine', 7, 155);
insert into Dog
    (name, age, personId)
values
    ('Jeni', 6, 45);
insert into Dog
    (name, age, personId)
values
    ('Leonerd', 4, 176);
insert into Dog
    (name, age, personId)
values
    ('Pauly', 9, 112);
insert into Dog
    (name, age, personId)
values
    ('Drew', 2, 55);
insert into Dog
    (name, age, personId)
values
    ('Ruthie', 11, 125);
insert into Dog
    (name, age, personId)
values
    ('Ibbie', 5, 142);
insert into Dog
    (name, age, personId)
values
    ('Moyna', 6, 112);
insert into Dog
    (name, age, personId)
values
    ('Agata', 1, 43);
insert into Dog
    (name, age, personId)
values
    ('Opalina', 7, 198);
insert into Dog
    (name, age, personId)
values
    ('Dante', 11, 103);
insert into Dog
    (name, age, personId)
values
    ('Seumas', 13, 109);
insert into Dog
    (name, age, personId)
values
    ('Barty', 6, 46);
insert into Dog
    (name, age, personId)
values
    ('Kylen', 6, 201);
insert into Dog
    (name, age, personId)
values
    ('Shandeigh', 1, 228);
insert into Dog
    (name, age, personId)
values
    ('Gard', 2, 144);
insert into Dog
    (name, age, personId)
values
    ('Lucas', 11, 31);
insert into Dog
    (name, age, personId)
values
    ('Tobe', 4, 133);
insert into Dog
    (name, age, personId)
values
    ('Rowan', 7, 176);
insert into Dog
    (name, age, personId)
values
    ('Shurlock', 2, 36);
insert into Dog
    (name, age, personId)
values
    ('Ewart', 12, 56);
insert into Dog
    (name, age, personId)
values
    ('Shea', 9, 174);
insert into Dog
    (name, age, personId)
values
    ('Herve', 4, 77);
insert into Dog
    (name, age, personId)
values
    ('Kendall', 3, 96);
insert into Dog
    (name, age, personId)
values
    ('Carina', 5, 236);
insert into Dog
    (name, age, personId)
values
    ('Margarita', 3, 232);
insert into Dog
    (name, age, personId)
values
    ('Timothee', 1, 184);
insert into Dog
    (name, age, personId)
values
    ('Jamesy', 11, 37);
insert into Dog
    (name, age, personId)
values
    ('Oberon', 2, 50);
insert into Dog
    (name, age, personId)
values
    ('Biron', 6, 147);
insert into Dog
    (name, age, personId)
values
    ('Rubin', 6, 91);
insert into Dog
    (name, age, personId)
values
    ('Damara', 4, 40);
insert into Dog
    (name, age, personId)
values
    ('Joletta', 13, 49);
insert into Dog
    (name, age, personId)
values
    ('Constantine', 4, 205);
insert into Dog
    (name, age, personId)
values
    ('Lucilia', 4, 156);
insert into Dog
    (name, age, personId)
values
    ('Amble', 9, 136);
insert into Dog
    (name, age, personId)
values
    ('Nataline', 7, 34);
insert into Dog
    (name, age, personId)
values
    ('Lesley', 6, 216);
insert into Dog
    (name, age, personId)
values
    ('Quentin', 5, 41);
insert into Dog
    (name, age, personId)
values
    ('Enrico', 3, 186);
insert into Dog
    (name, age, personId)
values
    ('Ruthy', 6, 227);
insert into Dog
    (name, age, personId)
values
    ('Denney', 4, 111);
insert into Dog
    (name, age, personId)
values
    ('Madge', 11, 142);
insert into Dog
    (name, age, personId)
values
    ('Joshua', 4, 31);
insert into Dog
    (name, age, personId)
values
    ('Forrest', 10, 226);
insert into Dog
    (name, age, personId)
values
    ('Cariotta', 10, 190);
insert into Dog
    (name, age, personId)
values
    ('Celene', 13, 10);
insert into Dog
    (name, age, personId)
values
    ('Bertrand', 11, 27);
insert into Dog
    (name, age, personId)
values
    ('Hazel', 3, 204);
insert into Dog
    (name, age, personId)
values
    ('Mignonne', 4, 204);
insert into Dog
    (name, age, personId)
values
    ('Fletch', 9, 14);
insert into Dog
    (name, age, personId)
values
    ('Eulalie', 8, 108);
insert into Dog
    (name, age, personId)
values
    ('Massimiliano', 4, 123);
insert into Dog
    (name, age, personId)
values
    ('Averyl', 12, 154);
insert into Dog
    (name, age, personId)
values
    ('Nell', 7, 46);
insert into Dog
    (name, age, personId)
values
    ('Banky', 13, 237);
insert into Dog
    (name, age, personId)
values
    ('Pierette', 4, 172);
insert into Dog
    (name, age, personId)
values
    ('Odelia', 12, 79);
insert into Dog
    (name, age, personId)
values
    ('Jerry', 12, 11);
insert into Dog
    (name, age, personId)
values
    ('Lemar', 9, 123);
insert into Dog
    (name, age, personId)
values
    ('Arlana', 6, 227);
insert into Dog
    (name, age, personId)
values
    ('Katha', 6, 103);
insert into Dog
    (name, age, personId)
values
    ('Giacobo', 7, 182);
insert into Dog
    (name, age, personId)
values
    ('Tammy', 11, 191);
insert into Dog
    (name, age, personId)
values
    ('Coreen', 3, 132);
insert into Dog
    (name, age, personId)
values
    ('Kippy', 12, 94);
insert into Dog
    (name, age, personId)
values
    ('Bathsheba', 2, 23);
insert into Dog
    (name, age, personId)
values
    ('Leonard', 9, 141);
insert into Dog
    (name, age, personId)
values
    ('Johnathon', 7, 20);
insert into Dog
    (name, age, personId)
values
    ('Jakie', 13, 90);
insert into Dog
    (name, age, personId)
values
    ('Magda', 8, 44);
insert into Dog
    (name, age, personId)
values
    ('Louisa', 6, 170);
insert into Dog
    (name, age, personId)
values
    ('Skipp', 4, 130);
insert into Dog
    (name, age, personId)
values
    ('Olive', 13, 120);
insert into Dog
    (name, age, personId)
values
    ('Roshelle', 13, 16);
insert into Dog
    (name, age, personId)
values
    ('Ingram', 6, 142);
insert into Dog
    (name, age, personId)
values
    ('Udale', 13, 168);
insert into Dog
    (name, age, personId)
values
    ('Inglebert', 9, 112);
insert into Dog
    (name, age, personId)
values
    ('Trish', 7, 160);
insert into Dog
    (name, age, personId)
values
    ('Aloin', 11, 203);
insert into Dog
    (name, age, personId)
values
    ('Jaquelin', 5, 214);
insert into Dog
    (name, age, personId)
values
    ('Dagny', 6, 23);
insert into Dog
    (name, age, personId)
values
    ('Waldon', 13, 86);
insert into Dog
    (name, age, personId)
values
    ('Jarvis', 11, 43);
insert into Dog
    (name, age, personId)
values
    ('Marsha', 5, 205);
insert into Dog
    (name, age, personId)
values
    ('Kalil', 2, 100);
insert into Dog
    (name, age, personId)
values
    ('Talbert', 1, 51);
insert into Dog
    (name, age, personId)
values
    ('Gabrielle', 3, 23);
insert into Dog
    (name, age, personId)
values
    ('Cedric', 2, 205);
insert into Dog
    (name, age, personId)
values
    ('Farris', 1, 224);
insert into Dog
    (name, age, personId)
values
    ('Guthrey', 1, 168);
insert into Dog
    (name, age, personId)
values
    ('Pancho', 2, 214);
insert into Dog
    (name, age, personId)
values
    ('Hardy', 11, 45);
insert into Dog
    (name, age, personId)
values
    ('David', 4, 112);
insert into Dog
    (name, age, personId)
values
    ('Fowler', 7, 212);
insert into Dog
    (name, age, personId)
values
    ('Goldi', 13, 180);
insert into Dog
    (name, age, personId)
values
    ('Gothart', 5, 71);
insert into Dog
    (name, age, personId)
values
    ('Rea', 2, 20);
insert into Dog
    (name, age, personId)
values
    ('Zarah', 4, 225);
insert into Dog
    (name, age, personId)
values
    ('Klement', 7, 140);
insert into Dog
    (name, age, personId)
values
    ('Harrie', 11, 57);
insert into Dog
    (name, age, personId)
values
    ('Blanche', 13, 222);
insert into Dog
    (name, age, personId)
values
    ('Taite', 12, 156);
insert into Dog
    (name, age, personId)
values
    ('Gladys', 1, 28);
insert into Dog
    (name, age, personId)
values
    ('Neel', 9, 46);
insert into Dog
    (name, age, personId)
values
    ('Quinn', 2, 75);
insert into Dog
    (name, age, personId)
values
    ('Hinda', 6, 55);
insert into Dog
    (name, age, personId)
values
    ('Carleton', 12, 249);
insert into Dog
    (name, age, personId)
values
    ('Baird', 10, 119);
insert into Dog
    (name, age, personId)
values
    ('Kimberley', 3, 12);
insert into Dog
    (name, age, personId)
values
    ('Jerri', 13, 232);
insert into Dog
    (name, age, personId)
values
    ('Billye', 2, 215);
insert into Dog
    (name, age, personId)
values
    ('Anjanette', 5, 120);
insert into Dog
    (name, age, personId)
values
    ('Jim', 1, 10);
insert into Dog
    (name, age, personId)
values
    ('Giuseppe', 11, 178);
insert into Dog
    (name, age, personId)
values
    ('Shirlene', 13, 38);
insert into Dog
    (name, age, personId)
values
    ('Karlotta', 3, 113);
insert into Dog
    (name, age, personId)
values
    ('Bert', 1, 47);
insert into Dog
    (name, age, personId)
values
    ('Remy', 6, 82);
insert into Dog
    (name, age, personId)
values
    ('Jody', 1, 36);
insert into Dog
    (name, age, personId)
values
    ('Frannie', 8, 46);
insert into Dog
    (name, age, personId)
values
    ('Reider', 1, 51);
insert into Dog
    (name, age, personId)
values
    ('Job', 4, 48);
insert into Dog
    (name, age, personId)
values
    ('Vaughn', 1, 19);
insert into Dog
    (name, age, personId)
values
    ('Max', 13, 154);
insert into Dog
    (name, age, personId)
values
    ('Portie', 9, 250);
insert into Dog
    (name, age, personId)
values
    ('Minni', 12, 154);
insert into Dog
    (name, age, personId)
values
    ('Tamqrah', 10, 65);
insert into Dog
    (name, age, personId)
values
    ('Fidelia', 9, 20);
insert into Dog
    (name, age, personId)
values
    ('Nicoli', 7, 118);
insert into Dog
    (name, age, personId)
values
    ('Gert', 6, 238);
insert into Dog
    (name, age, personId)
values
    ('Normy', 1, 193);
insert into Dog
    (name, age, personId)
values
    ('Louis', 8, 156);
insert into Dog
    (name, age, personId)
values
    ('Evered', 13, 178);
insert into Dog
    (name, age, personId)
values
    ('Mirella', 2, 243);
insert into Dog
    (name, age, personId)
values
    ('Jenna', 4, 184);
insert into Dog
    (name, age, personId)
values
    ('Stanley', 7, 178);
insert into Dog
    (name, age, personId)
values
    ('Shane', 7, 95);
insert into Dog
    (name, age, personId)
values
    ('Ivonne', 6, 107);
insert into Dog
    (name, age, personId)
values
    ('Francesco', 3, 233);
insert into Dog
    (name, age, personId)
values
    ('Marisa', 2, 148);
insert into Dog
    (name, age, personId)
values
    ('Bent', 11, 44);
insert into Dog
    (name, age, personId)
values
    ('Oralla', 7, 114);
insert into Dog
    (name, age, personId)
values
    ('Louisa', 2, 202);
insert into Dog
    (name, age, personId)
values
    ('Barthel', 2, 111);
insert into Dog
    (name, age, personId)
values
    ('Ottilie', 13, 21);
insert into Dog
    (name, age, personId)
values
    ('Layney', 4, 234);
insert into Dog
    (name, age, personId)
values
    ('Tonye', 6, 237);
insert into Dog
    (name, age, personId)
values
    ('Drucill', 12, 79);
insert into Dog
    (name, age, personId)
values
    ('Sondra', 11, 70);
insert into Dog
    (name, age, personId)
values
    ('Nance', 5, 202);
insert into Dog
    (name, age, personId)
values
    ('Kati', 4, 66);
insert into Dog
    (name, age, personId)
values
    ('Vaughan', 13, 118);
insert into Dog
    (name, age, personId)
values
    ('Gal', 8, 245);
insert into Dog
    (name, age, personId)
values
    ('Roberto', 8, 247);
insert into Dog
    (name, age, personId)
values
    ('Juli', 10, 30);
insert into Dog
    (name, age, personId)
values
    ('Jacquelynn', 3, 134);
insert into Dog
    (name, age, personId)
values
    ('Percival', 7, 91);
insert into Dog
    (name, age, personId)
values
    ('Penn', 11, 13);
insert into Dog
    (name, age, personId)
values
    ('Eddi', 4, 41);
insert into Dog
    (name, age, personId)
values
    ('Gregorius', 11, 149);
insert into Dog
    (name, age, personId)
values
    ('Gerti', 1, 130);
insert into Dog
    (name, age, personId)
values
    ('Ev', 8, 189);
insert into Dog
    (name, age, personId)
values
    ('Sharai', 5, 25);
insert into Dog
    (name, age, personId)
values
    ('Maude', 3, 230);
insert into Dog
    (name, age, personId)
values
    ('Chery', 1, 149);
insert into Dog
    (name, age, personId)
values
    ('Clemmy', 8, 194);
insert into Dog
    (name, age, personId)
values
    ('Kessia', 8, 55);
insert into Dog
    (name, age, personId)
values
    ('Ignace', 4, 139);
insert into Dog
    (name, age, personId)
values
    ('Gwennie', 4, 75);
insert into Dog
    (name, age, personId)
values
    ('Perl', 11, 162);
insert into Dog
    (name, age, personId)
values
    ('Trudy', 11, 17);
insert into Dog
    (name, age, personId)
values
    ('Mandie', 10, 172);
insert into Dog
    (name, age, personId)
values
    ('Clint', 10, 82);
insert into Dog
    (name, age, personId)
values
    ('Shane', 7, 213);
insert into Dog
    (name, age, personId)
values
    ('Rancell', 3, 1);
insert into Dog
    (name, age, personId)
values
    ('Andrej', 2, 218);
insert into Dog
    (name, age, personId)
values
    ('Hugo', 11, 29);
insert into Dog
    (name, age, personId)
values
    ('Vinny', 5, 124);
insert into Dog
    (name, age, personId)
values
    ('Tristam', 11, 228);
insert into Dog
    (name, age, personId)
values
    ('Jody', 5, 105);
insert into Dog
    (name, age, personId)
values
    ('Benyamin', 10, 218);
insert into Dog
    (name, age, personId)
values
    ('Thorstein', 4, 72);
insert into Dog
    (name, age, personId)
values
    ('Hersh', 5, 114);
insert into Dog
    (name, age, personId)
values
    ('Henriette', 11, 116);
insert into Dog
    (name, age, personId)
values
    ('Sarena', 10, 49);
insert into Dog
    (name, age, personId)
values
    ('Marris', 7, 215);
insert into Dog
    (name, age, personId)
values
    ('Magda', 8, 132);
insert into Dog
    (name, age, personId)
values
    ('Darcie', 1, 236);
insert into Dog
    (name, age, personId)
values
    ('Duff', 13, 138);
insert into Dog
    (name, age, personId)
values
    ('Danna', 6, 33);
insert into Dog
    (name, age, personId)
values
    ('Marijo', 3, 86);
insert into Dog
    (name, age, personId)
values
    ('Pauly', 4, 42);
insert into Dog
    (name, age, personId)
values
    ('Roxanne', 11, 78);
insert into Dog
    (name, age, personId)
values
    ('Ronica', 5, 214);
insert into Dog
    (name, age, personId)
values
    ('Melva', 9, 239);
insert into Dog
    (name, age, personId)
values
    ('Karia', 2, 16);
insert into Dog
    (name, age, personId)
values
    ('Aurelea', 2, 213);
insert into Dog
    (name, age, personId)
values
    ('Sheena', 2, 231);
insert into Dog
    (name, age, personId)
values
    ('Billie', 3, 95);
insert into Dog
    (name, age, personId)
values
    ('Rivalee', 6, 244);
insert into Dog
    (name, age, personId)
values
    ('Lynelle', 8, 154);
insert into Dog
    (name, age, personId)
values
    ('Mechelle', 11, 247);
insert into Dog
    (name, age, personId)
values
    ('Devan', 13, 26);
insert into Dog
    (name, age, personId)
values
    ('Darius', 2, 14);
insert into Dog
    (name, age, personId)
values
    ('Amy', 11, 183);
insert into Dog
    (name, age, personId)
values
    ('Jermayne', 1, 148);
insert into Dog
    (name, age, personId)
values
    ('Jared', 10, 238);
insert into Dog
    (name, age, personId)
values
    ('Lianna', 6, 221);
insert into Dog
    (name, age, personId)
values
    ('Tabb', 13, 140);
insert into Dog
    (name, age, personId)
values
    ('Juanita', 13, 99);
insert into Dog
    (name, age, personId)
values
    ('Jocelyne', 2, 212);
insert into Dog
    (name, age, personId)
values
    ('Fidelio', 7, 126);
insert into Dog
    (name, age, personId)
values
    ('Yelena', 12, 250);
insert into Dog
    (name, age, personId)
values
    ('Maryann', 13, 115);
insert into Dog
    (name, age, personId)
values
    ('Mallory', 10, 110);
insert into Dog
    (name, age, personId)
values
    ('Bobbe', 5, 206);
insert into Dog
    (name, age, personId)
values
    ('Koral', 5, 180);
insert into Dog
    (name, age, personId)
values
    ('Connor', 7, 248);
insert into Dog
    (name, age, personId)
values
    ('Honey', 12, 7);
insert into Dog
    (name, age, personId)
values
    ('Debbie', 1, 180);
insert into Dog
    (name, age, personId)
values
    ('Mayer', 10, 141);
insert into Dog
    (name, age, personId)
values
    ('Anabella', 9, 149);
insert into Dog
    (name, age, personId)
values
    ('Davida', 8, 228);
insert into Dog
    (name, age, personId)
values
    ('Virgina', 12, 36);
insert into Dog
    (name, age, personId)
values
    ('Clayson', 5, 55);
insert into Dog
    (name, age, personId)
values
    ('Dietrich', 4, 226);
insert into Dog
    (name, age, personId)
values
    ('Franklyn', 4, 104);
insert into Dog
    (name, age, personId)
values
    ('Briano', 10, 223);
insert into Dog
    (name, age, personId)
values
    ('Gayla', 1, 50);
insert into Dog
    (name, age, personId)
values
    ('Violante', 10, 127);
insert into Dog
    (name, age, personId)
values
    ('Amil', 7, 123);
insert into Dog
    (name, age, personId)
values
    ('Bellanca', 6, 63);
insert into Dog
    (name, age, personId)
values
    ('Geoffry', 9, 10);
insert into Dog
    (name, age, personId)
values
    ('Adelaida', 12, 20);
insert into Dog
    (name, age, personId)
values
    ('Roarke', 13, 184);
insert into Dog
    (name, age, personId)
values
    ('Ruy', 11, 112);
insert into Dog
    (name, age, personId)
values
    ('Britta', 4, 8);
insert into Dog
    (name, age, personId)
values
    ('Roselin', 12, 47);
insert into Dog
    (name, age, personId)
values
    ('Jerrie', 12, 11);
insert into Dog
    (name, age, personId)
values
    ('Orella', 6, 202);
insert into Dog
    (name, age, personId)
values
    ('Marchall', 9, 44);
insert into Dog
    (name, age, personId)
values
    ('Mallory', 4, 88);
insert into Dog
    (name, age, personId)
values
    ('Teresita', 3, 72);
insert into Dog
    (name, age, personId)
values
    ('Port', 8, 147);
insert into Dog
    (name, age, personId)
values
    ('Ricki', 12, 73);
insert into Dog
    (name, age, personId)
values
    ('Marlo', 9, 179);
insert into Dog
    (name, age, personId)
values
    ('Shepard', 13, 129);
insert into Dog
    (name, age, personId)
values
    ('Rivalee', 8, 237);
insert into Dog
    (name, age, personId)
values
    ('Flemming', 12, 106);
insert into Dog
    (name, age, personId)
values
    ('Ado', 12, 175);
insert into Dog
    (name, age, personId)
values
    ('Leola', 9, 57);
insert into Dog
    (name, age, personId)
values
    ('Etan', 9, 68);
insert into Dog
    (name, age, personId)
values
    ('Faydra', 5, 27);
insert into Dog
    (name, age, personId)
values
    ('Brittne', 10, 30);
insert into Dog
    (name, age, personId)
values
    ('Sarajane', 6, 176);
insert into Dog
    (name, age, personId)
values
    ('Bern', 12, 54);
insert into Dog
    (name, age, personId)
values
    ('Freddi', 10, 32);
insert into Dog
    (name, age, personId)
values
    ('Gilli', 12, 235);
insert into Dog
    (name, age, personId)
values
    ('Eal', 9, 152);
insert into Dog
    (name, age, personId)
values
    ('Abagail', 13, 106);
insert into Dog
    (name, age, personId)
values
    ('Charla', 13, 44);
insert into Dog
    (name, age, personId)
values
    ('Sallee', 4, 68);
insert into Dog
    (name, age, personId)
values
    ('Norman', 3, 238);
insert into Dog
    (name, age, personId)
values
    ('Laney', 3, 163);
insert into Dog
    (name, age, personId)
values
    ('Layne', 9, 193);
insert into Dog
    (name, age, personId)
values
    ('Gal', 6, 173);
insert into Dog
    (name, age, personId)
values
    ('Gusta', 1, 211);
insert into Dog
    (name, age, personId)
values
    ('Brigg', 4, 173);
insert into Dog
    (name, age, personId)
values
    ('Silvano', 1, 201);
insert into Dog
    (name, age, personId)
values
    ('Arty', 12, 198);
insert into Dog
    (name, age, personId)
values
    ('Cayla', 1, 33);
insert into Dog
    (name, age, personId)
values
    ('Dasya', 1, 177);
insert into Dog
    (name, age, personId)
values
    ('Shelby', 6, 6);
insert into Dog
    (name, age, personId)
values
    ('Enrika', 11, 34);
insert into Dog
    (name, age, personId)
values
    ('Bryan', 13, 31);
insert into Dog
    (name, age, personId)
values
    ('Harmony', 9, 167);
insert into Dog
    (name, age, personId)
values
    ('Ludvig', 7, 44);
insert into Dog
    (name, age, personId)
values
    ('Darbee', 10, 19);
insert into Dog
    (name, age, personId)
values
    ('Alaster', 10, 102);
insert into Dog
    (name, age, personId)
values
    ('Karlie', 3, 59);
insert into Dog
    (name, age, personId)
values
    ('Keefer', 12, 156);
insert into Dog
    (name, age, personId)
values
    ('Clio', 13, 221);
insert into Dog
    (name, age, personId)
values
    ('Alexio', 11, 102);
insert into Dog
    (name, age, personId)
values
    ('Lorelle', 7, 126);
insert into Dog
    (name, age, personId)
values
    ('Charo', 2, 128);
insert into Dog
    (name, age, personId)
values
    ('Anna-diane', 1, 206);
insert into Dog
    (name, age, personId)
values
    ('Any', 7, 69);
insert into Dog
    (name, age, personId)
values
    ('Lezley', 5, 113);
insert into Dog
    (name, age, personId)
values
    ('Marin', 6, 57);
insert into Dog
    (name, age, personId)
values
    ('Hermione', 7, 173);
insert into Dog
    (name, age, personId)
values
    ('Hendrik', 12, 223);
insert into Dog
    (name, age, personId)
values
    ('Piggy', 12, 149);
insert into Dog
    (name, age, personId)
values
    ('Rasla', 1, 50);
insert into Dog
    (name, age, personId)
values
    ('Blinnie', 3, 8);
insert into Dog
    (name, age, personId)
values
    ('Erik', 5, 167);
insert into Dog
    (name, age, personId)
values
    ('Kati', 5, 15);
insert into Dog
    (name, age, personId)
values
    ('Raphael', 12, 69);
insert into Dog
    (name, age, personId)
values
    ('Carlie', 12, 211);
insert into Dog
    (name, age, personId)
values
    ('Marcile', 11, 50);
insert into Dog
    (name, age, personId)
values
    ('Eada', 2, 55);
insert into Dog
    (name, age, personId)
values
    ('Lorelle', 3, 215);
insert into Dog
    (name, age, personId)
values
    ('Genevieve', 1, 5);
insert into Dog
    (name, age, personId)
values
    ('Juliette', 8, 36);
insert into Dog
    (name, age, personId)
values
    ('Ernestine', 4, 102);
insert into Dog
    (name, age, personId)
values
    ('Zahara', 10, 224);
insert into Dog
    (name, age, personId)
values
    ('Kata', 2, 178);
insert into Dog
    (name, age, personId)
values
    ('Brit', 1, 134);
insert into Dog
    (name, age, personId)
values
    ('Clint', 8, 13);
insert into Dog
    (name, age, personId)
values
    ('Dulcine', 11, 242);
insert into Dog
    (name, age, personId)
values
    ('Tillie', 2, 131);
insert into Dog
    (name, age, personId)
values
    ('Charin', 2, 182);
insert into Dog
    (name, age, personId)
values
    ('Cornell', 7, 112);
insert into Dog
    (name, age, personId)
values
    ('Tressa', 7, 218);
insert into Dog
    (name, age, personId)
values
    ('Tarrah', 2, 210);
insert into Dog
    (name, age, personId)
values
    ('Charisse', 10, 125);
insert into Dog
    (name, age, personId)
values
    ('Rosana', 1, 123);
insert into Dog
    (name, age, personId)
values
    ('Pepita', 13, 183);
insert into Dog
    (name, age, personId)
values
    ('Erroll', 8, 213);
insert into Dog
    (name, age, personId)
values
    ('Margarita', 2, 88);
insert into Dog
    (name, age, personId)
values
    ('Kathe', 12, 95);
insert into Dog
    (name, age, personId)
values
    ('Rhea', 11, 173);