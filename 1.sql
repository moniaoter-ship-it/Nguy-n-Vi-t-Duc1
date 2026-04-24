create database hackathon;
use hackathon;

create table costomer (
    cos_id INT PRIMARY KEY NOT NULL,
    cos_FullName varchar (100) NOT NULL,
    cos_Email varchar (100) NOT NULL UNIQUE,
	cos_phone varchar (15) NOT NULL UNIQUE,
    cos_address varchar (255) NOT NULL
);

create table Product (
     Pro_id INT PRIMARY KEY NOT NULL,
     Pro_FullName varchar (50) NOT NULL,
     Pro_price DECIMAL (10,2) NOT NULL,
     category varchar (20) NOT NULL,
     stock_quantity INT NOT NULL
);

create table Orders (
	ord_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL ,
    cos_id  INT PRIMARY KEY NOT NULL FOREIGN KEY ,
	Pro_id INT PRIMARY KEY NOT NULL FOREIGN KEY ,
    ord_date DATE NOT NULL, 
    ord_quantity INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL
);

create table Payment (
    pay_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    ord_id INT NOT NULL FOREIGN KEY,
    pay_method varchar(50) NOT NULL,
    pay_date DATE NOT NULL,
    pay_status varchar(50) NOT NULL
);

INSERT INTO Customer (id, FullName, Email, phone, address ) VALUES
('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', '0987654321', 'HANOI'),
('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0987654322', 'Ho Chi Minh'),
('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0987654323', 'Danang'),
('C004', 'Pham Hoang Nam', 'nam.pham@example.com', '0987654324', 'Hue'),
('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0987654325', 'Hai Phong')

INSERT INTO Product (id, FullName, category, price, quantity ) VALUES
('P001', 'Laptop DELL', 'Electronics', '15000.00', '10'),
('P002', 'iPhone 15', 'Electronics', '20000.00', '5'),
('P003', 'T-Shirt', 'Clothing', '200.00', '50'),
('P004', 'Running Shoes', 'Footwear', '1500.00', '20'),
('P005', 'Table Lamp', 'Furniture', '500.00', '15')

INSERT INTO Orders (cus_id, pro_id, order_date, order_quantity, total_amount ) VALUES
('1', 'C001', 'P001', '2025-06-01', '15000.00'),
('2', 'C002', 'P002', '2025-06-02', '400.00'),
('3', 'C003', 'P003', '2025-06-03', '20000.00'),
('4', 'C004', 'P004', '2025-06-04', '1500.00'),
('5', 'C005', 'P005', '2025-06-05', '30000.00')

INSERT INTO Payment (pay_id, ord_id, payment_date , payment_method, payment_status ) VALUES
('1', '1', 'P001', '2025-06-01', 'Banking', 'Paid'),
('2', '2', 'P002', '2025-06-02', 'Cash', 'Paid'),
('3', '3', 'P003', '2025-06-03', 'Credit Card', 'Paid'),
('4', '4', 'P004', '2025-06-04', 'Banking', 'Pending'),
('5', '5', 'P005', '2025-06-05', 'Credit Card', 'Paid')






