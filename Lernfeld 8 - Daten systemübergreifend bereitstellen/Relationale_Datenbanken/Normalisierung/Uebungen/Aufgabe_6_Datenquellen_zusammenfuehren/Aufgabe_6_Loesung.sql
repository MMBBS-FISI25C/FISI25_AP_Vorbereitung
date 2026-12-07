-- Aufgabe 6 – Zwei Datenquellen zusammenführen: Musterlösung in der Zielnormalform
-- Getestet mit SQLite. Ausführen z. B. auf https://sqliteonline.com
PRAGMA foreign_keys = ON;

CREATE TABLE Abteilung (
    AbtKuerzel VARCHAR(100) NOT NULL,
    AbtName VARCHAR(100) NOT NULL,
    Standort VARCHAR(100) NOT NULL,
    PRIMARY KEY (AbtKuerzel)
);

CREATE TABLE Mitarbeiter (
    PersNr INTEGER NOT NULL,
    Nachname VARCHAR(100) NOT NULL,
    Vorname VARCHAR(100) NOT NULL,
    Mail VARCHAR(100) NOT NULL UNIQUE,
    AbtKuerzel VARCHAR(100) NOT NULL,
    PRIMARY KEY (PersNr),
    FOREIGN KEY (AbtKuerzel) REFERENCES Abteilung(AbtKuerzel)
);

CREATE TABLE Kategorie (
    Kategorie VARCHAR(100) NOT NULL,
    SLAStunden INTEGER NOT NULL,
    PRIMARY KEY (Kategorie)
);

CREATE TABLE Ticket (
    TicketNr INTEGER NOT NULL,
    PersNr INTEGER NOT NULL,
    Kategorie VARCHAR(100) NOT NULL,
    Status VARCHAR(100) NOT NULL,
    PRIMARY KEY (TicketNr),
    FOREIGN KEY (PersNr) REFERENCES Mitarbeiter(PersNr),
    FOREIGN KEY (Kategorie) REFERENCES Kategorie(Kategorie)
);

CREATE TABLE Techniker (
    TechNr VARCHAR(100) NOT NULL,
    TechName VARCHAR(100) NOT NULL,
    PRIMARY KEY (TechNr)
);

CREATE TABLE Bearbeitung (
    TicketNr INTEGER NOT NULL,
    TechNr VARCHAR(100) NOT NULL,
    Minuten INTEGER NOT NULL,
    PRIMARY KEY (TicketNr, TechNr),
    FOREIGN KEY (TicketNr) REFERENCES Ticket(TicketNr),
    FOREIGN KEY (TechNr) REFERENCES Techniker(TechNr)
);

INSERT INTO Abteilung (AbtKuerzel, AbtName, Standort) VALUES ('EK', 'Einkauf', 'Hannover');
INSERT INTO Abteilung (AbtKuerzel, AbtName, Standort) VALUES ('VT', 'Vertrieb', 'Braunschweig');

INSERT INTO Mitarbeiter (PersNr, Nachname, Vorname, Mail, AbtKuerzel) VALUES (101, 'Yilmaz', 'Ayla', 'a.yilmaz@firma.example', 'EK');
INSERT INTO Mitarbeiter (PersNr, Nachname, Vorname, Mail, AbtKuerzel) VALUES (102, 'Berg', 'Jonas', 'j.berg@firma.example', 'VT');
INSERT INTO Mitarbeiter (PersNr, Nachname, Vorname, Mail, AbtKuerzel) VALUES (103, 'Novak', 'Mia', 'm.novak@firma.example', 'EK');

INSERT INTO Kategorie (Kategorie, SLAStunden) VALUES ('Netzwerk', 4);
INSERT INTO Kategorie (Kategorie, SLAStunden) VALUES ('Drucker', 24);
INSERT INTO Kategorie (Kategorie, SLAStunden) VALUES ('Konto', 8);

INSERT INTO Ticket (TicketNr, PersNr, Kategorie, Status) VALUES (7001, 101, 'Netzwerk', 'offen');
INSERT INTO Ticket (TicketNr, PersNr, Kategorie, Status) VALUES (7002, 102, 'Drucker', 'gelöst');
INSERT INTO Ticket (TicketNr, PersNr, Kategorie, Status) VALUES (7003, 103, 'Netzwerk', 'gelöst');
INSERT INTO Ticket (TicketNr, PersNr, Kategorie, Status) VALUES (7004, 102, 'Konto', 'offen');

INSERT INTO Techniker (TechNr, TechName) VALUES ('T1', 'Krüger');
INSERT INTO Techniker (TechNr, TechName) VALUES ('T2', 'Aydin');
INSERT INTO Techniker (TechNr, TechName) VALUES ('T3', 'Sommer');

INSERT INTO Bearbeitung (TicketNr, TechNr, Minuten) VALUES (7001, 'T1', 30);
INSERT INTO Bearbeitung (TicketNr, TechNr, Minuten) VALUES (7001, 'T2', 15);
INSERT INTO Bearbeitung (TicketNr, TechNr, Minuten) VALUES (7002, 'T2', 45);
INSERT INTO Bearbeitung (TicketNr, TechNr, Minuten) VALUES (7003, 'T1', 20);
INSERT INTO Bearbeitung (TicketNr, TechNr, Minuten) VALUES (7004, 'T3', 10);
