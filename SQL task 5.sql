CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    "name" VARCHAR(50) NOT NULL,
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    amount NUMERIC(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Customers ("name", city) VALUES
('Anjali', 'Kochi'),
('Rahul', 'Trivandrum'),
('Meera', 'Kollam'),
('Anu', 'Kottayam');

INSERT INTO Orders (customer_id, product, amount) VALUES
(1, 'Laptop', 55000.00),
(2, 'Mobile', 20000.00),
(1, 'Tablet', 15000.00),
(3, 'Headphones', 3000.00);

--INNER JOIN
SELECT c."name", o.product, o.amount
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id;

--LEFT JOIN
SELECT c."name", o.product, o.amount
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id;

-- RIGHT JOIN
SELECT c."name", o.product, o.amount
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id;

--FULL JOIN
SELECT c."name", o.product, o.amount
FROM Customers c
FULL JOIN Orders o ON c.customer_id = o.customer_id;
