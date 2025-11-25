-- Create the schema
CREATE SCHEMA meteo_dw;

-- Dimension Station
CREATE TABLE meteo_dw.dim_station (
    id_station SERIAL PRIMARY KEY,
    code_station VARCHAR(20) NOT NULL,
    nom_station VARCHAR(100) NOT NULL,
    latitude DECIMAL(9,6) NOT NULL,
    longitude DECIMAL(9,6) NOT NULL,
    altitude INTEGER,
    type_station VARCHAR(50),
    date_mise_en_service DATE,
    est_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT uk_station_code UNIQUE (code_station)
);

-- Dimension Localisation
CREATE TABLE meteo_dw.dim_localisation (
    id_localisation SERIAL PRIMARY KEY,
    pays VARCHAR(50) NOT NULL,
    region VARCHAR(50) NOT NULL,
    departement VARCHAR(50),
    ville VARCHAR(100),
    code_postal VARCHAR(20),
    type_zone VARCHAR(50)
);

-- Dimension Temps
CREATE TABLE meteo_dw.dim_temps (
    id_temps SERIAL PRIMARY KEY,
    date_complete DATE NOT NULL,
    annee INTEGER NOT NULL,
    mois INTEGER NOT NULL,
    jour INTEGER NOT NULL,
    jour_semaine INTEGER NOT NULL,
    nom_jour VARCHAR(10) NOT NULL,
    nom_mois VARCHAR(10) NOT NULL,
    trimestre INTEGER NOT NULL,
    saison VARCHAR(10) NOT NULL,
    est_weekend BOOLEAN NOT NULL,
    est_jour_ferie BOOLEAN NOT NULL,
    CONSTRAINT uk_temps_date UNIQUE (date_complete)
);

-- Dimension Type Mesure
CREATE TABLE meteo_dw.dim_type_mesure (
    id_type_mesure SERIAL PRIMARY KEY,
    code_mesure VARCHAR(20) NOT NULL,
    nom_mesure VARCHAR(50) NOT NULL,
    unite VARCHAR(20) NOT NULL,
    description TEXT,
    precision_mesure DECIMAL(5,2),
    CONSTRAINT uk_type_mesure_code UNIQUE (code_mesure)
);

-- Fact Table Observations
CREATE TABLE meteo_dw.fait_observations (
    id_observation SERIAL PRIMARY KEY,
    id_station INTEGER NOT NULL,
    id_localisation INTEGER NOT NULL,
    id_temps INTEGER NOT NULL,
    id_type_mesure INTEGER NOT NULL,
    valeur_mesure DECIMAL(10,2) NOT NULL,
    fiabilite_mesure INTEGER,
    est_valeur_estimee BOOLEAN DEFAULT FALSE,
    horodatage TIMESTAMP NOT NULL,
    CONSTRAINT fk_station FOREIGN KEY (id_station) REFERENCES meteo_dw.dim_station(id_station),
    CONSTRAINT fk_localisation FOREIGN KEY (id_localisation) REFERENCES meteo_dw.dim_localisation(id_localisation),
    CONSTRAINT fk_temps FOREIGN KEY (id_temps) REFERENCES meteo_dw.dim_temps(id_temps),
    CONSTRAINT fk_type_mesure FOREIGN KEY (id_type_mesure) REFERENCES meteo_dw.dim_type_mesure(id_type_mesure)
);

-- Indexes for performance
CREATE INDEX idx_fait_station ON meteo_dw.fait_observations(id_station);
CREATE INDEX idx_fait_temps ON meteo_dw.fait_observations(id_temps);
CREATE INDEX idx_fait_type_mesure ON meteo_dw.fait_observations(id_type_mesure);
CREATE INDEX idx_fait_localisation ON meteo_dw.fait_observations(id_localisation);