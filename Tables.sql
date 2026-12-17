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
