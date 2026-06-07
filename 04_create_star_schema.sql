USE swiggy_sales_dw;

DROP TABLE IF EXISTS fact_orders;
DROP TABLE IF EXISTS dim_dish;
DROP TABLE IF EXISTS dim_category;
DROP TABLE IF EXISTS dim_restaurant;
DROP TABLE IF EXISTS dim_location;
DROP TABLE IF EXISTS dim_date;

CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    day_of_month INT NOT NULL,
    month_number INT NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    quarter_number INT NOT NULL,
    year_number INT NOT NULL
);

CREATE TABLE dim_location (
    location_key INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    UNIQUE KEY uq_location (city, state)
);

CREATE TABLE dim_restaurant (
    restaurant_key INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    restaurant_name VARCHAR(150) NOT NULL,
    UNIQUE KEY uq_restaurant (restaurant_id)
);

CREATE TABLE dim_category (
    category_key INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    UNIQUE KEY uq_category (category_name)
);

CREATE TABLE dim_dish (
    dish_key INT AUTO_INCREMENT PRIMARY KEY,
    dish_name VARCHAR(150) NOT NULL,
    category_key INT NOT NULL,
    UNIQUE KEY uq_dish_category (dish_name, category_key),
    CONSTRAINT fk_dim_dish_category
        FOREIGN KEY (category_key) REFERENCES dim_category(category_key)
);

CREATE TABLE fact_orders (
    order_key BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    date_key INT NOT NULL,
    location_key INT NOT NULL,
    restaurant_key INT NOT NULL,
    category_key INT NOT NULL,
    dish_key INT NOT NULL,
    customer_id INT,
    quantity INT NOT NULL,
    item_price DECIMAL(10, 2) NOT NULL,
    gross_amount DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(10, 2) NOT NULL,
    delivery_fee DECIMAL(10, 2) NOT NULL,
    total_amount DECIMAL(12, 2) NOT NULL,
    payment_method VARCHAR(50),
    order_status VARCHAR(50),
    CONSTRAINT uq_fact_order UNIQUE (order_id),
    CONSTRAINT fk_fact_date FOREIGN KEY (date_key) REFERENCES dim_date(date_key),
    CONSTRAINT fk_fact_location FOREIGN KEY (location_key) REFERENCES dim_location(location_key),
    CONSTRAINT fk_fact_restaurant FOREIGN KEY (restaurant_key) REFERENCES dim_restaurant(restaurant_key),
    CONSTRAINT fk_fact_category FOREIGN KEY (category_key) REFERENCES dim_category(category_key),
    CONSTRAINT fk_fact_dish FOREIGN KEY (dish_key) REFERENCES dim_dish(dish_key)
);

CREATE INDEX idx_fact_orders_date ON fact_orders(date_key);
CREATE INDEX idx_fact_orders_location ON fact_orders(location_key);
CREATE INDEX idx_fact_orders_restaurant ON fact_orders(restaurant_key);
CREATE INDEX idx_fact_orders_category ON fact_orders(category_key);
CREATE INDEX idx_fact_orders_total_amount ON fact_orders(total_amount);

