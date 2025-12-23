-- role type enum 
CREATE TYPE role_type AS ENUM('Admin','Customer'); 

-- user tab
CREATE TABLE users (
  user_id serial PRIMARY KEY, 
  name VARCHAR(100) NOT NULL, 
  email VARCHAR(150) UNIQUE NOT NULL, 
  password VARCHAR(50) NOT NULL, 
  phone VARCHAR(15) NOT NULL, 
  role role_type
); 


-- create vehicles type and vehicle availability status type
CREATE TYPE car_type AS ENUM('car','bike', 'truck');
CREATE TYPE availability_status AS ENUM('available','rented','maintenance');

-- create vehicles table
CREATE TABLE vehicles(
  vehicle_id SERIAL PRIMARY KEY, 
  vehicle_name VARCHAR(50) NOT NULL, 
  type car_type, 
  model varchar(50) NOT NULL, 
  registration_number VARCHAR(150) UNIQUE NOT NULL, 
  rental_price INT NOT NULL, 
  status availability_status
)


-- create booking type
CREATE TYPE booking_type AS ENUM ('completed', 'confirmed', 'pending', 'cancelled');

-- create bookings table
CREATE TABLE bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(user_id) ON DELETaE CASCADE,
  vehicle_id INT NOT NULL REFERENCES vehicles(vehicle_id) ON DELETE CASCADE,
  total_cost BIGINT NOT NULL,
  status booking_type NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  CHECK (end_date >= start_date)
);


-- Query 1: JOIN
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

-- Query 2: EXISTS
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

-- Query 3: WHERE
select * from vehicles 
where status = 'available' and type = 'car'


-- Query 4: GROUP BY and HAVING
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