-- CreateDatabase
create database football_ticket_booking_system_database;

-- DROP TABLES IF THEY ALREADY EXIST TO PREVENT CONFLICTS
DROP TABLE IF EXISTS users;

DROP TABLE IF EXISTS matches;

DROP TABLE IF EXISTS bookings;

-- CreateUsersTable
CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  full_name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  role VARCHAR(50) CHECK (role IN ('Ticket Manager', 'Football Fan')) NOT NULL,
  phone_number VARCHAR(25)
);

-- CreateMatchesTable
CREATE TABLE matches (
  match_id SERIAL PRIMARY KEY,
  fixture VARCHAR(255) NOT NULL,
  tournament_category VARCHAR(100) NOT NULL,
  base_ticket_price INT CHECK (base_ticket_price >= 0),
  match_status VARCHAR(50) CHECK (
    match_status IN (
      'Available',
      'Selling Fast',
      'Sold Out',
      'Postponed'
    )
  ) NOT NULL
);

-- CreateBookingsTable
CREATE TABLE bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id INT REFERENCES users (user_id) ON DELETE CASCADE,
  match_id INT REFERENCES matches (match_id) ON DELETE CASCADE,
  seat_number VARCHAR(10),
  payment_status VARCHAR(50) CHECK (
    payment_status IN ('Pending', 'Confirmed', 'Cancelled', 'Refunded')
  )
);