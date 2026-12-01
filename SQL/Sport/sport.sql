-- https://www.mockaroo.com/ --

CREATE TABLE carte_d_identita(
  pk INT PRIMARY KEY AUTO_INCREMENT,
  numero CHAR(9),
  firma VARCHAR(50),
  dtEmissione DATE,
  dtScadenza DATE
);

CREATE TABLE cittadini(
  pk INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(50),
  cognome VARCHAR(50),
  dtn DATE,
  cf CHAR(16),
  email VARCHAR(50),
  password VARCHAR(50)
);

CREATE TABLE t_sport(
  pk INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(50)
);

CREATE TABLE categorie(
  pk INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(50)
);

CREATE TABLE comuni(
  pk INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(50),
  km2 INT,
  n_abitanti INT
);

CREATE TABLE province(
  pk INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(50)
);

CREATE TABLE regioni(
  pk INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(50)
);

CREATE TABLE nazioni(
  pk INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(50)
);

CREATE TABLE continenti(
  pk INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(50)
);

/*
ALTER TABLE carte_d_identitaCHANGE daScadenza dtScadenza DATE;
ALTER TABLE carte_d_identitaCHANGE numero numero CHAR(9);
ALTER TABLE comuni ADD COLUMN belfiore CHAR(4);
UPDATE carte_d_identitaSET dtEmissione='2025-05-15' WHERE pk=1;
*/

INSERT INTO carte_d_identita(pk, numero, firma, dtEmissione, dtScadenza) VALUES (1, 'A1B2C3D4X', 'Davide Di Zio', '2025-05-15', '2029-02-03');
INSERT INTO carte_d_identita(numero, firma, dtEmissione, dtScadenza) VALUES ('A1B2C3D4Y', 'Mario Rossi', '2000-01-1', '2002-01-01');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('S1T1S9EO0', 'Cleavland Gerriet', '2025-06-05', '2027-06-12');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('SE65H21WQ', 'Aimil Castillon', '2024-12-16', '2027-09-26');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('2ZUJCWH9O', 'Rockie Ranscombe', '2026-07-21', '2029-06-28');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('P0FE2LYOE', 'Moishe Bellie', '2021-11-04', '2029-02-09');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('IMYXRP6P1', 'Alina Shelsher', '2022-08-24', '2030-12-30');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('5GC84WI0L', 'Dilan Hyatt', '2022-01-28', '2027-03-22');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('0O72O9CNI', 'Lenci Ferney', '2026-11-23', '2029-03-22');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('T29EMKL8O', 'Bevin Cesco', '2025-11-15', '2030-07-01');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('03B1AFAZD', 'Emmery Vinck', '2022-09-06', '2029-12-17');
insert into carte_d_identita(numero, firma, dtEmissione, dtScadenza) values ('1T0DANB3O', 'Gwennie Monnelly', '2025-11-24', '2030-09-19');

INSERT INTO categorie (pk, nome) VALUES (1, 'Squadra');
INSERT INTO categorie (nome) VALUES ('Palla');
INSERT INTO categorie (nome) VALUES ('Individuale');
INSERT INTO categorie (nome) VALUES ('Collettivo');
INSERT INTO categorie (nome) VALUES ('Acquatico');
INSERT INTO categorie (nome) VALUES ('Terrestre');
INSERT INTO categorie (nome) VALUES ('Invernale');
INSERT INTO categorie (nome) VALUES ('Estivo');
INSERT INTO categorie (nome) VALUES ('Olimpico');
INSERT INTO categorie (nome) VALUES ('Paralimpico');
INSERT INTO categorie (nome) VALUES ('Ricreativo');
INSERT INTO categorie (nome) VALUES ('Professionistico');

INSERT INTO cittadini(pk, nome, cognome, dtn, cf, email, password) VALUES (1, 'Davide', 'Di Zio', '2007-05-15', 'DZIDVD07E15A488E', 'test@gmail.com', 'admin');
INSERT INTO cittadini(nome, cognome, dtn, cf, email, password) VALUES ('Mario', 'Rossi', '2000-01-01', 'ABCDEF01G23A001E', 'mario.rossi@gmail.com', 'password');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Irène', 'McKune', '1966-07-02', 'VSPLKG24X83F684H', 'hmckune0@gizmodo.com', 'fG4\J@aO');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Dà', 'Atherton', '1917-10-13', 'LULEHT06C11Z623L', 'catherton1@apple.com', 'hI8@t"wy~7jJ)');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Danièle', 'Meynell', '2000-04-18', 'ZIMIDQ84C96G338S', 'rmeynell2@stanford.edu', 'zI3=#Gs}9`MH');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Athéna', 'Sugarman', '1983-03-15', 'BEXVKX26G79W914V', 'vsugarman3@livejournal.com', 'iO9."''>N5N6f');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Géraldine', 'Ovitz', '1937-05-05', 'FFJCJT53W42E793I', 'jovitz4@goo.ne.jp', 'oS3*si4FmM|<T');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Mélodie', 'Durdle', '1985-03-29', 'POMIHJ52K03H685B', 'cdurdle5@amazon.co.jp', 'gG7&yU35e(');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Börje', 'Cranfield', '1913-11-10', 'YZTAKA20D33U456F', 'ccranfield6@admin.ch', 'xS0,4K|Z~8Bn');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Andréanne', 'Linne', '1928-01-06', 'SETEHH96O82P741S', 'mlinne7@lulu.com', 'tC5$tZH6A.s');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Bécassine', 'Tidmarsh', '1978-08-20', 'EWUCAH61A07K865B', 'gtidmarsh8@nbcnews.com', 'gB8''S@*8G>$8r7');
insert into cittadini (nome, cognome, dtn, cf, email, password) values ('Tú', 'Hattam', '1936-06-14', 'RMSXUG11H22K803A', 'fhattam9@canalblog.com', 'oB3/K3hW!6&');

