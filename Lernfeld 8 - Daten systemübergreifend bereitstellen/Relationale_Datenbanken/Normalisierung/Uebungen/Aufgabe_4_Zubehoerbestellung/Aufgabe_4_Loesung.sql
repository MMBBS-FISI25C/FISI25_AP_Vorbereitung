-- Aufgabe 4 – Zubehörbestellung: Musterlösung in der Zielnormalform
-- Getestet mit SQLite. Ausführen z. B. auf https://sqliteonline.com
PRAGMA foreign_keys = ON;

CREATE TABLE PlzOrt (
    PLZ CHAR(5) NOT NULL,
    Ort VARCHAR(100) NOT NULL,
    PRIMARY KEY (PLZ)
);

CREATE TABLE Kunde (
    KundenNr VARCHAR(100) NOT NULL,
    Firma VARCHAR(100) NOT NULL,
    PLZ CHAR(5) NOT NULL,
    PRIMARY KEY (KundenNr),
    FOREIGN KEY (PLZ) REFERENCES PlzOrt(PLZ)
);

CREATE TABLE Artikel (
    ArtikelNr VARCHAR(100) NOT NULL,
    Bezeichnung VARCHAR(100) NOT NULL,
    Listenpreis DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (ArtikelNr)
);

CREATE TABLE Bestellung (
    BestellNr INTEGER NOT NULL,
    Datum DATE NOT NULL,
    KundenNr VARCHAR(100) NOT NULL,
    PRIMARY KEY (BestellNr),
    FOREIGN KEY (KundenNr) REFERENCES Kunde(KundenNr)
);

CREATE TABLE Position (
    BestellNr INTEGER NOT NULL,
    ArtikelNr VARCHAR(100) NOT NULL,
    Menge INTEGER NOT NULL,
    Verkaufspreis DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (BestellNr, ArtikelNr),
    FOREIGN KEY (BestellNr) REFERENCES Bestellung(BestellNr),
    FOREIGN KEY (ArtikelNr) REFERENCES Artikel(ArtikelNr)
);

INSERT INTO PlzOrt (PLZ, Ort) VALUES ('30159', 'Hannover');
INSERT INTO PlzOrt (PLZ, Ort) VALUES ('31134', 'Hildesheim');

INSERT INTO Kunde (KundenNr, Firma, PLZ) VALUES ('K10', 'Nordbau GmbH', '30159');
INSERT INTO Kunde (KundenNr, Firma, PLZ) VALUES ('K11', 'Praxis Lang', '31134');

INSERT INTO Artikel (ArtikelNr, Bezeichnung, Listenpreis) VALUES ('A1', 'Maus', 19.90);
INSERT INTO Artikel (ArtikelNr, Bezeichnung, Listenpreis) VALUES ('A2', 'Tastatur', 39.90);
INSERT INTO Artikel (ArtikelNr, Bezeichnung, Listenpreis) VALUES ('A3', 'Dockingstation', 129.00);

INSERT INTO Bestellung (BestellNr, Datum, KundenNr) VALUES (5001, '2026-05-04', 'K10');
INSERT INTO Bestellung (BestellNr, Datum, KundenNr) VALUES (5002, '2026-05-06', 'K11');
INSERT INTO Bestellung (BestellNr, Datum, KundenNr) VALUES (5003, '2026-06-01', 'K10');

INSERT INTO Position (BestellNr, ArtikelNr, Menge, Verkaufspreis) VALUES (5001, 'A1', 5, 18.00);
INSERT INTO Position (BestellNr, ArtikelNr, Menge, Verkaufspreis) VALUES (5001, 'A2', 5, 39.90);
INSERT INTO Position (BestellNr, ArtikelNr, Menge, Verkaufspreis) VALUES (5002, 'A1', 2, 19.90);
INSERT INTO Position (BestellNr, ArtikelNr, Menge, Verkaufspreis) VALUES (5003, 'A3', 3, 119.00);
INSERT INTO Position (BestellNr, ArtikelNr, Menge, Verkaufspreis) VALUES (5003, 'A1', 1, 19.90);
