# EventHive Event Management System

## Project Overview

EventHive is a PostgreSQL database project designed for event management and ticket booking.

It stores users, events, and bookings, and answers practical questions such as booking history, events without bookings, available tech events, and event revenue.

The project demonstrates relational database design using primary keys, foreign keys, constraints, and core SQL query techniques including joins, existence checks, filtering, and grouping.

---

## Design Considerations

- The database has three tables: users, events, and bookings.
- Both attendees and organizers can book events, but organizers cannot book their own events.
- Only users with the organizer role can organize events.
- A user can book the same event multiple times.
- User roles and booking statuses use CHECK constraints instead of ENUM types.
- Different events can have the same title.
- Available seats must remain between zero and total seats.
- Available seats initially equal total seats.
- Confirmed bookings reduce available seats, and cancellations restore them.
- Cancelled bookings remain in the booking history but are excluded from sales and revenue calculations.
- The total booking price is based on the event price at booking time and remains unchanged if the event price changes later.
- Passwords must be stored as hashes, never as plain text.
- Every table has `created_at` and `updated_at` timestamps.
- The `updated_at` timestamp automatically updates when a row is modified.

---

## Database Tables

### Users Table

Stores information about attendees and organizers.

**Attributes:**

- id (Primary Key, auto-generated)
- name (required)
- email (Unique, required)
- password (required, hashed)
- role (attendee or organizer, default attendee)
- created_at, updated_at

---

### Events Table

Stores information about events created by organizers.

**Attributes:**

- id (Primary Key, auto-generated)
- title (required, not unique)
- description (required)
- category (required)
- date (event date and time)
- location (required)
- total_seats (greater than 0)
- available_seats (between 0 and total_seats)
- price (0 or more, two decimal places)
- organizer_id (Foreign Key referencing Users)
- created_at, updated_at

---

### Bookings Table

Stores ticket booking information and connects users with events.

**Attributes:**

- id (Primary Key, auto-generated)
- event_id (Foreign Key referencing Events)
- attendee_id (Foreign Key referencing Users)
- tickets_booked (at least 1)
- total_price (0 or more, fixed at booking time)
- status (confirmed or cancelled, default confirmed)
- created_at, updated_at

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| User → Events | 1:N | N:1 | An organizer can organize zero or more events. Each event belongs to exactly one organizer. |
| User → Bookings | 1:N | N:1 | A user can make zero or more bookings. Each booking belongs to exactly one user. |
| Event → Bookings | 1:N | N:1 | An event can receive zero or more bookings. Each booking belongs to exactly one event. |
| Users ↔ Events | M:N | M:N | A user can book many events, and an event can be booked by many users. The bookings table connects them and stores ticket quantity, total price, and booking status. |

---

## ERD

[EventHive Database ERD](https://drawsql.app/teams/sharmin-akter-3/diagrams/eventhive-assignment3)

---

## queries.sql Explanation

All four queries are written in the `queries.sql` file in the required order, and each query is labelled with a comment.

---

### Query 1: INNER JOIN

**Requirement:**

Show every booking with the attendee's name, event details, tickets booked, total price, and booking status.

**Explanation:**

The bookings table is joined with the users table through attendee_id and with the events table through event_id using INNER JOIN.

Both confirmed and cancelled bookings are included in the result.

The result is sorted by booking ID in ascending order.

---

### Query 2: NOT EXISTS

**Requirement:**

Find events that have never received any bookings.

**Explanation:**

The NOT EXISTS subquery checks whether any booking record exists for each event.

An event is included only when no booking record references it.

Events with cancelled bookings are excluded because they still have booking history.

The result is sorted by event ID in ascending order.

---

### Query 3: WHERE

**Requirement:**

Find tech events with at least one available seat on or after February 1, 2027, at 9:00 AM (UTC+06:00).

**Explanation:**

The WHERE clause combines three conditions using AND:

- The event category must be tech.
- Available seats must be at least one.
- The event date must be on or after the specified date and time.

The result is sorted by event date in ascending order, followed by event ID in ascending order.

---

### Query 4: GROUP BY and HAVING

**Requirement:**

Find events with more than two confirmed bookings and display the number of confirmed bookings, total tickets sold, and total revenue.

**Explanation:**

The WHERE clause filters out cancelled bookings before grouping.

GROUP BY groups bookings by event ID and title, keeping events with identical titles separate.

COUNT calculates the number of confirmed bookings, while SUM calculates the total tickets sold and revenue.

HAVING filters the grouped results to include only events with more than two confirmed bookings.

The result is sorted by revenue in descending order, followed by event ID in ascending order.

---

## Key Features

- Relational database design with three connected tables
- Primary keys, foreign keys, and database constraints
- Role-based event organization and booking rules
- Seat availability and booking cancellation rules
- Historical booking price preservation
- Automatic timestamp updates
- Use of INNER JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT, and SUM
- SQL queries tested in PostgreSQL using a sample dataset of 5 users, 7 events, and 15 bookings

---

## Viva Video

[EventHive Viva Video](https://drive.google.com/file/d/1KM_VaxvHM1RTqnSAGHRerTNFJMviWpcW/view?usp=sharing)

---

## Conclusion

EventHive demonstrates how an event management and ticket booking system can be modelled using three related database tables.

The project applies relational database design principles and SQL query techniques to retrieve booking information, filter available events, identify events without bookings, and generate event revenue reports.
