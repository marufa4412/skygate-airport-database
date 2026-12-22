-- Airport operations schema (MySQL 8). Structure only, no data.
CREATE DATABASE IF NOT EXISTS airportdb;
USE airportdb;

-- ---------- Table: airport ----------
CREATE TABLE airport (
    airport_id   INT PRIMARY KEY,
    airport_name VARCHAR(150) NOT NULL,
    city         VARCHAR(100) NOT NULL,
    country      VARCHAR(100) NOT NULL,
    iata_code    VARCHAR(3)   NOT NULL
);

-- ---------- Table: airline ----------
CREATE TABLE airline (
    airline_id   INT PRIMARY KEY,
    airline_name VARCHAR(100) NOT NULL,
    country      VARCHAR(100) NOT NULL,
    iata_code    VARCHAR(2)   NOT NULL
);

-- ---------- Table: flight ----------
CREATE TABLE flight (
    flight_id            INT PRIMARY KEY,
    flight_number         VARCHAR(10) NOT NULL,
    airline_id             INT NOT NULL,
    departure_airport_id   INT NOT NULL,
    arrival_airport_id     INT NOT NULL,
    departure_time          DATETIME NOT NULL,
    arrival_time             DATETIME NOT NULL,
    aircraft_type           VARCHAR(50) NOT NULL,
    status                    VARCHAR(20) NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES airline(airline_id),
    FOREIGN KEY (departure_airport_id) REFERENCES airport(airport_id),
    FOREIGN KEY (arrival_airport_id) REFERENCES airport(airport_id)
);

-- ---------- Table: passenger ----------
CREATE TABLE passenger (
    passenger_id   INT PRIMARY KEY,
    passenger_name VARCHAR(100) NOT NULL,
    email          VARCHAR(150) NOT NULL,
    phone          VARCHAR(30)  NOT NULL,
    nationality    VARCHAR(50)  NOT NULL
);

-- ---------- Table: booking ----------
CREATE TABLE booking (
    booking_id     INT PRIMARY KEY,
    passenger_id   INT NOT NULL,
    flight_id      INT NOT NULL,
    booking_date   DATE NOT NULL,
    seat_number    VARCHAR(5) NOT NULL,
    travel_class   VARCHAR(20) NOT NULL,
    fare           DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (passenger_id) REFERENCES passenger(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES flight(flight_id)
);

-- ---------- Indexes for performance ----------
CREATE INDEX idx_flight_airline_id ON flight(airline_id);
CREATE INDEX idx_flight_dep_airport ON flight(departure_airport_id);
CREATE INDEX idx_flight_arr_airport ON flight(arrival_airport_id);
CREATE INDEX idx_booking_passenger_id ON booking(passenger_id);
CREATE INDEX idx_booking_flight_id ON booking(flight_id);
