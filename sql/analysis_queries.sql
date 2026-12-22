-- 30 analysis queries on the airport database (MySQL 8)
-- Run schema.sql first and load data into the tables.
USE airportdb;

-- ===== FILTERING AND SORTING =====

-- Q1. Airports located in the USA
SELECT airport_id, airport_name, city, country, iata_code
FROM airport
WHERE country = 'USA';

-- Q2. All airlines in alphabetical order
SELECT airline_name, country
FROM airline
ORDER BY airline_name ASC;

-- Q3. Flights with status Delayed
SELECT flight_number, status
FROM flight
WHERE status = 'Delayed';

-- Q4. Passengers from Bangladesh
SELECT passenger_name, nationality
FROM passenger
WHERE nationality = 'Bangladesh';

-- Q5. Bookings with a fare above 2000
SELECT booking_id , fare
FROM booking
WHERE fare > 2000;

-- Q6. Ten highest fares
SELECT booking_id, fare
FROM booking
ORDER BY fare DESC
LIMIT 10;

-- Q7. Flights operated with a Boeing 777
SELECT flight_number, aircraft_type
FROM flight
WHERE aircraft_type = 'Boeing 777';

-- Q8. Distinct travel classes
SELECT DISTINCT travel_class
FROM booking;

-- Q9. Passengers with an example.com email
SELECT passenger_name, email
FROM passenger
WHERE email LIKE '%example.com';

-- Q10. Departures between 1 and 8 September 2026
SELECT flight_id, departure_time
FROM flight
WHERE departure_time BETWEEN '2026-09-01' AND '2026-09-08'
ORDER BY departure_time;

-- ===== AGGREGATION =====

-- Q11. Number of airports
SELECT COUNT(airport_id) AS total_airports
FROM airport;

-- Q12. Flights per airline
SELECT al.airline_name, COUNT(f.flight_id) AS flight_count
FROM airline al
INNER JOIN flight f 
ON f.airline_id = al.airline_id
GROUP BY al.airline_name
ORDER BY flight_count DESC;

-- Q13. Average fare
SELECT AVG(fare) AS average_fare
FROM booking;

-- Q14. Lowest and highest fare
SELECT MIN(fare) AS min_fare, MAX(fare) AS max_fare
FROM booking;

-- Q15. Total booking revenue
SELECT SUM(fare) AS total_revenue
FROM booking;

-- Q16. Passengers per nationality
SELECT nationality, COUNT(passenger_id) AS passenger_count
FROM passenger
GROUP BY nationality
ORDER BY passenger_count DESC;

-- Q17. Bookings per travel class
SELECT travel_class, COUNT(booking_id) AS booking_count
FROM booking
GROUP BY travel_class
ORDER BY booking_count DESC;

-- Q18. Average fare per travel class
SELECT travel_class, ROUND(AVG(fare), 2) AS average_fare
FROM booking
GROUP BY travel_class
ORDER BY average_fare DESC;

-- Q19. Flights per status
SELECT status, COUNT(flight_id) AS flight_count
FROM flight
GROUP BY status
ORDER BY flight_count DESC;

-- Q20. Airports per country
SELECT country, COUNT(airport_id) AS airport_count
FROM airport
GROUP BY country
ORDER BY airport_count DESC;

-- ===== JOINS =====

-- Q21. Flights with their airline name
SELECT f.flight_id, al.airline_name
FROM flight f
INNER JOIN airline al 
ON f.airline_id = al.airline_id
ORDER BY f.flight_id;

-- Q22. Flights with departure and arrival airport names
SELECT f.flight_number, dep.airport_name AS departure_airport, arr.airport_name AS arrival_airport
FROM flight f
INNER JOIN airport dep 
ON f.departure_airport_id = dep.airport_id
INNER JOIN airport arr 
ON f.arrival_airport_id   = arr.airport_id
ORDER BY f.flight_id;

-- Q23. Bookings with passenger and flight number
SELECT b.booking_id, p.passenger_name, f.flight_number
FROM booking b
INNER JOIN passenger p 
ON b.passenger_id = p.passenger_id
INNER JOIN flight f 
ON b.flight_id = f.flight_id
ORDER BY b.booking_id;

-- Q24. Passengers who booked with Emirates
SELECT DISTINCT p.passenger_id, p.passenger_name, al.airline_name
FROM passenger p
INNER JOIN booking b 
ON b.passenger_id = p.passenger_id
INNER JOIN flight  f 
ON b.flight_id    = f.flight_id
INNER JOIN airline al 
ON f.airline_id  = al.airline_id
WHERE al.airline_name = 'Emirates'
ORDER BY p.passenger_name;

-- Q25. Flights departing from Dubai Intl
SELECT f.flight_number, al.airline_name, dep.airport_name
FROM flight f
INNER JOIN airport dep 
ON f.departure_airport_id = dep.airport_id
INNER JOIN airline al  
ON f.airline_id = al.airline_id
WHERE dep.airport_name = 'Dubai Intl';

-- Q26. Bookings per airline
SELECT al.airline_name, COUNT(b.booking_id) AS total_bookings
FROM airline al
INNER JOIN flight  f 
ON f.airline_id = al.airline_id
INNER JOIN booking b 
ON b.flight_id  = f.flight_id
GROUP BY al.airline_id, al.airline_name
ORDER BY total_bookings DESC;

-- Q27. Average fare per airline
SELECT al.airline_name, ROUND(AVG(b.fare), 2) AS average_fare
FROM airline al
INNER JOIN flight  f 
ON f.airline_id = al.airline_id
INNER JOIN booking b 
ON b.flight_id  = f.flight_id
GROUP BY al.airline_id, al.airline_name
ORDER BY average_fare DESC;

-- Q28. Departing flights per airport
SELECT a.airport_name, COUNT(f.flight_id) AS departing_flights
FROM airport a
INNER JOIN flight f 
ON f.departure_airport_id = a.airport_id
GROUP BY a.airport_id, a.airport_name;

-- Q29. Arriving flights per airport
SELECT a.airport_name, COUNT(f.flight_id) AS arriving_flights
FROM airport a
INNER JOIN flight f 
ON f.arrival_airport_id = a.airport_id
GROUP BY a.airport_id, a.airport_name;

-- Q30. Domestic flights (same departure and arrival country)
SELECT f.flight_number, dep.airport_name AS departure_airport,arr.airport_name AS arrival_airport, dep.country
FROM flight f
INNER JOIN airport dep 
ON f.departure_airport_id = dep.airport_id
JOIN airport arr 
ON f.arrival_airport_id   = arr.airport_id
WHERE dep.country = arr.country;
