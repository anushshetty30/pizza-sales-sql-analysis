/*---------------------------Creating DB----------------------------------------------------*/

CREATE DATABASE IF NOT EXISTS Pizza_Sales_Analysis;

----------------------------------------------------------------------------------------------

/*------------------------------------Table- Pizza-Sales------------------------------------*/

CREATE TABLE pizza_sales (
    pizza_id INT PRIMARY KEY,
    order_id INT,
    pizza_name_id VARCHAR(35),
    quantity INT,
    order_date DATE,
    order_time TIME,
    unit_price DECIMAL(10,2),
    total_price DECIMAL(10,2),
    pizza_size VARCHAR(10),
    pizza_category VARCHAR(35),
    pizza_ingredients VARCHAR(500),
    pizza_name VARCHAR(150)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/pizza_sales.csv'
INTO TABLE pizza_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

------------------------------------------------------------------------------------------------------------
