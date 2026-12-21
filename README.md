# EventHive – Event Management and Booking System

## Project Overview

EventHive is a PostgreSQL database project designed for an event management and booking system.

It manages users, events, and event bookings. Users can organize events, attendees can book tickets, and the system keeps track of available seats, booking statuses, and revenue generated from confirmed bookings.

The project demonstrates relational database design, primary keys, foreign keys, constraints, relationships, and different SQL querying techniques, including INNER JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT, and SUM.

---

## Design Considerations

- The database consists of three main tables: `users`, `events`, and `bookings`.
- A user can organize multiple events.
- A user can book multiple events as an attendee.
- Each event can have multiple bookings from different attendees.
- User roles are managed using a role column with a default value of `attendee`.
- Event prices cannot be negative.
- Total seats must be greater than zero.
- Available seats must always remain between zero and the total number of seats.
- Booking ticket quantities must be positive.
- Booking statuses are used to distinguish confirmed and cancelled bookings.
- The total booking price is stored in the bookings table so that historical booking prices remain unchanged if the event price changes later.
- Foreign keys maintain referential integrity between related tables.
- Every table includes `created_at` and `updated_at` timestamps to track record creation and modification.
- CHECK constraints are used to maintain valid data and prevent invalid values.

---

## Database Tables

### 1. Users Table

The `users` table stores information about registered users, including event organizers and attendees.

**Attributes:**

- `id` – Primary Key, auto-generated.
- `name` – User's full name (required).
- `email` – User's email address (required and unique).
- `password` – User's hashed password (required).
- `role` – User role (default: attendee).
- `created_at` – Record creation timestamp.
- `updated_at` – Record modification timestamp.

### 2. Events Table

The `events` table stores information about events created by organizers.

**Attributes:**

- `id` – Primary Key, auto-generated.
- `title` – Event title (required).
- `description` – Event description (required).
- `category` – Event category (required).
- `date` – Event date and time (required).
- `location` – Event location (required).
- `total_seats` – Total number of seats (must be greater than zero).
- `available_seats` – Currently available seats (between zero and total seats).
- `price` – Price per ticket (must be zero or greater).
- `organizer_id` – Foreign Key referencing `users(id)`.
- `created_at` – Record creation timestamp.
- `updated_at` – Record modification timestamp.

### 3. Bookings Table

The `bookings` table stores ticket booking information. It connects attendees with events and maintains booking details.

**Attributes:**

- `id` – Primary Key, auto-generated.
- `event_id` – Foreign Key referencing `events(id)`.
- `attendee_id` – Foreign Key referencing `users(id)`.
- `tickets_booked` – Number of tickets booked.
- `total_price` – Total booking amount.
- `status` – Booking status (confirmed or cancelled).
- `created_at` – Record creation timestamp.
- `updated_at` – Record modification timestamp.

---

## Table Relationships

| Relationship      | Forward | Reverse | Meaning                                                                                                                       |
| ----------------- | ------- | ------- | ----------------------------------------------------------------------------------------------------------------------------- |
| Users → Events    | 1:N     | N:1     | One user can organize multiple events. Each event belongs to one organizer.                                                   |
| Users → Bookings  | 1:N     | N:1     | One attendee can make multiple bookings. Each booking belongs to one attendee.                                                |
| Events → Bookings | 1:N     | N:1     | One event can have multiple bookings. Each booking belongs to one event.                                                      |
| Users ↔ Events    | M:N     | M:N     | Attendees can book multiple events, and each event can have multiple attendees. The bookings table manages this relationship. |

---

## Entity Relationship Diagram (ERD)

The ERD illustrates the relationships between the three database tables: users, events, and bookings.

**ERD Link:**

