-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2026 at 08:54 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `myshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Apple', 'apple', 'Thương hiệu Apple', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(2, 'Samsung', 'samsung', 'Thương hiệu Samsung', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(3, 'Xiaomi', 'xiaomi', 'Thương hiệu Xiaomi', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(4, 'ASUS', 'asus', 'Thương hiệu ASUS', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(5, 'Sony', 'sony', 'Thương hiệu Sony', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Điện thoại', 'dien-thoai', 'Điện thoại thông minh các hãng', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(2, 'Laptop', 'laptop', 'Laptop học tập và làm việc', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(3, 'Phụ kiện', 'phu-kien', 'Ốp lưng, sạc, cáp và phụ kiện khác', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(4, 'Âm thanh', 'am-thanh', 'Tai nghe và loa', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(5, 'Đồng hồ thông minh', 'dong-ho-thong-minh', 'Smartwatch theo dõi sức khỏe', NULL, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(250) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_featured` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `sku`, `name`, `slug`, `price`, `sale_price`, `quantity`, `image`, `description`, `is_featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'DT001', 'iPhone 15', 'iphone-15', 22990000.00, 20990000.00, 20, NULL, 'Điện thoại Apple màn hình 6.1 inch', 1, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(2, 1, 2, 'DT002', 'Samsung Galaxy S24', 'samsung-galaxy-s24', 19990000.00, 17990000.00, 25, NULL, 'Điện thoại Samsung cao cấp', 1, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(3, 1, 3, 'DT003', 'Xiaomi 14', 'xiaomi-14', 15990000.00, NULL, 30, NULL, 'Điện thoại Xiaomi cấu hình mạnh', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(4, 1, 2, 'DT004', 'Samsung Galaxy A55', 'samsung-galaxy-a55', 9990000.00, 8990000.00, 40, NULL, 'Điện thoại tầm trung Samsung', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(5, 2, 4, 'LT001', 'ASUS Vivobook 15', 'asus-vivobook-15', 15990000.00, 14490000.00, 15, NULL, 'Laptop học tập văn phòng', 1, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(6, 2, 1, 'LT002', 'MacBook Air M2', 'macbook-air-m2', 26990000.00, 24990000.00, 10, NULL, 'Laptop Apple mỏng nhẹ', 1, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(7, 2, 4, 'LT003', 'ASUS TUF Gaming F15', 'asus-tuf-gaming-f15', 21990000.00, NULL, 12, NULL, 'Laptop gaming ASUS', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(8, 2, 3, 'LT004', 'Xiaomi Book Pro 14', 'xiaomi-book-pro-14', 18990000.00, 17490000.00, 8, NULL, 'Laptop Xiaomi màn hình 2.8K', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(9, 3, 1, 'PK001', 'Ốp lưng iPhone 15', 'op-lung-iphone-15', 299000.00, 199000.00, 100, NULL, 'Ốp lưng chống sốc', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(10, 3, 2, 'PK002', 'Sạc nhanh Samsung 25W', 'sac-nhanh-samsung-25w', 490000.00, 390000.00, 80, NULL, 'Củ sạc nhanh USB-C', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(11, 3, 3, 'PK003', 'Cáp sạc Xiaomi Type-C', 'cap-sac-xiaomi-type-c', 149000.00, NULL, 150, NULL, 'Cáp sạc nhanh 1 mét', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(12, 3, 4, 'PK004', 'Chuột không dây ASUS', 'chuot-khong-day-asus', 399000.00, 329000.00, 60, NULL, 'Chuột không dây văn phòng', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(13, 4, 5, 'AT001', 'Tai nghe Sony WH-1000XM5', 'sony-wh-1000xm5', 7990000.00, 6990000.00, 18, NULL, 'Tai nghe chống ồn Sony', 1, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(14, 4, 1, 'AT002', 'AirPods Pro 2', 'airpods-pro-2', 5990000.00, 5490000.00, 35, NULL, 'Tai nghe không dây Apple', 1, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(15, 4, 2, 'AT003', 'Galaxy Buds2 Pro', 'galaxy-buds2-pro', 3990000.00, NULL, 28, NULL, 'Tai nghe không dây Samsung', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(16, 4, 5, 'AT004', 'Loa Sony SRS-XB13', 'loa-sony-srs-xb13', 1290000.00, 990000.00, 45, NULL, 'Loa Bluetooth nhỏ gọn', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(17, 5, 1, 'DH001', 'Apple Watch Series 9', 'apple-watch-series-9', 10490000.00, 9490000.00, 14, NULL, 'Đồng hồ thông minh Apple', 1, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(18, 5, 2, 'DH002', 'Galaxy Watch 6', 'galaxy-watch-6', 6990000.00, 5990000.00, 22, NULL, 'Đồng hồ thông minh Samsung', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(19, 5, 3, 'DH003', 'Xiaomi Watch S3', 'xiaomi-watch-s3', 3990000.00, NULL, 26, NULL, 'Đồng hồ thông minh Xiaomi', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(20, 5, 5, 'DH004', 'Sony Wena 3', 'sony-wena-3', 5490000.00, 4990000.00, 6, NULL, 'Đồng hồ thông minh Sony', 0, 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password_hash`, `phone`, `address`, `avatar`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Quản trị viên', 'admin', 'admin@myshop.local', '$2y$10$SmklroOnmMJL.S3BdD/lW./yE8PTX.cmMkldNWt69HZDvcDCmO0iu', NULL, NULL, NULL, 'admin', 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(2, 'Nhân viên bán hàng', 'staff', 'staff@myshop.local', '$2y$10$SmklroOnmMJL.S3BdD/lW./yE8PTX.cmMkldNWt69HZDvcDCmO0iu', NULL, NULL, NULL, 'staff', 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34'),
(3, 'Khách hàng mẫu', 'customer', 'customer@myshop.local', '$2y$10$SmklroOnmMJL.S3BdD/lW./yE8PTX.cmMkldNWt69HZDvcDCmO0iu', NULL, NULL, NULL, 'customer', 1, '2026-12-23 14:49:34', '2026-12-23 14:49:34');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
