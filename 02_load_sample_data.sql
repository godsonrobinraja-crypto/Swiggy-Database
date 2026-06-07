USE swiggy_sales_dw;

TRUNCATE TABLE stg_swiggy_orders;

INSERT INTO stg_swiggy_orders
(order_id, order_date, customer_id, customer_name, city, state, restaurant_id, restaurant_name, category, dish_name, quantity, item_price, discount_amount, delivery_fee, payment_method, order_status)
VALUES
(1001, '2025-01-05', 501, 'Aarav Sharma', 'Bengaluru', 'Karnataka', 201, 'Biryani House', 'Biryani', 'Chicken Biryani', 2, 249.00, 30.00, 35.00, 'UPI', 'Delivered'),
(1002, '2025-01-09', 502, 'Diya Patel', 'Mumbai', 'Maharashtra', 202, 'Pizza Palace', 'Pizza', 'Margherita Pizza', 1, 299.00, 20.00, 40.00, 'Credit Card', 'Delivered'),
(1003, '2025-01-15', 503, 'Vihaan Rao', 'Hyderabad', 'Telangana', 203, 'Dosa Corner', 'South Indian', 'Masala Dosa', 3, 99.00, 0.00, 25.00, 'UPI', 'Delivered'),
(1004, '2025-02-02', 504, 'Ananya Singh', 'Delhi', 'Delhi', 204, 'Spice Route', 'North Indian', 'Paneer Butter Masala', 2, 199.00, 25.00, 45.00, 'Debit Card', 'Delivered'),
(1005, '2025-02-11', 505, 'Arjun Nair', 'Chennai', 'Tamil Nadu', 205, 'Coastal Kitchen', 'Seafood', 'Fish Curry', 1, 349.00, 50.00, 30.00, 'UPI', 'Delivered'),
(1006, '2025-02-18', 506, 'Isha Mehta', 'Pune', 'Maharashtra', 206, 'Burger Hub', 'Fast Food', 'Cheese Burger', 2, 149.00, 15.00, 35.00, 'Cash', 'Delivered'),
(1007, '2025-03-04', 507, 'Kabir Khan', 'Kolkata', 'West Bengal', 207, 'Roll Express', 'Fast Food', 'Chicken Roll', 4, 89.00, 10.00, 20.00, 'UPI', 'Delivered'),
(1008, '2025-03-14', 508, 'Meera Joshi', 'Ahmedabad', 'Gujarat', 208, 'Gujarati Thali Co', 'Gujarati', 'Gujarati Thali', 2, 179.00, 0.00, 30.00, 'Credit Card', 'Delivered'),
(1009, '2025-03-22', 509, 'Rohan Gupta', 'Jaipur', 'Rajasthan', 209, 'Royal Rasoi', 'Rajasthani', 'Dal Baati Churma', 1, 259.00, 20.00, 35.00, 'UPI', 'Delivered'),
(1010, '2025-04-03', 510, 'Sara Thomas', 'Kochi', 'Kerala', 210, 'Malabar Treat', 'Kerala', 'Appam Stew', 2, 129.00, 0.00, 25.00, 'Debit Card', 'Delivered'),
(1011, '2025-04-12', 511, 'Neil Desai', 'Surat', 'Gujarat', 211, 'Chinese Wok', 'Chinese', 'Hakka Noodles', 3, 139.00, 35.00, 30.00, 'UPI', 'Delivered'),
(1012, '2025-04-20', 512, 'Priya Reddy', 'Bengaluru', 'Karnataka', 201, 'Biryani House', 'Biryani', 'Mutton Biryani', 1, 329.00, 25.00, 35.00, 'Credit Card', 'Delivered'),
(1013, '2025-05-06', 513, 'Aditi Kapoor', 'Delhi', 'Delhi', 212, 'Cafe Brew', 'Beverages', 'Cold Coffee', 2, 119.00, 0.00, 20.00, 'UPI', 'Delivered'),
(1014, '2025-05-16', 514, 'Dev Malhotra', 'Mumbai', 'Maharashtra', 202, 'Pizza Palace', 'Pizza', 'Farmhouse Pizza', 2, 399.00, 80.00, 40.00, 'Credit Card', 'Delivered'),
(1015, '2025-05-25', 515, 'Nisha Verma', 'Hyderabad', 'Telangana', 213, 'Hyderabadi Zaika', 'Biryani', 'Veg Biryani', 3, 199.00, 40.00, 25.00, 'UPI', 'Delivered'),
(1016, '2025-06-07', 516, 'Riya Shah', 'Pune', 'Maharashtra', 206, 'Burger Hub', 'Fast Food', 'Veg Burger', 1, 129.00, 0.00, 35.00, 'Cash', 'Delivered'),
(1017, '2025-06-17', 517, 'Manav Jain', 'Chennai', 'Tamil Nadu', 214, 'Sweet Spot', 'Dessert', 'Gulab Jamun', 4, 49.00, 0.00, 20.00, 'UPI', 'Delivered'),
(1018, '2025-06-28', 518, 'Tara Sen', 'Kolkata', 'West Bengal', 207, 'Roll Express', 'Fast Food', 'Paneer Roll', 2, 79.00, 5.00, 20.00, 'Debit Card', 'Delivered'),
(1019, '2025-07-09', 519, 'Harsh Agarwal', 'Jaipur', 'Rajasthan', 209, 'Royal Rasoi', 'Rajasthani', 'Gatte Ki Sabzi', 2, 189.00, 10.00, 35.00, 'UPI', 'Delivered'),
(1020, '2025-07-21', 520, 'Zoya Ali', 'Ahmedabad', 'Gujarat', 208, 'Gujarati Thali Co', 'Gujarati', 'Dhokla Platter', 3, 89.00, 0.00, 30.00, 'Credit Card', 'Delivered');
