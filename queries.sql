SELECT * FROM Participant;
SELECT * FROM Venue;
SELECT * FROM Organizer;
SELECT * FROM Event;
SELECT * FROM Schedule;
SELECT * FROM Ticket_Tier;
SELECT * FROM Ticket;

--Filtering
SELECT * FROM Participant WHERE email like '%gmail.com';
SELECT * FROM Event WHERE event_type = 'Festival';
SELECT * FROM Ticket_Tier WHERE price <= 20.00;
SELECT * FROM Ticket WHERE seat_number IS NOT NULL;
SELECT tier_name, price FROM Ticket_Tier WHERE tier_name = 'VIP';


--Sorting
SELECT * FROM Ticket ORDER BY purchase_date DESC;
SELECT event_id, tier_name, price FROM Ticket_Tier ORDER BY price ASC;


--Aggregating
SELECT event_id, COUNT(*) AS type_count FROM Ticket_Tier GROUP BY event_id;
SELECT event_id, COUNT(*) AS type_count FROM Ticket_Tier GROUP BY event_id ORDER BY type_count DESC;
SELECT event_id AS "Event ID", AVG(price) AS "Average Price" FROM Ticket_Tier GROUP BY event_id;
SELECT event_id AS "Event ID", AVG(price) AS "Average Price" FROM Ticket_Tier GROUP BY event_id ORDER BY "Average Price";
SELECT event_id AS "Event ID", AVG(price) AS "Average Price" FROM Ticket_Tier GROUP BY event_id HAVING AVG(price) > 100;


--String
SELECT CONCAT(first_name, ' ', last_name) AS "Full Name" FROM Participant;
SELECT TRIM(event_name) AS event_name, TRIM(description) AS description FROM Event;

--Date
SELECT event_name, EXTRACT(MONTH FROM start_date) AS start_month FROM Event;
SELECT event_name AS "Events under 100 days from today" FROM Event WHERE end_date - CURRENT_DATE <= 100;

--Case
SELECT venue_name,
 CASE
 WHEN country = 'Germany' THEN 'Europe'
 WHEN country = 'Ethiopia' THEN 'Africa'
 WHEN country = 'Canada' THEN 'North America'
 ELSE 'Other'
 END AS continent
FROM Venue;

--Updates and Deletes
INSERT INTO Venue (venue_id, venue_name, street, city, country, capacity, contact_phone) VALUES 
(4, 'Theresienwiese', 'Bavariaring 5', 'Munich', 'Germany', 500, '+49 89 81613173');
UPDATE Event SET venue_id = 4 WHERE event_id = 1;
commit;
SELECT event_id, event_name, venue_id FROM Event;

--Joins
SELECT p.first_name, p.last_name, t.purchase_date, t.status 
FROM Participant p INNER JOIN Ticket t 
ON p.participant_id = t.participant_id;

SELECT CONCAT(p.first_name, ' ', p.last_name) AS "Full Name", COUNT(t.participant_id) AS "No of Tickets Purchased"
FROM Participant p 
INNER JOIN Ticket t ON p.participant_id = t.participant_id
GROUP BY p.first_name, p.last_name, t.participant_id;

SELECT e.event_name, v.venue_name, CONCAT(v.street, ', ', v.city, ', ', v.country) AS address
FROM Event e
RIGHT JOIN Venue v ON e.venue_id = v.venue_id;

SELECT e.event_name, tt.tier_name, tt.price,
COUNT(CASE WHEN t.status = 'Confirmed' THEN 1 END) AS tickets_sold
FROM Event e
INNER JOIN Ticket_Tier tt ON e.event_id = tt.event_id
INNER JOIN Ticket t ON tt.tier_id = t.tier_id
GROUP BY e.event_name, tt.tier_name, tt.price
ORDER BY e.event_name ASC;

SELECT e.event_name,
SUM(CASE WHEN t.status = 'Confirmed' THEN tt.price ELSE 0 END) AS total_revenue
FROM Event e
INNER JOIN Ticket_Tier tt ON e.event_id = tt.event_id
INNER JOIN Ticket t ON tt.tier_id = t.tier_id
GROUP BY e.event_name
ORDER BY e.event_name ASC;

--Procedure
CREATE OR REPLACE PROCEDURE CheckAvailableTicket(IN input_tier_id INT, OUT availability_status VARCHAR(50))
LANGUAGE plpgsql
AS $$
DECLARE amount_available INT;
BEGIN
    SELECT quantity_available INTO amount_available FROM Ticket_Tier WHERE tier_id = input_tier_id;
    IF amount_available > 0 THEN
        availability_status := 'Tickets Available';
    ELSE
        availability_status := 'Tickets Not Available';
    END IF;
END;
$$;

DO $$
DECLARE status VARCHAR(50);
BEGIN
    CALL CheckAvailableTicket(1, status);
    RAISE NOTICE '%', status;
END;
$$;