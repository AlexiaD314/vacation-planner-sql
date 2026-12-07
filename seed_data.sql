USE vacation_planner;

-- 1. Users
INSERT INTO users (full_name, email, preferred_currency) VALUES
('Alexia Dohotari', 'alexia@example.com', 'EUR'),
('Daria Pop', 'daria.pop@example.com', 'EUR'),
('Andrei Luca', 'andrei.luca@example.com', 'RON');

-- 2. Trips
INSERT INTO trips (user_id, trip_name, start_date, end_date, total_budget, status) VALUES
(1, 'Central Europe Autumn Getaway', '2026-10-15', '2026-10-21', 1100.00, 'Booked'),
(1, 'Northern Italy Cultural & Lake Tour', '2027-04-10', '2027-04-16', 1350.00, 'Planning'),
(2, 'Iberian Coast Spring Escape', '2027-05-02', '2027-05-08', 1200.00, 'Booked'),
(3, 'Transylvania Weekend Retreat', '2026-11-20', '2026-11-22', 1400.00, 'Completed');

-- 3. Destinations
INSERT INTO destinations (trip_id, city, country, arrival_date, departure_date) VALUES
-- Trip 1: Central Europe
(1, 'Vienna', 'Austria', '2026-10-15', '2026-10-18'),
(1, 'Prague', 'Czech Republic', '2026-10-18', '2026-10-21'),
-- Trip 2: Northern Italy
(2, 'Milan', 'Italy', '2027-04-10', '2027-04-13'),
(2, 'Como', 'Italy', '2027-04-13', '2027-04-16'),
-- Trip 3: Iberian Coast
(3, 'Lisbon', 'Portugal', '2027-05-02', '2027-05-05'),
(3, 'Porto', 'Portugal', '2027-05-05', '2027-05-08'),
-- Trip 4: Transylvania
(4, 'Brasov', 'Romania', '2026-11-20', '2026-11-22');

-- 4. Accommodations
INSERT INTO accommodations (destination_id, property_name, address, check_in, check_out, total_cost, booking_reference) VALUES
(1, 'Hotel Rathauspark', 'Rathausstrasse 17, Vienna', '2026-10-15', '2026-10-18', 320.00, 'VIE-88412'),
(2, 'Old Town Boutique Suites', 'Celetna 12, Prague', '2026-10-18', '2026-10-21', 270.00, 'PRG-55209'),
(3, 'Brera Design Apartments', 'Via Solferino 24, Milan', '2027-04-10', '2027-04-13', 360.00, 'MIL-30194'),
(4, 'Villa Lakeview Bellagio', 'Lungolago Europa 8, Como', '2027-04-13', '2027-04-16', 390.00, 'CMO-77410'),
(5, 'Alfama Heritage Stay', 'Rua dos Remedios 45, Lisbon', '2027-05-02', '2027-05-05', 310.00, 'LIS-61902'),
(6, 'Ribeira Riverside Loft', 'Cais da Ribeira 19, Porto', '2027-05-05', '2027-05-08', 285.00, 'OPO-90231'),
(7, 'Piata Sfatului Guest House', 'Strada Republicii 10, Brasov', '2026-11-20', '2026-11-22', 520.00, 'BV-11048');

-- 5. Itinerary Items via Stored Procedure
-- Trip 1: Vienna & Prague
CALL sp_add_itinerary_item(1, '2026-10-15', '15:30:00', 'Check-in & Historic Center Walk', 'Sightseeing', 0.00);
CALL sp_add_itinerary_item(1, '2026-10-16', '10:00:00', 'Schonbrunn Palace & Gardens Tour', 'Sightseeing', 29.00);
CALL sp_add_itinerary_item(1, '2026-10-16', '19:00:00', 'Traditional Viennese Dinner', 'Dining', 35.00);
CALL sp_add_itinerary_item(1, '2026-10-17', '11:00:00', 'Belvedere Museum Exhibition', 'Sightseeing', 18.00);
CALL sp_add_itinerary_item(1, '2026-10-18', '08:45:00', 'RegioJet Train Vienna to Prague', 'Transport', 24.00);

CALL sp_add_itinerary_item(2, '2026-10-18', '16:00:00', 'Old Town Square & Astronomical Clock', 'Sightseeing', 12.00);
CALL sp_add_itinerary_item(2, '2026-10-19', '09:30:00', 'Charles Bridge & Prague Castle Complex', 'Sightseeing', 22.00);
CALL sp_add_itinerary_item(2, '2026-10-20', '14:00:00', 'Vltava River Sightseeing Cruise', 'Event', 20.00);
CALL sp_add_itinerary_item(2, '2026-10-20', '20:00:00', 'Jazz Club Evening in Mala Strana', 'Event', 18.00);

-- Trip 2: Milan & Como
CALL sp_add_itinerary_item(3, '2027-04-11', '09:30:00', 'Duomo di Milano Rooftop & Cathedral', 'Sightseeing', 25.00);
CALL sp_add_itinerary_item(3, '2027-04-12', '14:30:00', 'Pinacoteca di Brera Gallery', 'Sightseeing', 15.00);
CALL sp_add_itinerary_item(3, '2027-04-13', '09:00:00', 'Trenord Regional Train to Como', 'Transport', 6.50);

CALL sp_add_itinerary_item(4, '2027-04-14', '10:30:00', 'Lake Como Ferry Pass (Bellagio & Varenna)', 'Transport', 18.00);
CALL sp_add_itinerary_item(4, '2027-04-15', '12:00:00', 'Villa del Balbianello Gardens Visit', 'Sightseeing', 24.00);

-- Trip 3: Lisbon & Porto
CALL sp_add_itinerary_item(5, '2027-05-03', '10:00:00', 'Belem Tower & Jeronimos Monastery', 'Sightseeing', 20.00);
CALL sp_add_itinerary_item(5, '2027-05-04', '20:30:00', 'Live Fado Dinner Show in Alfama', 'Event', 45.00);
CALL sp_add_itinerary_item(6, '2027-05-06', '15:00:00', 'Livraria Lello & Clerigos Tower', 'Sightseeing', 16.00);

-- Trip 4: Brasov
CALL sp_add_itinerary_item(7, '2026-11-21', '10:00:00', 'Black Church & Tampa Cable Car', 'Sightseeing', 65.00);
