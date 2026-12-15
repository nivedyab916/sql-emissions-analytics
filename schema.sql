-- SQL Emissions Analytics: schema

CREATE TABLE companies (
    company_id   INTEGER PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    sector       VARCHAR(50)  NOT NULL,
    country      VARCHAR(50)  NOT NULL
);

CREATE TABLE facilities (
    facility_id  INTEGER PRIMARY KEY,
    company_id   INTEGER NOT NULL REFERENCES companies(company_id),
    city         VARCHAR(50) NOT NULL
);

CREATE TABLE emissions (
    emission_id  INTEGER PRIMARY KEY,
    facility_id  INTEGER NOT NULL REFERENCES facilities(facility_id),
    year         INTEGER NOT NULL,
    month        INTEGER NOT NULL CHECK (month BETWEEN 1 AND 12),
    scope        INTEGER NOT NULL CHECK (scope IN (1,2,3)),
    co2_tonnes   DECIMAL(10,2) NOT NULL
);

-- Speeds up lookups by facility and period
CREATE INDEX idx_emissions_facility_period
ON emissions(facility_id, year, month);