[EventHive Database ERD](https://drive.google.com/drive/u/0/folders/1PFN1XncK3sF01t0fRS2OW0Exud-2mNOu)

---

## queries.sql Explanation

All four SQL queries are written in the `queries.sql` file in the required order. Each query is labelled with a comment explaining its purpose.

### Query 1: INNER JOIN

**Requirement:**

Display all booking information along with the attendee's name and the corresponding event title. Include both confirmed and cancelled bookings.

**Explanation:**

The `bookings` table is joined with the `users` table using `attendee_id` and with the `events` table using `event_id`.

INNER JOIN retrieves bookings that have matching attendees and events.

Both confirmed and cancelled bookings are included because there is no status-based filtering.

The result is ordered by booking ID to maintain a consistent booking history.

### Query 2: NOT EXISTS

**Requirement:**

Find all events that have never received any bookings.

**Explanation:**

The query uses a correlated subquery with `NOT EXISTS`.

For each event, the inner query checks whether any corresponding booking exists in the `bookings` table.

`NOT EXISTS` returns an event only when no matching booking is found.

Cancelled bookings are also considered bookings. Therefore, an event with only cancelled bookings will not appear in this result.

### Query 3: WHERE

**Requirement:**

Find technology-related events scheduled on or after February 1, 2027, at 10:00 AM Bangladesh time, that still have available seats.

**Explanation:**

The query uses the WHERE clause to filter events based on three conditions:

1. The event category must be technology-related.
2. The event date must be on or after February 1, 2027, at 10:00 AM (+06:00).
3. The event must have at least one available seat.

The conditions are combined using the AND operator.

Events that do not satisfy all three conditions are excluded from the result.

### Query 4: GROUP BY and HAVING

**Requirement:**

Report only events with more than two confirmed bookings.

For each qualifying event, display:

- Event ID
- Event title
- Number of confirmed bookings
- Total tickets sold
- Revenue from confirmed bookings

Keep events with the same title separate. Show the highest revenue first. If two events have the same revenue, show the smaller event ID first.

**Explanation:**

The query uses the `WHERE` clause to include only confirmed bookings before grouping.

`GROUP BY` groups bookings using the event ID and title. Grouping by event ID ensures that different events with identical titles remain separate.

The following aggregate functions are used:

- `COUNT()` counts the number of confirmed bookings for each event.
- `SUM()` calculates the total number of tickets sold.
- `SUM()` also calculates the total revenue generated from confirmed bookings.

The `HAVING` clause filters grouped results and keeps only events with more than two confirmed bookings.

Finally, `ORDER BY` sorts the results by revenue in descending order, followed by event ID in ascending order.

---

## Key Features

- Three-table relational database design.
- Proper use of Primary Keys and Foreign Keys.
- One-to-Many and Many-to-Many relationships.
- CHECK constraints for data validation.
- Default values and unique constraints.
- Automatic timestamp management.
- INNER JOIN for retrieving related records.
- NOT EXISTS for identifying events without bookings.
- WHERE for filtering event records.
- GROUP BY and HAVING for grouped booking reports.
- Aggregate functions including COUNT and SUM.
- Revenue calculation based on confirmed bookings.
- SQL queries designed to maintain correct results even when multiple events have the same title.

---

## Technologies Used

- **Database:** PostgreSQL
- **Database Management Tool:** Beekeeper Studio
- **ERD Design:** dbdiagram.io / DrawSQL
- **Query Language:** SQL

---

## Viva Video

https://drive.google.com/drive/u/0/folders/1RC9IHFZ6lsP3nGbrr4-RFiiPhrzINcXI

[Paste your Google Drive or YouTube video link here]

Make sure the video link is publicly accessible or shared with the required permissions.

---

## Conclusion

EventHive demonstrates how a relational database can be designed for a practical event management and ticket booking system.

Through its three related tables, appropriate constraints, and SQL queries, the project shows how PostgreSQL can manage event information, user relationships, booking history, available seats, and ticket revenue efficiently.

The project also demonstrates practical knowledge of relational database concepts and essential SQL operations used in real-world applications.
