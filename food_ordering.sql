CREATE DATABASE food_ordering;
GO

USE food_ordering;
GO

-- 1. user (SQL Server tránh dùng tên keyword => đổi thành users)
CREATE TABLE users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100)
);
GO

-- 2. restaurant
CREATE TABLE restaurant (
    res_id INT IDENTITY(1,1) PRIMARY KEY,
    res_name VARCHAR(100),
    image VARCHAR(255),
    description VARCHAR(255)
);
GO

-- 3. like_res
CREATE TABLE like_res (
    user_id INT,
    res_id INT,
    date_like DATETIME,
    PRIMARY KEY (user_id, res_id), 
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);
GO

-- 4. rate_res
CREATE TABLE rate_res (
    user_id INT,
    res_id INT,
    amount INT,
    date_rate DATETIME,
    PRIMARY KEY (user_id, res_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);
GO

-- 5. food_type
CREATE TABLE food_type (
    type_id INT IDENTITY(1,1) PRIMARY KEY,
    type_name VARCHAR(100)
);
GO

-- 6. food
CREATE TABLE food (
    food_id INT IDENTITY(1,1) PRIMARY KEY,
    food_name VARCHAR(100),
    image VARCHAR(255),
    price FLOAT,
    description VARCHAR(255),
    type_id INT,
    FOREIGN KEY (type_id) REFERENCES food_type(type_id)
);
GO

-- 7. sub_food
CREATE TABLE sub_food (
    sub_id INT IDENTITY(1,1) PRIMARY KEY,
    sub_name VARCHAR(100),
    sub_price FLOAT,
    food_id INT,
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);
GO

-- 8. orders (tránh dùng từ khóa ORDER)
CREATE TABLE orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT,
    food_id INT,
    amount INT,
    code VARCHAR(100),
    arr_sub_id VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);
GO
-- Bảng users
INSERT INTO users (full_name, email, password) VALUES
('Dang Nguyen Vu Hoang', 'dangnguyenvuhoang8384@gmail.com', '123'),
('Nguyen Thi Thu Thuy', 'nguyenthithuthuyy1905@gmail.com', '123'),
('Ngo Bich Hang', 'hanie2808@gmail.com', '123'),
('Lam Ly Hao', 'lamlyhao123@gmail.com', '123'),
('Nguyen Thi Thuy Nhung', 'nhungnguyen0211@gmail.com', '123'),
('Pham Cao Chi Thanh', 'phamcaochithanh@gmail.com', '123');


-- Bảng restaurant
INSERT INTO restaurant (res_name, image, description) VALUES
('KFC', 'kfc.jpg', 'Gà rán'),
('Lotteria', 'lotteria.jpg', 'Fast food'),
('Highlands', 'highlands.jpg', 'Coffee');


-- Bảng like_res (loại bỏ dòng bị trùng khóa chính)
INSERT INTO like_res VALUES
(1, 1, GETDATE()),
(1, 2, GETDATE()),
(2, 1, GETDATE()),
(2, 3, GETDATE()),
(3, 1, GETDATE());


-- Bảng rate_res
INSERT INTO rate_res VALUES
(1, 1, 5, GETDATE()),
(2, 1, 4, GETDATE());


-- Bảng food_type
INSERT INTO food_type (type_name) VALUES
('Combo'),
('Drink');


-- Bảng food
INSERT INTO food (food_name, image, price, description, type_id) VALUES
('Gà rán', 'ga.jpg', 50, 'Ngon', 1),
('Coca', 'coca.jpg', 15, 'Nước ngọt', 2);


-- Bảng sub_food
INSERT INTO sub_food (sub_name, sub_price, food_id) VALUES
('Tương ớt', 2, 1),
('Khoai chiên', 10, 1);


-- Bảng orders (không ghi order_id vì là IDENTITY)
INSERT INTO orders (user_id, food_id, amount, code, arr_sub_id) VALUES
(1, 1, 2, 'ABC001', '1,2'),
(1, 2, 1, 'ABC002', ''),
(2, 1, 3, 'ABC003', '1'),
(4, 2, 1, 'ABC004', ''),
(2, 1, 1, 'ABC005', '2');
-------------------------
SELECT TOP 5 
    u.user_id, 
    u.full_name, 
    COUNT(l.res_id) AS total_likes
FROM like_res l
JOIN users u ON u.user_id = l.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_likes DESC;
--------------------------
SELECT TOP 2
    r.res_id,
    r.res_name,
    COUNT(l.user_id) AS total_likes
FROM like_res l
JOIN restaurant r ON r.res_id = l.res_id
GROUP BY r.res_id, r.res_name
ORDER BY total_likes DESC;
---------------------------
SELECT TOP 1
    u.user_id,
    u.full_name,
    COUNT(o.food_id) AS total_orders
FROM orders o
JOIN users u ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_orders DESC;
--------------------------
SELECT 
    u.user_id, 
    u.full_name
FROM users u
LEFT JOIN like_res l ON u.user_id = l.user_id
LEFT JOIN orders o ON u.user_id = o.user_id
LEFT JOIN rate_res r ON u.user_id = r.user_id
WHERE l.user_id IS NULL
  AND o.user_id IS NULL
  AND r.user_id IS NULL;




