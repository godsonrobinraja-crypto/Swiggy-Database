USE swiggy_sales_dw;

INSERT INTO dim_date (
    date_key,
    full_date,
    day_of_month,
    month_number,
    month_name,
    quarter_number,
    year_number
)
SELECT DISTINCT
    CAST(DATE_FORMAT(order_date, '%Y%m%d') AS UNSIGNED) AS date_key,
    order_date AS full_date,
    DAY(order_date) AS day_of_month,
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    QUARTER(order_date) AS quarter_number,
    YEAR(order_date) AS year_number
FROM stg_swiggy_orders
WHERE order_date IS NOT NULL
ON DUPLICATE KEY UPDATE
    full_date = VALUES(full_date);

INSERT INTO dim_location (city, state)
SELECT DISTINCT
    TRIM(city) AS city,
    TRIM(state) AS state
FROM stg_swiggy_orders
WHERE city IS NOT NULL
  AND state IS NOT NULL
ON DUPLICATE KEY UPDATE
    city = VALUES(city),
    state = VALUES(state);

INSERT INTO dim_restaurant (restaurant_id, restaurant_name)
SELECT DISTINCT
    restaurant_id,
    TRIM(restaurant_name) AS restaurant_name
FROM stg_swiggy_orders
WHERE restaurant_id IS NOT NULL
  AND restaurant_name IS NOT NULL
ON DUPLICATE KEY UPDATE
    restaurant_name = VALUES(restaurant_name);

INSERT INTO dim_category (category_name)
SELECT DISTINCT
    TRIM(category) AS category_name
FROM stg_swiggy_orders
WHERE category IS NOT NULL
ON DUPLICATE KEY UPDATE
    category_name = VALUES(category_name);

INSERT INTO dim_dish (dish_name, category_key)
SELECT DISTINCT
    TRIM(s.dish_name) AS dish_name,
    c.category_key
FROM stg_swiggy_orders s
JOIN dim_category c
    ON c.category_name = TRIM(s.category)
WHERE s.dish_name IS NOT NULL
ON DUPLICATE KEY UPDATE
    dish_name = VALUES(dish_name);

