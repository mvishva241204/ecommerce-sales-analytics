create table Customers (
	customer_id INT PRIMARY KEY,
	customer_Name VARCHAR(100),
	city VARCHAR(50),
	state VARCHAR(50),
	signup_date DATE
);

create table Orders (
	order_id INT PRIMARY KEY,
	customer_id INT,
	order_date DATE,
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

create table Products (
	product_id INT PRIMARY KEY,
	product_name VARCHAR(100),
	category VARCHAR(50),
	price DECIMAL(10,2)
);

create table Orders_details (
	order_detail_id INT PRIMARY KEY,
	order_id INT,
	product_id INT,
	quantity INT,
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

create table Payments (
	payment_id INT PRIMARY KEY,
	order_id INT,
	payment_method VARCHAR(30),
	amount DECIMAL(10,2),
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);