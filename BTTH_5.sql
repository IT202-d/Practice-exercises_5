CREATE DATABASE Cine_Magic;
USE Cine_Magic;

CREATE TABLE movies (
	id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    duration_minutes INT,
	age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18 ))
);

CREATE TABLE rooms (
	id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    max_seats INT, 
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes (
	id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    room_id INT, 
    show_time DATETIME,
    ticket_price DECIMAL(10, 2) CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
	id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT,
    customer_name VARCHAR(200) NOT NULL,
    phone VARCHAR(20),
    booking_date DATE,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction)
VALUES ('Heo 5 Móng', 110, 18),
('Kumanthong: Quỷ Song Thai', 100, 18),
('Thẩm Mỹ Viện Âm Phủ', 105, 18),
('Phí Phông: Quỷ Máu Rừng Thiêng', 95, 18);

INSERT INTO rooms (name, max_seats, status)
VALUES ('Phòng 1', 100, 'active'),
('Phòng 2', 120, 'active'),
('Phòng 3', 90, 'maintenance');

 
INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price)
VALUES (1, 1, '2026-05-01 09:00:00', 90000),
(2, 2, '2026-05-01 11:00:00', 100000),
(3, 1, '2026-05-01 13:00:00', 80000),
(4, 2, '2026-05-01 15:00:00', 85000),
(1, 1, '2026-05-01 18:00:00', 95000);



INSERT INTO bookings (showtime_id, customer_name, phone, booking_date)
VALUES (1, 'Nguyễn Văn A', '0911122233', '2026-05-01'),
(1, 'Nguyễn Văn B', '0911122233', '2026-05-01'),
(2, 'Nguyễn Văn C', '0910922336', '2026-05-01'),
(2, 'Nguyễn Văn D', '0919876038', '2026-05-01'),
(3, 'Nguyễn Văn E', '0900022233', '2026-05-01'),
(4, 'Nguyễn Văn F', '0911122233', '2026-05-01'),
(4, 'Nguyễn Văn G', '0911122993', '2026-05-01'),
(4, 'Nguyễn Văn H', '0211022233', '2026-05-01'),
(5, 'Nguyễn Văn I', '0801115743', '2026-05-01'),
(5, 'Nguyễn Văn K', '0307922233', '2026-05-01');