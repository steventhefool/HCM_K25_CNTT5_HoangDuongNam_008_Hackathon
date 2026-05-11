CREATE DATABASE book_room_db;
USE book_room_db;
-- Tạo bảng
CREATE TABLE Guests (
	guest_id VARCHAR (5) PRIMARY KEY,
    full_name VARCHAR (100) NOT NULL,
    email VARCHAR (100) NOT NULL UNIQUE,
    phONe VARCHAR (15) NOT NULL UNIQUE
);

CREATE TABLE RoomTypes (
	type_id VARCHAR (5) PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Rooms (
	room_id VARCHAR (5) PRIMARY KEY,
    room_name VARCHAR (100) NOT NULL UNIQUE,
    type_id VARCHAR (5) NOT NULL,
    price_per_night DECIMAL (10,2) NOT NULL,
    capacity INT NOT NULL,
    CONSTRAINT fk_type_id
		FOREIGN KEY (type_id)
        REFERENCES RoomTypes (type_id)
);

CREATE TABLE ReservatiONs (
	ReservatiON_id INT PRIMARY KEY auto_increment,
    guest_id VARCHAR (5) NOT NULL,
    room_id VARCHAR (5) NOT NULL,
    status VARCHAR (20) NOT NULL,
    check_in_date date NOT NULL,
    CONSTRAINT fk_guest_id 
		FOREIGN KEY (guest_id)
        REFERENCES guests(guest_id),
	CONSTRAINT fk_room_id
		FOREIGN KEY (room_id)
        REFERENCES Rooms(room_id)
);
-- Nhập dữ liệu
INSERT INTO Guests (guest_id, full_name, email, phone) 
VALUES ('G01', 'Lê Văn Tám', 'tam.lv@gmail.com', '0901111111'),
('G02', 'Bùi Thị Lan', 'lan.bt@gmail.com', '0902222222'),
('G03', 'Đỗ Hữu Trọng', 'trONg.dh@gmail.com', '0903333333'),
('G04', 'Lý Thanh Hà', 'ha.lt@gmail.com', '0904444444'),
('G05', 'Trương Vĩnh Kỳ', 'ky.tv@gmail.com', '0905555555');

INSERT INTO RoomTypes (type_id, type_name) 
VALUES ('T01', 'StANDard'),
('T02', 'Superior'),
('T03', 'Deluxe'),
('T04', 'Suite')
;

INSERT INTO Rooms (room_id, room_name, type_id, price_per_night, capacity) 
VALUES ('R01', 'Phòng 101', 'T01', 500000.00, 2),
('R02', 'Phòng 102', 'T01', 500000.00, 2),
('R03', 'Phòng 201', 'T02', 800000.00, 2),
('R04', 'Phòng 301', 'T03', 1200000.00, 3),
('R05', 'Phòng 401', 'T04', 2500000.00, 4)
;

INSERT INTO reservations (guest_id, room_id, status, check_in_date) 
VALUES ('G01', 'R01', 'Booked', '2025-10-01'),
('G02', 'R03', 'Checked_in', '2025-10-02'),
('G01', 'R02', 'Checked_in', '2025-10-03'),
('G04', 'R05', 'Cancelled', '2025-10-04'),
('G05', 'R01', 'Booked', '2025-10-05')
;
-- Cập nhật dữ liệu
UPDATE rooms SET capacity = capacity +2, price_per_night = price_per_night *1.05 WHERE room_name = 'Phòng 401';

UPDATE guests SET phone = '0999999999' WHERE guest_id = 'G03';

delete FROM reservations WHERE status = 'Cancelled' AND check_in_date < '2025-10-03';
-- Truy vấn cơ bản
-- Câu 6
SELECT room_id, room_name, price_per_night FROM rooms WHERE (price_per_night between 800000 AND 2000000) AND capacity >2; 
-- Câu 7 
SELECT full_name, email FROM guests WHERE full_name LIKE 'Lê%';
-- Câu 8
SELECT reservation_id, guest_id, check_in_date FROM reservations ORDER BY check_in_date DESC;
-- Câu 9
SELECT * FROM rooms ORDER BY price_per_night DESC LIMIT 3;
-- Câu 10
SELECT room_name, capacity FROM rooms LIMIT 2 OFFSET 2;

-- Truy vấn nâng cao
-- Câu 11
SELECT re.reservation_id, g.full_name, ro.room_name, re.check_in_date
FROM reservations re
join rooms ro ON re.room_id = ro.room_id
JOIN guests g ON g.guest_id = re.guest_id
WHERE re.status = 'Booked';
-- Câu 12 
SELECT rt.type_name, ro.room_name
FROM roomtypes rt
JOIN rooms ro ON ro.type_id = rt.type_id
;
-- Câu 13
SELECT status, COUNT(reservation_id) AS total_reservations 
FROM reservations
GROUP BY status;
-- Câu 14
SELECT FULL_NAME, COUNT(RE.RESERVATION_ID) TOTAL_RESERVATIONS
FROM guests g
JOIN reservations re ON re.guest_id = g.guest_id
GROUP BY full_name
HAVING TOTAL_RESERVATIONS >=2; 
-- Câu 15
SELECT r.room_id, r.room_name, r.price_per_night 
FROM rooms r 
WHERE price_per_night < (SELECT AVG(r1.price_per_night) 
FROM rooms r1);
-- Câu 16
SELECT g.full_name, g.phone FROM guests g
JOIN Reservations re ON re.guest_id = g.guest_id
JOIN rooms ro ON ro.room_id = re.room_id 
WHERE ro.room_name = 'Phòng 101';






