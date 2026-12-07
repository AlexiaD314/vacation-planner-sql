CREATE DATABASE IF NOT EXISTS vacation_planner
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE vacation_planner;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    preferred_currency CHAR(3) DEFAULT 'EUR',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE trips (
    trip_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    trip_name VARCHAR(120) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_budget DECIMAL(10,2) NOT NULL CHECK (total_budget >= 0),
    status ENUM('Planning', 'Booked', 'Completed', 'Cancelled') DEFAULT 'Planning',
    CHECK (end_date >= start_date),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE destinations (
    destination_id INT AUTO_INCREMENT PRIMARY KEY,
    trip_id INT NOT NULL,
    city VARCHAR(80) NOT NULL,
    country VARCHAR(80) NOT NULL,
    arrival_date DATE NOT NULL,
    departure_date DATE NOT NULL,
    CHECK (departure_date >= arrival_date),
    FOREIGN KEY (trip_id) REFERENCES trips(trip_id) ON DELETE CASCADE
);

CREATE TABLE accommodations (
    accommodation_id INT AUTO_INCREMENT PRIMARY KEY,
    destination_id INT NOT NULL,
    property_name VARCHAR(150) NOT NULL,
    address VARCHAR(200),
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    total_cost DECIMAL(9,2) NOT NULL CHECK (total_cost >= 0),
    booking_reference VARCHAR(50),
    FOREIGN KEY (destination_id) REFERENCES destinations(destination_id) ON DELETE CASCADE
);

CREATE TABLE itinerary_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    destination_id INT NOT NULL,
    activity_date DATE NOT NULL,
    start_time TIME,
    activity_title VARCHAR(150) NOT NULL,
    category ENUM('Sightseeing', 'Transport', 'Dining', 'Event', 'Other') DEFAULT 'Sightseeing',
    estimated_cost DECIMAL(8,2) DEFAULT 0.00,
    is_booked BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (destination_id) REFERENCES destinations(destination_id) ON DELETE CASCADE
);

-- Indexes for fast timeline sorting and budget aggregations
CREATE INDEX idx_trips_user_dates ON trips(user_id, start_date);
CREATE INDEX idx_itinerary_dest_date ON itinerary_items(destination_id, activity_date, start_time);
CREATE INDEX idx_accommodations_dest ON accommodations(destination_id);
