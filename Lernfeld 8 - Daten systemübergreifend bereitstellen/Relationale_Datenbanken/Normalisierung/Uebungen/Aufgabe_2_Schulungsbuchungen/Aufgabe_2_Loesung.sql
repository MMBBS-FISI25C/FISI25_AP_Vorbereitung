-- Aufgabe 2 – Schulungsbuchungen: Musterlösung in der Zielnormalform
-- Getestet mit SQLite. Ausführen z. B. auf https://sqliteonline.com
PRAGMA foreign_keys = ON;

CREATE TABLE Mitarbeiter (
    MaNr INTEGER NOT NULL,
    Nachname VARCHAR(100) NOT NULL,
    Vorname VARCHAR(100) NOT NULL,
    PRIMARY KEY (MaNr)
);

CREATE TABLE Dozent (
    DozentNr VARCHAR(100) NOT NULL,
    DozentName VARCHAR(100) NOT NULL,
    PRIMARY KEY (DozentNr)
);

CREATE TABLE Kurs (
    KursNr VARCHAR(100) NOT NULL,
    KursTitel VARCHAR(100) NOT NULL,
    DozentNr VARCHAR(100) NOT NULL,
    PRIMARY KEY (KursNr),
    FOREIGN KEY (DozentNr) REFERENCES Dozent(DozentNr)
);

CREATE TABLE Teilnahme (
    MaNr INTEGER NOT NULL,
    KursNr VARCHAR(100) NOT NULL,
    Punkte INTEGER NOT NULL,
    PRIMARY KEY (MaNr, KursNr),
    FOREIGN KEY (MaNr) REFERENCES Mitarbeiter(MaNr),
    FOREIGN KEY (KursNr) REFERENCES Kurs(KursNr)
);

INSERT INTO Mitarbeiter (MaNr, Nachname, Vorname) VALUES (101, 'Yilmaz', 'Ayla');
INSERT INTO Mitarbeiter (MaNr, Nachname, Vorname) VALUES (102, 'Berg', 'Jonas');
INSERT INTO Mitarbeiter (MaNr, Nachname, Vorname) VALUES (103, 'Novak', 'Mia');

INSERT INTO Dozent (DozentNr, DozentName) VALUES ('D1', 'Fischer');
INSERT INTO Dozent (DozentNr, DozentName) VALUES ('D2', 'Wolf');

INSERT INTO Kurs (KursNr, KursTitel, DozentNr) VALUES ('K1', 'Linux Grundlagen', 'D1');
INSERT INTO Kurs (KursNr, KursTitel, DozentNr) VALUES ('K2', 'IT-Sicherheit', 'D2');
INSERT INTO Kurs (KursNr, KursTitel, DozentNr) VALUES ('K3', 'SQL Einstieg', 'D1');

INSERT INTO Teilnahme (MaNr, KursNr, Punkte) VALUES (101, 'K1', 88);
INSERT INTO Teilnahme (MaNr, KursNr, Punkte) VALUES (101, 'K2', 91);
INSERT INTO Teilnahme (MaNr, KursNr, Punkte) VALUES (102, 'K1', 74);
INSERT INTO Teilnahme (MaNr, KursNr, Punkte) VALUES (103, 'K2', 82);
INSERT INTO Teilnahme (MaNr, KursNr, Punkte) VALUES (103, 'K3', 95);
