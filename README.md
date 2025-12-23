
## Query 1: JOIN
**Retrieve booking information along with customer and vehicle details**
```
SELECT 
  b.booking_id,
  u.name AS customer_name,
  v.vehicle_name,
  b.start_date,
  b.end_date,
  b.status
FROM bookings as b
INNER JOIN users u 
  ON b.user_id = u.user_id
INNER JOIN vehicles v 
  ON b.vehicle_id = v.vehicle_id;
```
### How it works
- Uses the bookings table as the main table
- INNER JOIN users connects each booking with the customer who made it
- INNER JOIN vehicles connects each booking with the booked vehicle
- Only bookings that have a valid user and a valid vehicle are returned

## Query 2: EXISTS
**Find vehicles that have never been booked**
```
SELECT
  v.vehicle_id,
  v.vehicle_name as name,
  v.type,
  v.model,
  v.registration_number,
  v.rental_price,
  v.status
FROM vehicles as v
WHERE NOT EXISTS (
  SELECT 1
  FROM bookings b
  WHERE b.vehicle_id = v.vehicle_id
);
```
### How it works
- Iterates through each vehicle in the vehicles table
- The NOT EXISTS subquery checks whether any booking exists for that vehicle
- If no related booking is found, the vehicle is included in the result set

### Result
- Vehicles that have never been booked
- Useful for identifying unused or newly added vehicles

### Query 3: WHERE
**Filter vehicles based on specific conditions**
```
select * from vehicles 
where status = 'available' and type = 'car'
```
### How it works
- Retrieves data from the `vehicles` table
- Applies conditions using the `WHERE` clause
- Returns rows where:
  - `status` is `'available'`
  - `type` is `'car'`

### Result
- Only vehicles that are available cars
- Excludes booked vehicles and other vehicle types

### Query 4: GROUP BY and HAVING
**Identify vehicles that have been booked more than two times**
```
SELECT
  v.vehicle_id,
  v.vehicle_name,
  COUNT(b.booking_id) AS total_bookings
FROM vehicles v
JOIN bookings b
  ON v.vehicle_id = b.vehicle_id
GROUP BY
  v.vehicle_id,
  v.vehicle_name
HAVING COUNT(b.booking_id) > 2;
```
### How it works
- Joins the vehicles and bookings tables
- Groups booking records by each vehicle
- Uses COUNT() to calculate the total number of bookings per vehicle
- The HAVING clause filters vehicles that have more than two bookings
  
### Result
- A list of frequently booked (popular) vehicles
- Useful for business analysis and reporting
