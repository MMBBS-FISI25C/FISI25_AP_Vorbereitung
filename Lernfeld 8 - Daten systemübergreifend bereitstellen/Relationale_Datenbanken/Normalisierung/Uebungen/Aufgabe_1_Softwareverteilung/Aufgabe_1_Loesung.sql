-- Aufgabe 1 – Softwareverteilung: Musterlösung in der Zielnormalform
-- Getestet mit SQLite. Ausführen z. B. auf https://sqliteonline.com
PRAGMA foreign_keys = ON;

CREATE TABLE Abteilung (
    AbtNr INTEGER NOT NULL,
    AbtName VARCHAR(100) NOT NULL,
    PRIMARY KEY (AbtNr)
);

CREATE TABLE Mitarbeiter (
    MaNr INTEGER NOT NULL,
    Nachname VARCHAR(100) NOT NULL,
    Vorname VARCHAR(100) NOT NULL,
    AbtNr INTEGER NOT NULL,
    PRIMARY KEY (MaNr),
    FOREIGN KEY (AbtNr) REFERENCES Abteilung(AbtNr)
);

CREATE TABLE Software (
    SwNr VARCHAR(100) NOT NULL,
    SwName VARCHAR(100) NOT NULL,
    Hersteller VARCHAR(100) NOT NULL,
    PRIMARY KEY (SwNr)
);

CREATE TABLE Installation (
    MaNr INTEGER NOT NULL,
    SwNr VARCHAR(100) NOT NULL,
    InstalliertAm DATE NOT NULL,
    PRIMARY KEY (MaNr, SwNr),
    FOREIGN KEY (MaNr) REFERENCES Mitarbeiter(MaNr),
    FOREIGN KEY (SwNr) REFERENCES Software(SwNr)
);

INSERT INTO Abteilung (AbtNr, AbtName) VALUES (10, 'Einkauf');
INSERT INTO Abteilung (AbtNr, AbtName) VALUES (20, 'Vertrieb');

INSERT INTO Mitarbeiter (MaNr, Nachname, Vorname, AbtNr) VALUES (101, 'Yilmaz', 'Ayla', 10);
INSERT INTO Mitarbeiter (MaNr, Nachname, Vorname, AbtNr) VALUES (102, 'Berg', 'Jonas', 20);
INSERT INTO Mitarbeiter (MaNr, Nachname, Vorname, AbtNr) VALUES (103, 'Novak', 'Mia', 10);

INSERT INTO Software (SwNr, SwName, Hersteller) VALUES ('S1', 'Writer', 'OpenSoft');
INSERT INTO Software (SwNr, SwName, Hersteller) VALUES ('S2', 'PDF-Tool', 'DocuWare AG');
INSERT INTO Software (SwNr, SwName, Hersteller) VALUES ('S3', 'CRM-Client', 'SalesIT');

INSERT INTO Installation (MaNr, SwNr, InstalliertAm) VALUES (101, 'S1', '2026-02-01');
INSERT INTO Installation (MaNr, SwNr, InstalliertAm) VALUES (101, 'S2', '2026-02-03');
INSERT INTO Installation (MaNr, SwNr, InstalliertAm) VALUES (102, 'S1', '2026-03-10');
INSERT INTO Installation (MaNr, SwNr, InstalliertAm) VALUES (102, 'S3', '2026-03-11');
INSERT INTO Installation (MaNr, SwNr, InstalliertAm) VALUES (103, 'S2', '2026-04-20');
