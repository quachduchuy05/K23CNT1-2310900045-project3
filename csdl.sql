-- =========================================
-- TẠO DATABASE
-- =========================================
DROP DATABASE IF EXISTS showroom_db;
CREATE DATABASE showroom_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE showroom_db;

-- =========================================
-- BẢNG car_brand (Hãng xe)
-- =========================================
CREATE TABLE car_brand (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  country VARCHAR(100)
);

-- =========================================
-- BẢNG car (Xe)
-- =========================================
CREATE TABLE car (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  price DECIMAL(18,2) NOT NULL,
  year INT,
  image VARCHAR(255),
  description TEXT,
  brand_id INT,
  CONSTRAINT fk_car_brand 
    FOREIGN KEY (brand_id) REFERENCES car_brand(id) 
    ON DELETE SET NULL
);

-- =========================================
-- THÊM 5 HÃNG XE
-- =========================================
INSERT INTO car_brand (name, country) VALUES
('Porsche', 'Germany'),
('Mercedes-Benz', 'Germany'),
('BMW', 'Germany'),
('Rolls-Royce', 'UK'),
('Pagani', 'Italy');

-- =========================================
-- THÊM XE CHO TỪNG HÃNG (mỗi hãng 5 mẫu)
-- =========================================

-- ===== PORSCHE =====
INSERT INTO car(name, price, year, image, description, brand_id) VALUES
('Porsche 911 Turbo S', 320000, 2024, '911_turbos.jpg', 'Siêu xe hiệu suất cao, tăng tốc mạnh mẽ.', (SELECT id FROM car_brand WHERE name='Porsche')),
('Porsche Taycan Turbo', 250000, 2024, 'taycan_turbo.jpg', 'Sedan điện hiệu suất cực cao.', (SELECT id FROM car_brand WHERE name='Porsche')),
('Porsche Cayenne Turbo GT', 210000, 2024, 'cayenne_gt.jpg', 'SUV hiệu suất cao hàng đầu.', (SELECT id FROM car_brand WHERE name='Porsche')),
('Porsche Panamera 4S', 180000, 2024, 'panamera_4s.jpg', 'Sedan sang trọng, động cơ mạnh.', (SELECT id FROM car_brand WHERE name='Porsche')),
('Porsche Macan S', 95000, 2023, 'macan_s.jpg', 'SUV nhỏ gọn, thể thao.', (SELECT id FROM car_brand WHERE name='Porsche'));

-- ===== MERCEDES-BENZ =====
INSERT INTO car(name, price, year, image, description, brand_id) VALUES
('Mercedes C300 AMG', 120000, 2024, 'c300.jpg', 'Sedan sang trọng, phong cách thể thao.', (SELECT id FROM car_brand WHERE name='Mercedes-Benz')),
('Mercedes E300 AMG', 150000, 2024, 'e300.jpg', 'Nội thất cao cấp, công nghệ mới.', (SELECT id FROM car_brand WHERE name='Mercedes-Benz')),
('Mercedes GLC300', 130000, 2024, 'glc300.jpg', 'SUV đa dụng, êm ái.', (SELECT id FROM car_brand WHERE name='Mercedes-Benz')),
('Mercedes S450 Luxury', 250000, 2024, 's450.jpg', 'Sedan hạng sang đầu bảng.', (SELECT id FROM car_brand WHERE name='Mercedes-Benz')),
('Mercedes G63 AMG', 350000, 2024, 'g63.jpg', 'SUV biểu tượng, động cơ V8 mạnh mẽ.', (SELECT id FROM car_brand WHERE name='Mercedes-Benz'));

-- ===== BMW =====
INSERT INTO car(name, price, year, image, description, brand_id) VALUES
('BMW X5', 160000, 2024, 'x5.jpg', 'SUV hạng sang, mạnh mẽ.', (SELECT id FROM car_brand WHERE name='BMW')),
('BMW M4 Competition', 180000, 2024, 'm4.jpg', 'Xe thể thao hiệu suất cao.', (SELECT id FROM car_brand WHERE name='BMW')),
('BMW X7', 200000, 2024, 'x7.jpg', 'SUV 7 chỗ cao cấp.', (SELECT id FROM car_brand WHERE name='BMW')),
('BMW 740Li', 220000, 2024, '740li.jpg', 'Sedan sang trọng, rộng rãi.', (SELECT id FROM car_brand WHERE name='BMW')),
('BMW i8 Roadster', 250000, 2023, 'i8.jpg', 'Siêu xe hybrid tương lai.', (SELECT id FROM car_brand WHERE name='BMW'));

-- ===== ROLLS-ROYCE =====
INSERT INTO car(name, price, year, image, description, brand_id) VALUES
('Rolls-Royce Ghost', 450000, 2024, 'ghost.jpg', 'Đỉnh cao của sự sang trọng.', (SELECT id FROM car_brand WHERE name='Rolls-Royce')),
('Rolls-Royce Phantom', 650000, 2024, 'phantom.jpg', 'Chiếc sedan sang trọng nhất thế giới.', (SELECT id FROM car_brand WHERE name='Rolls-Royce')),
('Rolls-Royce Cullinan', 600000, 2024, 'cullinan.jpg', 'SUV siêu sang đầu bảng.', (SELECT id FROM car_brand WHERE name='Rolls-Royce')),
('Rolls-Royce Wraith', 520000, 2024, 'wraith.jpg', 'Coupe siêu sang, mạnh mẽ.', (SELECT id FROM car_brand WHERE name='Rolls-Royce')),
('Rolls-Royce Dawn', 500000, 2023, 'dawn.jpg', 'Convertible sang trọng nhất.', (SELECT id FROM car_brand WHERE name='Rolls-Royce'));

-- ===== PAGANI =====
INSERT INTO car(name, price, year, image, description, brand_id) VALUES
('Pagani Huayra', 1800000, 2023, 'huayra.jpg', 'Siêu xe triệu đô, khí động học đỉnh cao.', (SELECT id FROM car_brand WHERE name='Pagani')),
('Pagani Huayra BC', 2500000, 2024, 'huayra_bc.jpg', 'Phiên bản hiệu suất cao cực mạnh.', (SELECT id FROM car_brand WHERE name='Pagani')),
('Pagani Zonda R', 3000000, 2020, 'zonda_r.jpg', 'Siêu xe đường đua huyền thoại.', (SELECT id FROM car_brand WHERE name='Pagani')),
('Pagani Utopia', 2300000, 2024, 'utopia.jpg', 'Mẫu siêu xe mới nhất của Pagani.', (SELECT id FROM car_brand WHERE name='Pagani')),
('Pagani Zonda HP Barchetta', 18000000, 2019, 'zonda_hp.jpg', 'Siêu xe đắt nhất thế giới.', (SELECT id FROM car_brand WHERE name='Pagani'));
INSERT INTO admin (username, password)
VALUES ('admin', '123');
CREATE TABLE admin (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL
);
ALTER TABLE admin ADD role VARCHAR(20) DEFAULT 'ADMIN';
ALTER TABLE user ADD role VARCHAR(20) DEFAULT 'USER';



SELECT * FROM admin;


