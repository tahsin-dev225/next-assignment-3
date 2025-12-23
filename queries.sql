CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(80) NOT NULL UNIQUE,
  password VARCHAR(50) NOT NULL,
  phone VARCHAR(15) NOT NULL,
  role VARCHAR(20) CHECK (role IN ('Admin', 'Customer'))
)

INSERT INTO users (name, email, password, phone,role)
VALUES ('Tasin04', 'tasin04@gmail.com', 'asdfasdf', '01712345679', 'Customer');


CREATE TABLE vehicles (
  vehicle_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  type VARCHAR(80) NOT NULL CHECK (type IN ('car', 'bike', 'truck')),
  model VARCHAR(30) NOT NULL,
  registration_number VARCHAR(30) NOT NULL UNIQUE,
  rental_price INT NOT NULL,
  status VARCHAR(30) NOT NULL CHECK (status IN ('available', 'rented', 'maintenance'))
)

INSERT INTO vehicles
(name, type, model, registration_number, rental_price,status)
VALUES ('Toyota corolla', 'car', '2023', 'DHA-1233', 350, 'available');



CREATE TABLE bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id INT REFERENCES users (user_id) NOT NULL,
  vehicle_id INT REFERENCES vehicles (vehicle_id) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE CHECK (end_date > start_date) NOT NULL,
  total_cost INT NOT NULL,
  status VARCHAR(30) NOT NULL CHECK (status IN ('pending', 'confirmed', 'completed', 'cancelled')) DEFAULT 'pending'
)


INSERT INTO bookings
(user_id, vehicle_id, start_date, end_date, total_cost)
VALUES
(2, 4, '2025-01-14', '2025-01-15', 650);


--Query 1: JOIN
select bookings.booking_id, users.name as customer_name, vehicles.name as vehicle_name, start_date, end_date, bookings.status from bookings 
inner join users on bookings.user_id = users.user_id 
inner join vehicles on bookings.vehicle_id = vehicles.vehicle_id;


-- Query 2: EXISTS
select * from vehicles where  not exists (
  select 1 from bookings where bookings.vehicle_id = vehicles.vehicle_id
)
                     

-- Query 3: WHERE
select * from vehicles where type = 'car' and status = 'available';



-- Query 4: GROUP BY and HAVING
select  vehicles.name as vehicle_name,count(*) as total_bookings from bookings
join vehicles on vehicles.vehicle_id = bookings.vehicle_id group by vehicles.vehicle_id having count(bookings.vehicle_id) > 2;












