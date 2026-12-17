PRAGMA foreign_keys = ON;

CREATE TABLE Users (
user_id INTEGER PRIMARY KEY AUTOINCREMENT,
username VARCHAR(50) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Manufacturers (
manufacturer_id INTEGER PRIMARY KEY AUTOINCREMENT,
manufacturer_name VARCHAR(60) NOT NULL
);

CREATE TABLE Categories (
category_id INTEGER PRIMARY KEY AUTOINCREMENT,
category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Components (
component_id INTEGER PRIMARY KEY AUTOINCREMENT,
component_name VARCHAR(100) NOT NULL,
manufacturer_id INTEGER NOT NULL,
category_id INTEGER NOT NULL,
price NUMERIC(10,2) NOT NULL,
stock_quantity INTEGER NOT NULL,
FOREIGN KEY (manufacturer_id)
REFERENCES Manufacturers(manufacturer_id),
FOREIGN KEY (category_id)
REFERENCES Categories(category_id)
);

CREATE TABLE Builds (
build_id INTEGER PRIMARY KEY AUTOINCREMENT,
user_id INTEGER NOT NULL,
build_name VARCHAR(100) NOT NULL,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (user_id)
REFERENCES Users(user_id)
);

CREATE TABLE Build_Components (
build_id INTEGER NOT NULL,
component_id INTEGER NOT NULL,
quantity INTEGER NOT NULL,
PRIMARY KEY (build_id, component_id),
FOREIGN KEY (build_id)
REFERENCES Builds(build_id),
FOREIGN KEY (component_id)
REFERENCES Components(component_id)
);

CREATE TABLE Build_Reviews (
review_id INTEGER PRIMARY KEY AUTOINCREMENT,
user_id INTEGER NOT NULL,
build_id INTEGER NOT NULL,
rating INTEGER NOT NULL,
comment VARCHAR(255),
FOREIGN KEY (user_id)
REFERENCES Users(user_id),
FOREIGN KEY (build_id)
REFERENCES Builds(build_id),
CHECK (rating BETWEEN 1 AND 5)
);
INSERT INTO Users (username, email)
VALUES
('Maximo', 'maximo45@email.com'),
('Matias', 'mati3@email.com'),
('Estefany', 'estefy1@email.com'),
('Luis', 'lus35@email.com'),
('Alex', 'alexandro09@email.com');

INSERT INTO Manufacturers (manufacturer_name)
VALUES
('Intel'),('AMD'),('NVIDIA'),('MSI'),('Samsung');

INSERT INTO Categories (category_name)
VALUES
('CPU'),('GPU'),('RAM'),('Motherboard'),('Storage');

INSERT INTO Components
(component_name, manufacturer_id, category_id, price, stock_quantity)
VALUES
('Intel Core i7 14700K', 1, 1, 350.00, 15),
('AMD Ryzen 7 7800X3D', 2, 1, 400.00, 10),
('NVIDIA RTX 5070 Ti', 3, 2, 750.00, 8),
('MSI 32GB DDR5 RAM', 4, 3, 120.00, 20),
('Samsung 2TB SSD', 5, 5, 150.00, 12);

INSERT INTO Builds (user_id, build_name)
VALUES
(1, 'Gaming PC'),
(2, 'Cheap PC'),
(3, 'Streaming PC'),
(4, 'Office PC'),
(5, 'Editing PC');

INSERT INTO Build_Components
(build_id, component_id, quantity)
VALUES
(1, 1, 1),
(1, 3, 1),
(2, 2, 1),
(2, 4, 2),
(3, 1, 1),
(3, 3, 1),
(4, 4, 1),
(4, 5, 1),
(5, 2, 1),
(5, 5, 2);

INSERT INTO Build_Reviews
(user_id, build_id, rating, comment)
VALUES
(2, 1, 5, 'Very good gaming computer'),
(3, 2, 3, 'Can be better'),
(4, 3, 5, 'Great performance'),
(5, 4, 4, 'Good for everyday use'),
(1, 5, 2, 'Works for editing but needs better components');
SELECT
u.username,
b.build_name,
SUM(c.price * bc.quantity) AS total_price
FROM Users u
JOIN Builds b ON u.user_id = b.user_id
JOIN Build_Components bc ON b.build_id = bc.build_id
JOIN Components c ON bc.component_id = c.component_id
GROUP BY u.username, b.build_id, b.build_name
ORDER BY total_price DESC;
SELECT
c.component_name,
cat.category_name,
SUM(bc.quantity) AS total_used
FROM Components c
JOIN Categories cat ON c.category_id = cat.category_id
JOIN Build_Components bc ON c.component_id = bc.component_id
GROUP BY c.component_id, c.component_name, cat.category_name
ORDER BY total_used DESC;
SELECT
b.build_name,
AVG(r.rating) AS average_rating,
COUNT(r.review_id) AS total_reviews
FROM Builds b
JOIN Build_Reviews r ON b.build_id = r.build_id
GROUP BY b.build_id, b.build_name
ORDER BY average_rating DESC;