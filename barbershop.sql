DROP DATABASE IF EXISTS barbershop;

CREATE DATABASE barbershop;
USE barbershop;


CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    birth_date DATE
);

CREATE TABLE barbers (
    barber_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    duration_minutes INT
);

CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT,
    barber_id INT,
    service_id INT,
    appointment_date DATE,
    appointment_time TIME,
    status VARCHAR(50),

    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (barber_id) REFERENCES barbers(barber_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

INSERT INTO clients (full_name, phone, email, birth_date)
VALUES 
('Ivan Petrenko', '+380123456789', 'ivan@gmail.com', '1990-05-12'),
('Stanislav Bilostotsky', '+380123343423', 'stas@gmail.com', '2008-03-17'),
('Olena Kovalenko', '+380987654321', 'olena@gmail.com', '1995-07-20'),
('Andrii Melnyk', '+380555666777', 'andrii@gmail.com', '1988-11-03');

INSERT INTO barbers (full_name, specialization, phone)
VALUES
('Oleh Bondar', 'Haircut', '+380111222333'),
('Sergiy Shevchenko', 'Beard styling', '+380444555666');

INSERT INTO services (service_name, price, duration_minutes)
VALUES
('Classic haircut', 300.00, 60),
('Beard styling', 200.00, 30),
('Haircut + Beard', 450.00, 90);

INSERT INTO appointments (client_id, barber_id, service_id, appointment_date, appointment_time, status)
VALUES
(1, 1, 1, '2026-03-01', '14:00:00', 'Completed'),
(2, 2, 2, '2026-03-01', '15:00:00', 'Completed'),
(3, 1, 3, '2026-03-02', '12:00:00', 'Scheduled'),
(4, 1, 3, '2026-03-02', '12:00:00', 'Scheduled');

SELECT 
    a.appointment_id,
    c.full_name AS Client,
    b.full_name AS Barber,
    s.service_name,
    s.price,
    a.appointment_date,
    a.appointment_time,
    a.status
FROM appointments a
JOIN clients c ON a.client_id = c.client_id
JOIN barbers b ON a.barber_id = b.barber_id
JOIN services s ON a.service_id = s.service_id;

SELECT 
    appointment_date,
    SUM(s.price) AS total_income
FROM appointments a
JOIN services s ON a.service_id = s.service_id
WHERE a.status = 'Completed'
GROUP BY appointment_date;

SELECT COUNT(*) AS total_clients FROM clients;

SELECT AVG(price) AS average_service_price FROM services;