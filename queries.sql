-- EventHive Event Management · queries.sql
-- Database: PostgreSQL
-- Tables used: users, events, bookings

-- Query 1
-- INNER JOIN across all three tables, ordered by booking ID.
SELECT
  b.id AS booking_id,
  u.name AS attendee_name,
  e.id AS event_id,
  e.title AS event_title,
  b.tickets_booked,
  b.total_price,
  b.status
FROM
  bookings b
  INNER JOIN users u ON b.attendee_id = u.id
  INNER JOIN events e ON b.event_id = e.id
ORDER BY
  b.id ASC;

-- Query 2
-- Events that have never received any bookings.
-- NOT EXISTS excludes events with any booking history,
-- including cancelled bookings.
SELECT
  e.id AS event_id,
  e.title,
  e.category
FROM
  events e
WHERE
  NOT EXISTS (
    SELECT
      1
    FROM
      bookings b
    WHERE
      b.event_id = e.id
  )
ORDER BY
  e.id ASC;

-- Query 3
-- Tech events with available seats on or after the specified date.
-- Ordered by event date, then event ID.
SELECT
  id AS event_id,
  title,
  available_seats,
  price
FROM
  events
WHERE
  category = 'tech'
  AND available_seats >= 1
  AND date >= '2027-02-01 09:00:00+06'
ORDER BY
  date ASC,
  id ASC;
  