IF DB_ID('GoTransitDB') IS NULL CREATE DATABASE GoTransitDB;
GO
USE GoTransitDB;
GO
CREATE TABLE users (id INT IDENTITY PRIMARY KEY, name NVARCHAR(100) NOT NULL, email NVARCHAR(150) UNIQUE NOT NULL, password NVARCHAR(255) NOT NULL, role VARCHAR(20) DEFAULT 'customer');
CREATE TABLE buses (id INT IDENTITY PRIMARY KEY, name NVARCHAR(100) NOT NULL, capacity INT NOT NULL CHECK(capacity BETWEEN 1 AND 60));
CREATE TABLE routes (id INT IDENTITY PRIMARY KEY, origin NVARCHAR(100) NOT NULL, destination NVARCHAR(100) NOT NULL);
CREATE TABLE schedules (id INT IDENTITY PRIMARY KEY, bus_id INT REFERENCES buses(id), route_id INT REFERENCES routes(id), departure DATETIME2 NOT NULL, price INT NOT NULL CHECK(price>0));
CREATE TABLE banks (id INT IDENTITY PRIMARY KEY, name NVARCHAR(100), account NVARCHAR(100), holder NVARCHAR(100));
CREATE TABLE bookings (id INT IDENTITY PRIMARY KEY, code VARCHAR(32) UNIQUE NOT NULL, user_id INT REFERENCES users(id), schedule_id INT REFERENCES schedules(id), passenger NVARCHAR(100), identity_no NVARCHAR(100), total INT, status VARCHAR(20) DEFAULT 'pending', sender NVARCHAR(100), bank NVARCHAR(100), account NVARCHAR(100), proof NVARCHAR(255), created_at DATETIME2 DEFAULT SYSDATETIME());
CREATE TABLE seats (id INT IDENTITY PRIMARY KEY, booking_id INT REFERENCES bookings(id), schedule_id INT REFERENCES schedules(id), seat_no INT, UNIQUE(schedule_id,seat_no));
INSERT buses(name,capacity) VALUES ('GoTransit Executive',32),('GoTransit Premium',24);
INSERT routes(origin,destination) VALUES ('Surabaya','Jakarta'),('Surabaya','Malang'),('Surabaya','Yogyakarta');
INSERT schedules(bus_id,route_id,departure,price) VALUES (1,1,DATEADD(day,2,SYSDATETIME()),350000),(2,2,DATEADD(day,1,SYSDATETIME()),85000),(1,3,DATEADD(day,3,SYSDATETIME()),180000);
INSERT banks(name,account,holder) VALUES ('Bank Demo','0000000000','GoTransit Demo');
