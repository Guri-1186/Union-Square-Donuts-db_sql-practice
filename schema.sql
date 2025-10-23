CREATE TABLE Donuts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    gluten_free INTEGER NOT NULL CHECK(gluten_free IN (0,1)),
    price NUMERIC NOT NUll CHECK (price > 0)
);

CREATE TABLE Customers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL
);

CREATE TABLE Orders (
     id INTEGER PRIMARY KEY AUTOINCREMENT,
     customer_id INTEGER NOT NULL,
     FOREIGN KEY (customer_id) REFERENCES Customers (id)
);

CREATE TABLE Ingredients (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    unit TEXT NOT NULL,
    price NUMERIC NOT NULL CHECK (price > 0)
);


CREATE TABLE Donut_Ingredients (
    donut_id INTEGER NOT NULL,
    ingredient_id INTEGER NOT NULL,
    PRIMARY KEY(donut_id, ingredient_id),
    FOREIGN KEY (donut_id) REFERENCES Donuts (id),
    FOREIGN KEY (ingredient_id) REFERENCES Ingredients (id)
);

CREATE TABLE Order_donuts(
    order_id INTEGER NOT NULL,
    donut_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    PRIMARY KEY (order_id, ingredient_id),
    FOREIGN KEY (order_id) REFERENCES Orders (id),
    FOREIGN KEY (donut_id) REFERENCES Donuts(id)

);
