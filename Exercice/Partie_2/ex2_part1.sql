--
-- File generated with SQLiteStudio v3.4.17 on sam. sept. 20 03:39:55 2025
--
-- Text encoding used: System
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Table: Communes
DROP TABLE IF EXISTS Communes;
CREATE TABLE IF NOT EXISTS Communes (
    id_commune  TEXT(5)     PRIMARY KEY,  -- concaténation coddep + codcom
    nom_commune TEXT(50)    NOT NULL,
    coddep      INTEGER     NOT NULL,
    codreg      INTEGER     NOT NULL,
    FOREIGN KEY (coddep, codreg) REFERENCES Regions_Departements(coddep, codreg)
);
INSERT INTO Communes (id_commune, nom_commune, coddep, codreg) VALUES ('34172', 'Montpellier', 34, 84);

-- Table: Regions_Departements
DROP TABLE IF EXISTS Regions_Departements;
CREATE TABLE IF NOT EXISTS Regions_Departements (
    codreg      INTEGER     NOT NULL,
    reg_nom     TEXT(50)    NOT NULL,
    coddep      INTEGER     NOT NULL,
    dep_nom     TEXT(50)    NOT NULL,
    regrgp_nom  TEXT(50),
    PRIMARY KEY (codreg, coddep)
);
INSERT INTO Regions_Departements (codreg, reg_nom, coddep, dep_nom, regrgp_nom) VALUES (84, 'Occitanie', 34, 'Hérault', 'Sud-Ouest');

-- Table: Valeurs_Foncieres
DROP TABLE IF EXISTS Valeurs_Foncieres;
CREATE TABLE IF NOT EXISTS Valeurs_Foncieres (
    reference_document        TEXT(30)    PRIMARY KEY,
    code_service_ch           TEXT(2)     NOT NULL,
    date_mutation             TEXT(10)    NOT NULL, -- format YYYY-MM-DD
    valeur_fonciere           REAL        NOT NULL,
    type_local                TEXT(50)    NOT NULL,
    surface_reelle_bati       REAL,
    nombre_pieces_principales INTEGER,
    id_commune                TEXT(5)     NOT NULL,
    FOREIGN KEY (id_commune) REFERENCES Communes(id_commune)
);
INSERT INTO Valeurs_Foncieres (reference_document, code_service_ch, date_mutation, valeur_fonciere, type_local, surface_reelle_bati, nombre_pieces_principales, id_commune) VALUES ('DOC12345', '34', '2025-03-15', 250000.0, 'Appartement', 75.0, 3, '34172');

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
