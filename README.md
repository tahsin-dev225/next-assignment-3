# Vehicle Rental System

## queries.sql overview!

### Firstly i have made 3 table for this project
- users
- vehicles
- bookings

## Business Logic 

Users Table:
User role (Admin or Customer)
Name, email(uniqe), password, phone number

* Create users -
INSERT INTO users (name, email, password, phone,role)
VALUES ('Tasin04', 'tasin04@gmail.com', 'asdfasdf', '01712345679', 'Customer');

Vehicles Table:
Vehicle name
type (car/bike/truck), model
Registration number(unique)
Rental price
Availability status(available/rented/maintenance)

* create vehicle -
INSERT INTO vehicles
(name, type, model, registration_number, rental_price,status)
VALUES ('Toyota corolla', 'car', '2023', 'DHA-1233', 350, 'available');

Bookings Table:
user_id of customer
rented vehicle_id
Start date and end date
Booking status(pending/confirmed/completed/cancelled)
Total cost

* Create booking -
INSERT INTO bookings
(user_id, vehicle_id, start_date, end_date, total_cost)
VALUES(1, 1, '2025-01-14', '2025-01-15', 650);


### 1: With JOIN query
Retrieve booking information along with customer name and vehicle name.

### 2: With EXISTS
Find all vehicles that have never been booked.

### 3: With WHERE query
Retrieve all available vehicles of a specific type like type = 'car' or 'bike'.

### 4: With GROUP BY query and HAVING condition
Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.











