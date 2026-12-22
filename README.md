# SkyGate Airport Operations Database

A relational database for a fictional airport operator, with 30 SQL queries that analyse airlines, routes, bookings and fares.
Coursework for Business Database Management at United International University, 2026.

## What is here

| Path | Contents |
|---|---|
| `access/skygate_airport.accdb` | Microsoft Access database: tables, relationships, entry forms, queries and a report |
| `data/flights_flat_file.xlsx` | The 200-flight flat file the Access database was built from |
| `report/flight_operations_report.pdf` | The Flight Operations Report exported from Access |
| `sql/schema.sql` | MySQL schema for the larger airport database |
| `sql/analysis_queries.sql` | 30 MySQL queries: filtering, aggregation and joins |

## Part 1: Access database

The flat file repeats airport, airline and aircraft details on every row. It was split into four related tables:

```mermaid
erDiagram
    AirlinesTbl ||--o{ FlightsTbl : operates
    AircraftTbl ||--o{ FlightsTbl : "is used on"
    AirportsTbl ||--o{ FlightsTbl : "departure and arrival"
```

- Referential integrity links flights to airlines, aircraft and airports.
- Forms use combo boxes, so users pick a name instead of typing an ID.
- Queries list flights by airline and by airport, with a calculated duration.

## Part 2: SQL analysis in MySQL

The queries run on a larger synthetic course dataset: 53 airports, 18 airlines, 2,000 flights, 5,000 passengers and 9,039 bookings.

| Question | Result |
|---|---|
| Total booking revenue (Q15) | 7,090,565.56 |
| Average fare (Q13) | 784.44 |
| Average fare, Economy and First (Q18) | 299.51 and 4,292.98 |
| Delayed flights (Q19) | 170 of 2,000 |
| Domestic flights (Q30) | 72 of 2,000 |

## Running the SQL

Run `sql/schema.sql` in MySQL 8, load data into the tables, then run `sql/analysis_queries.sql`.
The course dataset is not included, so the results above cannot be reproduced from this repository alone.
All names and bookings in the data are synthetic.

**Tools:** Microsoft Access, Microsoft Excel, MySQL
