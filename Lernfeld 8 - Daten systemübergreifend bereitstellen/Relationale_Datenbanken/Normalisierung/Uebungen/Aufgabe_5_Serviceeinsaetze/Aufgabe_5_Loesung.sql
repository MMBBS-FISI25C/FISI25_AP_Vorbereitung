-- Aufgabe 5 – Serviceeinsätze: Musterlösung in der Zielnormalform
-- Getestet mit SQLite. Ausführen z. B. auf https://sqliteonline.com
PRAGMA foreign_keys = ON;

CREATE TABLE Kunde (
    KundenNr VARCHAR(100) NOT NULL,
    Kundenname VARCHAR(100) NOT NULL,
    PRIMARY KEY (KundenNr)
);

CREATE TABLE Einsatz (
    EinsatzNr INTEGER NOT NULL,
    Datum DATE NOT NULL,
    KundenNr VARCHAR(100) NOT NULL,
    PRIMARY KEY (EinsatzNr),
    FOREIGN KEY (KundenNr) REFERENCES Kunde(KundenNr)
);

CREATE TABLE Qualifikation (
    Stufe VARCHAR(100) NOT NULL,
    Stundensatz INTEGER NOT NULL,
    PRIMARY KEY (Stufe)
);

CREATE TABLE Techniker (
    TechNr VARCHAR(100) NOT NULL,
    TechName VARCHAR(100) NOT NULL,
    Stufe VARCHAR(100) NOT NULL,
    PRIMARY KEY (TechNr),
    FOREIGN KEY (Stufe) REFERENCES Qualifikation(Stufe)
);

CREATE TABLE Arbeitszeit (
    EinsatzNr INTEGER NOT NULL,
    TechNr VARCHAR(100) NOT NULL,
    Stunden INTEGER NOT NULL,
    PRIMARY KEY (EinsatzNr, TechNr),
    FOREIGN KEY (EinsatzNr) REFERENCES Einsatz(EinsatzNr),
    FOREIGN KEY (TechNr) REFERENCES Techniker(TechNr)
);

CREATE TABLE Ersatzteil (
    TeilNr VARCHAR(100) NOT NULL,
    TeilName VARCHAR(100) NOT NULL,
    PRIMARY KEY (TeilNr)
);

CREATE TABLE Verbrauch (
    EinsatzNr INTEGER NOT NULL,
    TeilNr VARCHAR(100) NOT NULL,
    Menge INTEGER NOT NULL,
    PRIMARY KEY (EinsatzNr, TeilNr),
    FOREIGN KEY (EinsatzNr) REFERENCES Einsatz(EinsatzNr),
    FOREIGN KEY (TeilNr) REFERENCES Ersatzteil(TeilNr)
);

INSERT INTO Kunde (KundenNr, Kundenname) VALUES ('K10', 'Nordbau');
INSERT INTO Kunde (KundenNr, Kundenname) VALUES ('K11', 'Praxis Lang');

INSERT INTO Einsatz (EinsatzNr, Datum, KundenNr) VALUES (900, '2026-09-01', 'K10');
INSERT INTO Einsatz (EinsatzNr, Datum, KundenNr) VALUES (901, '2026-09-03', 'K11');
INSERT INTO Einsatz (EinsatzNr, Datum, KundenNr) VALUES (902, '2026-09-08', 'K10');

INSERT INTO Qualifikation (Stufe, Stundensatz) VALUES ('S2', 85);
INSERT INTO Qualifikation (Stufe, Stundensatz) VALUES ('S1', 65);

INSERT INTO Techniker (TechNr, TechName, Stufe) VALUES ('T1', 'Krüger', 'S2');
INSERT INTO Techniker (TechNr, TechName, Stufe) VALUES ('T2', 'Aydin', 'S1');
INSERT INTO Techniker (TechNr, TechName, Stufe) VALUES ('T3', 'Sommer', 'S2');

INSERT INTO Arbeitszeit (EinsatzNr, TechNr, Stunden) VALUES (900, 'T1', 3);
INSERT INTO Arbeitszeit (EinsatzNr, TechNr, Stunden) VALUES (900, 'T2', 3);
INSERT INTO Arbeitszeit (EinsatzNr, TechNr, Stunden) VALUES (901, 'T2', 2);
INSERT INTO Arbeitszeit (EinsatzNr, TechNr, Stunden) VALUES (902, 'T3', 4);

INSERT INTO Ersatzteil (TeilNr, TeilName) VALUES ('E1', 'SSD 1 TB');
INSERT INTO Ersatzteil (TeilNr, TeilName) VALUES ('E2', 'RAM 16 GB');
INSERT INTO Ersatzteil (TeilNr, TeilName) VALUES ('E3', 'Netzteil');

INSERT INTO Verbrauch (EinsatzNr, TeilNr, Menge) VALUES (900, 'E1', 2);
INSERT INTO Verbrauch (EinsatzNr, TeilNr, Menge) VALUES (900, 'E2', 4);
INSERT INTO Verbrauch (EinsatzNr, TeilNr, Menge) VALUES (901, 'E2', 1);
INSERT INTO Verbrauch (EinsatzNr, TeilNr, Menge) VALUES (902, 'E3', 1);
INSERT INTO Verbrauch (EinsatzNr, TeilNr, Menge) VALUES (902, 'E1', 1);
