Table: Clinics 

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

#Insert Data(Clinics)

INSERT INTO clinics VALUES
('c1','City Clinic','Hyderabad','Telangana','India'),
('c2','Care Clinic','Mumbai','Maharashtra','India'),
('c3','Health Plus','Hyderabad','Telangana','India');


Table: Customers

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

#Insert Data(Customer)

INSERT INTO customer VALUES
('u1','John Doe','9876543210'),
('u2','Alice Smith','9123456780'),
('u3','Bob Lee','9988776655');



Table: Clinic_sales

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

#Insert Data(Clinic_sales)

INSERT INTO clinic_sales VALUES
('o1','u1','c1',2000,'2021-01-10 10:00:00','online'),
('o2','u2','c1',3000,'2021-01-15 11:00:00','offline'),
('o3','u3','c2',5000,'2021-02-10 12:00:00','online'),
('o4','u1','c3',4000,'2021-02-20 13:00:00','offline'),
('o5','u2','c2',2500,'2021-03-05 09:00:00','online');


Table: Expenses

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description TEXT,
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

#Insert Data(Expenses)

INSERT INTO expenses VALUES
('e1','c1','Rent',1000,'2021-01-10 08:00:00'),
('e2','c1','Supplies',500,'2021-01-15 09:00:00'),
('e3','c2','Rent',2000,'2021-02-10 10:00:00'),
('e4','c3','Maintenance',1500,'2021-02-20 11:00:00'),
('e5','c2','Staff Salary',1200,'2021-03-05 08:30:00');