-- I comuni li aggiungo dal file aggiungi_comuni.php -- 
/*
INSERT INTO comuni(pk, nome, km2, n_abitanti) VALUES (1, 'Atri', 1, 1);
INSERT INTO comuni(nome, km2, n_abitanti) VALUES ('Pescara', 1, 1);
*/

INSERT INTO continenti(pk, nome) VALUES (1, 'Europa');
INSERT INTO continenti(nome) VALUES ('Asia');
INSERT INTO continenti(nome) VALUES ('Africa');
INSERT INTO continenti(nome) VALUES ('America del Nord');
INSERT INTO continenti(nome) VALUES ('America del Sud');
INSERT INTO continenti(nome) VALUES ('Oceania');
INSERT INTO continenti(nome) VALUES ('Antartide');
INSERT INTO continenti(nome) VALUES ('Europa Orientale');
INSERT INTO continenti(nome) VALUES ('Asia Centrale');
INSERT INTO continenti(nome) VALUES ('Asia Meridionale');
INSERT INTO continenti(nome) VALUES ('Africa Settentrionale');
INSERT INTO continenti(nome) VALUES ('Africa Occidentale');

INSERT INTO nazioni(pk, nome) VALUES (1, 'Italia');
INSERT INTO nazioni(nome) VALUES ('Germania');
INSERT INTO nazioni(nome) VALUES ('Francia');
INSERT INTO nazioni(nome) VALUES ('Spagna');
INSERT INTO nazioni(nome) VALUES ('Portogallo');
INSERT INTO nazioni(nome) VALUES ('Grecia');
INSERT INTO nazioni(nome) VALUES ('Austria');
INSERT INTO nazioni(nome) VALUES ('Svizzera');
INSERT INTO nazioni(nome) VALUES ('Belgio');
INSERT INTO nazioni(nome) VALUES ('Paesi Bassi');
INSERT INTO nazioni(nome) VALUES ('Polonia');
INSERT INTO nazioni(nome) VALUES ('Croazia');



INSERT INTO province(pk, nome) VALUES (1, 'Teramo');
INSERT INTO province(nome) VALUES ('Pescara');
INSERT INTO province(nome) VALUES ('Chieti');
INSERT INTO province(nome) VALUES ('L Aquila');
INSERT INTO province(nome) VALUES ('Roma');
INSERT INTO province(nome) VALUES ('Milano');
INSERT INTO province(nome) VALUES ('Torino');
INSERT INTO province(nome) VALUES ('Napoli');
INSERT INTO province(nome) VALUES ('Bologna');
INSERT INTO province(nome) VALUES ('Firenze');
INSERT INTO province(nome) VALUES ('Ancona');
INSERT INTO province(nome) VALUES ('Perugia');

INSERT INTO regioni(pk, nome) VALUES (1, 'Abruzzo');
INSERT INTO regioni(nome) VALUES ('Marche');
INSERT INTO regioni(nome) VALUES ('Lazio');
INSERT INTO regioni(nome) VALUES ('Lombardia');
INSERT INTO regioni(nome) VALUES ('Piemonte');
INSERT INTO regioni(nome) VALUES ('Toscana');
INSERT INTO regioni(nome) VALUES ('Campania');
INSERT INTO regioni(nome) VALUES ('Veneto');
INSERT INTO regioni(nome) VALUES ('Liguria');
INSERT INTO regioni(nome) VALUES ('Puglia');
INSERT INTO regioni(nome) VALUES ('Calabria');
INSERT INTO regioni(nome) VALUES ('Sicilia');

INSERT INTO t_sport(pk, nome) VALUES (1, 'Calcio');
INSERT INTO t_sport(nome) VALUES ('Tennis');
INSERT INTO t_sport(nome) VALUES ('Pallavolo');
INSERT INTO t_sport(nome) VALUES ('Pallacanestro');
INSERT INTO t_sport(nome) VALUES ('Nuoto');
INSERT INTO t_sport(nome) VALUES ('Atletica leggera');
INSERT INTO t_sport(nome) VALUES ('Ciclismo');
INSERT INTO t_sport(nome) VALUES ('Rugby');
INSERT INTO t_sport(nome) VALUES ('Pallamano');
INSERT INTO t_sport(nome) VALUES ('Pallanuoto');
INSERT INTO t_sport(nome) VALUES ('Pugilato');
INSERT INTO t_sport(nome) VALUES ('Scherma');

-- per i pk assenti:
/*
ALTER TABLE categorie ADD COLUMN pk INT PRIMARY KEY AUTO_INCREMENT FIRST;
ALTER TABLE cittadini ADD COLUMN pk INT PRIMARY KEY AUTO_INCREMENT FIRST;
ALTER TABLE comuni ADD COLUMN pk INT PRIMARY KEY AUTO_INCREMENT FIRST;
ALTER TABLE continenti ADD COLUMN pk INT PRIMARY KEY AUTO_INCREMENT FIRST;
ALTER TABLE nazioni ADD COLUMN pk INT PRIMARY KEY AUTO_INCREMENT FIRST;
ALTER TABLE province ADD COLUMN pk INT PRIMARY KEY AUTO_INCREMENT FIRST;
ALTER TABLE regioni ADD COLUMN pk INT PRIMARY KEY AUTO_INCREMENT FIRST;
ALTER TABLE t_sport ADD COLUMN pk INT PRIMARY KEY AUTO_INCREMENT FIRST;
*/