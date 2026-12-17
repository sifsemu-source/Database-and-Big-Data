DROP DATABASE IF EXISTS Event_Management;
CREATE DATABASE Event_Management;
USE Event_Management;

DROP TABLE IF EXISTS Participant CASCADE;
CREATE TABLE Participant (
  participant_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  phone VARCHAR(20),
  date_of_birth DATE
);

DROP TABLE IF EXISTS Venue CASCADE;
CREATE TABLE Venue (
  venue_id INT PRIMARY KEY,
  venue_name VARCHAR(100) NOT NULL,
  street VARCHAR(150) NOT NULL,
  city VARCHAR(100) NOT NULL,
  country VARCHAR(100),
  capacity INT NOT NULL,
  contact_phone VARCHAR(20)
);

DROP TABLE IF EXISTS Organizer CASCADE;
CREATE TABLE Organizer (
  organizer_id INT PRIMARY KEY,
  organizer_name VARCHAR(100) NOT NULL,
  contact_person VARCHAR(100),
  email VARCHAR(100) NOT NULL UNIQUE,
  phone VARCHAR(20)
);

DROP TABLE IF EXISTS Event CASCADE;
CREATE TABLE Event (
  event_id INT PRIMARY KEY,
  event_name VARCHAR(150) NOT NULL,
  event_type VARCHAR(50),
  description VARCHAR(400),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  venue_id INT NOT NULL,
  organizer_id INT NOT NULL,
  FOREIGN KEY (venue_id) REFERENCES Venue(venue_id),
  FOREIGN KEY (organizer_id) REFERENCES Organizer(organizer_id)
);

DROP TABLE IF EXISTS Schedule CASCADE;
CREATE TABLE Schedule (
  schedule_id INT PRIMARY KEY,
  event_id INT NOT NULL,
  session_title VARCHAR(150) NOT NULL,
  session_date DATE,
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  room_name VARCHAR(80),
  FOREIGN KEY (event_id) REFERENCES Event(event_id)
);

DROP TABLE IF EXISTS Ticket_Tier CASCADE;
CREATE TABLE Ticket_Tier (
  tier_id INT PRIMARY KEY,
  event_id INT NOT NULL,
  tier_name VARCHAR(50) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  quantity_available INT NOT NULL,
  FOREIGN KEY (event_id) REFERENCES Event(event_id)
);

DROP TABLE IF EXISTS Ticket CASCADE;
CREATE TABLE Ticket (
  ticket_id INT PRIMARY KEY,
  participant_id INT NOT NULL,
  tier_id INT NOT NULL,
  purchase_date DATE NOT NULL,
  seat_number VARCHAR(10),
  status VARCHAR(20),
  FOREIGN KEY (participant_id) REFERENCES Participant(participant_id),
  FOREIGN KEY (tier_id) REFERENCES Ticket_Tier(tier_id)
);

--################### Inserting Sample Data #####################

INSERT INTO Participant (participant_id, first_name, last_name, email, phone, date_of_birth) VALUES 
(1, 'Sifan', 'Dagne', 'sifandagne1212@gmail.com', '+49 151 23456789', '2003-06-23'),
(2, 'Arthur', 'Matthews', 'arthmat3223@hotmail.com', '+49 151 34458737', '1990-10-15'),
(3, 'Jonas', 'Mueller', 'jonmuel2222@proton.me', '+49 162 3456789', '1984-02-04'),
(4, 'Abgail', 'Jones', 'abjones3553@gmail.com', '+49 151 25432343', '2005-12-10');


INSERT INTO Venue (venue_id, venue_name, street, city, country, capacity, contact_phone) VALUES
(1, 'Isar Forum Muenchen', 'Beispielweg 5', 'Munich', 'Germany', 588, '+49 89 11213243'),
(2, 'Millennium Hall', 'Bole Road', 'Addis Ababa', 'Ethiopia', 3500, '+251 11 0201235'),
(3, 'Maple Convention Centre', '100 King Street', 'Toronto', 'Canada', '1000', '+1 416 0102056');


INSERT INTO Organizer (organizer_id, organizer_name, contact_person, email, phone) VALUES
(1, 'Kulturwerk Sued', 'Stefan Krause', 'kontakt@kulturwerk.com', '+49 89 11345453'),
(2, 'Addis Ababa Culture Bureau', 'Bekele Garedew', 'contact@aacb.gov.et', '+251 11 211212'),
(3, 'Toronto AI Community', 'Amara Okafor', 'hello@toraicom.org', '+1 416 32321245');


INSERT INTO Event (event_id, event_name, event_type, description, start_date, end_date, venue_id, organizer_id) VALUES
(1, 'Bavarian Food Festival', 'Festival', 'Food, beer and live music', '2027-05-15', '2027-05-16', 1, 1),
(2, 'Addis Culture Night', 'Festival', 'Ethiopian music, dance and art', '2027-02-05', '2027-02-05', 2, 2),
(3, 'Toronto AI Conference', 'Conference', 'Applied machine learning for industry', '2027-01-14', '2027-01-15', 3, 3),
(4, 'Great Irrecha Concert', 'Concert', 'Live cultural music and coffee ceremony', '2027-06-12', '2027-06-12', 2, 2);


INSERT INTO Schedule (schedule_id, event_id, session_title, session_date, start_time, end_time, room_name) VALUES
(1, 1, 'Opening and Tasting Traditional Food', '2027-05-15', '12:00', '14:00', 'Festival Tent'),
(2, 1, 'Live Folk Music', '2027-05-16', '15:00', '18:00', 'Main Stage'),
(3, 2, 'Traditional Dance and Music', '2027-02-05', '17:00', '19:00', 'Millennium Compound'),
(4, 2, 'Art Viewing', '2027-02-05', '19:30', '21:00', 'Main Hall'),
(5, 3, 'Keynote', '2027-01-14', '09:00', '10:00', 'Auditorium'),
(6, 3, 'Ethical and Responsible AI Panel', '2027-01-15', '14:00', '15:40', 'Room 404'),
(7, 4, 'Coffee Ceremony', '2027-06-12', '14:00', '15:00', 'Hall 1'),
(8, 4, 'Music Concert', '2027-06-12', '15:20', '18:00', 'Millennium Compound');


INSERT INTO Ticket_Tier (tier_id, event_id, tier_name, price, quantity_available) VALUES
(1, 1, 'Day Pass', 24.99, 400),
(2, 1, 'Weekend Pass', 39.99, 180),
(3, 2, 'Regular', 8.00, 400),
(4, 2, 'VIP', 20.00, 100),
(5, 3, 'Regular', 249.99, 700),
(6, 3, 'VIP', 599.99, 80),
(7, 4, 'Early Bird', 10.00, 90),
(8, 4, 'Regular', 15.00, 500),
(9, 4, 'VIP', 30.00, 100);


INSERT INTO Ticket (ticket_id, participant_id, tier_id, purchase_date, seat_number, status) VALUES
(1, 1, 4, '2026-11-10', NULL, 'Confirmed'),
(2, 2, 5, '2026-11-07', 'F14', 'Confirmed'),
(3, 3, 1, '2026-12-02', NULL, 'Pending'),
(4, 4, 7, '2026-11-15', NULL, 'Cancelled'),
(5, 1, 2, '2026-11-05', NULL, 'Confirmed'),
(6, 1, 9, '2026-11-18', NULL, 'Cancelled'),
(7, 1, 8, '2026-11-18', NULL, 'Pending');

