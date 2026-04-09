Table: users

CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);

#Insert Data(Users)

INSERT INTO users VALUES
('u1','John Doe','9876543210','john@example.com','ABC Street'),
('u2','Alice Smith','9123456780','alice@example.com','XYZ Street'),
('u3','Bob Lee','9988776655','bob@example.com','LMN Street');

Table: Booking

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

#Insert Data(Booking)

INSERT INTO bookings VALUES
('b1','2021-11-10 10:00:00','R101','u1'),
('b2','2021-11-15 12:00:00','R102','u2'),
('b3','2021-10-05 09:30:00','R103','u1'),
('b4','2021-10-20 14:00:00','R104','u3'),
('b5','2021-12-01 16:00:00','R105','u2');


Table: Items

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

#Insert Data(Items)

INSERT INTO items VALUES
('i1','Tawa Paratha',20),
('i2','Mix Veg',80),
('i3','Paneer Butter Masala',150),
('i4','Rice',50);


Table: booking_commercials

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

#Insert Data(booking_commercials)

INSERT INTO booking_commercials VALUES
('bc1','b1','bill1','2021-11-10 11:00:00','i1',5),
('bc2','b1','bill1','2021-11-10 11:00:00','i2',2),

('bc3','b2','bill2','2021-11-15 13:00:00','i3',3),
('bc4','b2','bill2','2021-11-15 13:00:00','i4',4),

('bc5','b3','bill3','2021-10-05 10:00:00','i2',10),
('bc6','b3','bill3','2021-10-05 10:00:00','i3',5),

('bc7','b4','bill4','2021-10-20 15:00:00','i1',2),
('bc8','b4','bill4','2021-10-20 15:00:00','i4',3);  