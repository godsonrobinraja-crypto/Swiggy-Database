USE swiggy_sales_dw;

DROP TABLE IF EXISTS stg_swiggy_orders;

CREATE TABLE stg_swiggy_orders (
    order_id INT,
    order_date DATE,
    customer_id INT,
    customer_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    restaurant_id INT,
    restaurant_name VARCHAR(150),
    category VARCHAR(100),
    dish_name VARCHAR(150),
    quantity INT,
    item_price DECIMAL(10, 2),
    discount_amount DECIMAL(10, 2),
    delivery_fee DECIMAL(10, 2),
    payment_method VARCHAR(50),
    order_status VARCHAR(50)
);

