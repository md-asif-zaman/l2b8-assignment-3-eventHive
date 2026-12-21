-- EventHive, Event Management System
-- Database: PostgreSQL
-- Tables used: users, events, bookings

-- Query 1
-- Booking history

select b.id as booking_id, u.name as attendee_name, e.id as event_id, 
  e.title as event_title, b.tickets_booked, b.total_price, b.status
from bookings as b
  inner join users as u on u.id = b.attendee_id
  inner join events as e on e.id = b.event_id
  order by b.id asc;


-- Query 2 
-- Events with no booking history

select e.id as event_id, e.title, e.category 
  from events as e
    where not exists (
      select 1 from bookings as b
      where b.event_id = e.id
  )
  order by e.id asc;


-- Query 3 
--Available tech events

select id as event_id, title, available_seats, price 
  from events 
  where category = 'tech' and available_seats > 0 
    and date >= '2027-02-01 09:00:00+06'
    order by date asc, id asc; 


-- Query 4 
--Ticket sales and revenue

select e.id as event_id, e.title, count(*) as confirmed_bookings,
  sum(b.tickets_booked) as tickets_sold, sum(b.total_price) as revenue
  from events as e
  inner join bookings as b on b.event_id = e.id
  where b.status = 'confirmed'
  group by e.id, e.title
  having count(*) > 2
  order by revenue desc, event_id asc;
