CREATE TABLE races (
    race_id   SERIAL PRIMARY KEY,
    year      INTEGER NOT NULL,
    name      TEXT NOT NULL
);

CREATE TABLE drivers (
    driver_code    CHAR(3) PRIMARY KEY,
    driver_number  INTEGER,
    team           TEXT
);

CREATE TABLE laps (
    lap_id           SERIAL PRIMARY KEY,
    race_id          INTEGER REFERENCES races(race_id),
    driver_code      CHAR(3) REFERENCES drivers(driver_code),
    lap_number       INTEGER,
    lap_time_ms      INTEGER,
    sector1_ms       INTEGER,
    sector2_ms       INTEGER,
    sector3_ms       INTEGER,
    compound         TEXT,
    tyre_life        INTEGER,
    stint            INTEGER,
    pit_in           BOOLEAN,
    speed_st         REAL,
    position         INTEGER,
    is_accurate      BOOLEAN,
    pit_in_time_ms   INTEGER,
    pit_out_time_ms  INTEGER
);