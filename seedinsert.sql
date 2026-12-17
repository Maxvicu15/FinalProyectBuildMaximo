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
