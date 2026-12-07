-- Aufgabe 3 – Serverdokumentation: Musterlösung in der Zielnormalform
-- Getestet mit SQLite. Ausführen z. B. auf https://sqliteonline.com
PRAGMA foreign_keys = ON;

CREATE TABLE Raum (
    RaumNr VARCHAR(100) NOT NULL,
    Gebaeude VARCHAR(100) NOT NULL,
    PRIMARY KEY (RaumNr)
);

CREATE TABLE Server (
    ServerNr INTEGER NOT NULL,
    Hostname VARCHAR(100) NOT NULL,
    RaumNr VARCHAR(100) NOT NULL,
    PRIMARY KEY (ServerNr),
    FOREIGN KEY (RaumNr) REFERENCES Raum(RaumNr)
);

CREATE TABLE Hersteller (
    Hersteller VARCHAR(100) NOT NULL,
    Hotline VARCHAR(100) NOT NULL,
    PRIMARY KEY (Hersteller)
);

CREATE TABLE Dienst (
    DienstNr VARCHAR(100) NOT NULL,
    DienstName VARCHAR(100) NOT NULL,
    Hersteller VARCHAR(100) NOT NULL,
    PRIMARY KEY (DienstNr),
    FOREIGN KEY (Hersteller) REFERENCES Hersteller(Hersteller)
);

CREATE TABLE Installation (
    ServerNr INTEGER NOT NULL,
    DienstNr VARCHAR(100) NOT NULL,
    Version VARCHAR(100) NOT NULL,
    PRIMARY KEY (ServerNr, DienstNr),
    FOREIGN KEY (ServerNr) REFERENCES Server(ServerNr),
    FOREIGN KEY (DienstNr) REFERENCES Dienst(DienstNr)
);

INSERT INTO Raum (RaumNr, Gebaeude) VALUES ('R101', 'A');
INSERT INTO Raum (RaumNr, Gebaeude) VALUES ('R205', 'B');

INSERT INTO Server (ServerNr, Hostname, RaumNr) VALUES (1, 'srv-file', 'R101');
INSERT INTO Server (ServerNr, Hostname, RaumNr) VALUES (2, 'srv-web', 'R101');
INSERT INTO Server (ServerNr, Hostname, RaumNr) VALUES (3, 'srv-db', 'R205');

INSERT INTO Hersteller (Hersteller, Hotline) VALUES ('Acme', '0800-111');
INSERT INTO Hersteller (Hersteller, Hotline) VALUES ('SafeIT', '0800-222');
INSERT INTO Hersteller (Hersteller, Hotline) VALUES ('DataWerk', '0800-333');

INSERT INTO Dienst (DienstNr, DienstName, Hersteller) VALUES ('D1', 'Samba', 'Acme');
INSERT INTO Dienst (DienstNr, DienstName, Hersteller) VALUES ('D2', 'Backup', 'SafeIT');
INSERT INTO Dienst (DienstNr, DienstName, Hersteller) VALUES ('D3', 'Webserver', 'Acme');
INSERT INTO Dienst (DienstNr, DienstName, Hersteller) VALUES ('D4', 'Datenbank', 'DataWerk');

INSERT INTO Installation (ServerNr, DienstNr, Version) VALUES (1, 'D1', 'v4.19');
INSERT INTO Installation (ServerNr, DienstNr, Version) VALUES (1, 'D2', 'v9.1');
INSERT INTO Installation (ServerNr, DienstNr, Version) VALUES (2, 'D3', 'v2.4');
INSERT INTO Installation (ServerNr, DienstNr, Version) VALUES (3, 'D4', 'v16');
INSERT INTO Installation (ServerNr, DienstNr, Version) VALUES (3, 'D2', 'v9.3');
