USE swiggy_sales_dw;

-- 1. Total records
SELECT COUNT(*) AS total_staging_records
FROM stg_swiggy_orders;

-- 2. Null checks in key fields
SELECT *
FROM stg_swiggy_orders
WHERE order_id IS NULL
   OR order_date IS NULL
   OR city IS NULL
   OR state IS NULL
   OR restaurant_id IS NULL
   OR restaurant_name IS NULL
   OR category IS NULL
   OR dish_name IS NULL
   OR quantity IS NULL
   OR item_price IS NULL;

-- 3. Duplicate order IDs
SELECT order_id, COUNT(*) AS duplicate_count
FROM stg_swiggy_orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 4. Invalid quantity
SELECT *
FROM stg_swiggy_orders
WHERE quantity <= 0;

-- 5. Negative amount checks
SELECT *
FROM stg_swiggy_orders
WHERE item_price < 0
   OR discount_amount < 0
   OR delivery_fee < 0;

-- 6. Invalid dates
SELECT *
FROM stg_swiggy_orders
WHERE order_date > CURRENT_DATE
   OR order_date < '2020-01-01';

-- 7. Inconsistent delivered order records
SELECT *
FROM stg_swiggy_orders
WHERE order_status = 'Delivered'
  AND (quantity * item_price - discount_amount + delivery_fee) <= 0;

-- 8. Clean records preview with calculated total amount
SELECT
    order_id,
    order_date,
    city,
    state,
    restaurant_name,
    category,
    dish_name,
    quantity,
    item_price,
    discount_amount,
    delivery_fee,
    ROUND((quantity * item_price) - discount_amount + delivery_fee, 2) AS total_amount
FROM stg_swiggy_orders
WHERE order_status = 'Delivered';

