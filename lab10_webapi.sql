-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 29, 2025 at 05:34 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lab10_webapi`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title`, `description`, `price`, `category`, `image`, `created_at`) VALUES
(2, 'Smartphone XYZ', 'สมาร์ทโฟนจอใหญ่', 15000.00, 'electronics', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(3, 'Headphone 123', 'หูฟังไร้สาย', 2000.00, 'electronics', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(4, 'Coffee Mug', 'แก้วกาแฟเซรามิก', 150.00, 'home', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(5, 'T-shirt Blue', 'เสื้อยืดคอตตอน', 350.00, 'clothing', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(6, 'Notebook A5', 'สมุดจดโน้ต', 80.00, 'stationery', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(7, 'Backpack', 'กระเป๋าเป้เดินทาง', 1200.00, 'accessories', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(8, 'Sneakers', 'รองเท้าผ้าใบ', 2000.00, 'clothing', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(9, 'Wristwatch', 'นาฬิกาข้อมือแฟชั่น', 5000.00, 'accessories', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(10, 'Desk Lamp', 'โคมไฟตั้งโต๊ะ LED', 750.00, 'home', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(11, 'Gaming Mouse', 'เมาส์เกมมิ่ง', 1200.00, 'electronics', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(12, 'Keyboard', 'คีย์บอร์ดมีไฟ Backlight', 1800.00, 'electronics', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(13, 'Water Bottle', 'ขวดน้ำสแตนเลส', 350.00, 'accessories', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(14, 'Sunglasses', 'แว่นตากันแดด', 1500.00, 'accessories', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(15, 'Bluetooth Speaker', 'ลำโพงบลูทูธ', 2200.00, 'electronics', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(16, 'Yoga Mat', 'เสื่อโยคะ', 600.00, 'fitness', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(17, 'Dumbbell Set', 'ดัมเบลปรับน้ำหนักได้', 3500.00, 'fitness', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(18, 'Watercolor Set', 'ชุดสีน้ำ 24 สี', 800.00, 'art', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(19, 'Canvas 50x50', 'ผ้าใบวาดรูปขนาด 50x50', 500.00, 'art', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(20, 'Drawing Pencils', 'ดินสอวาดรูปชุด 12 แท่ง', 200.00, 'art', 'https://via.placeholder.com/150', '2025-09-29 03:13:34'),
(21, 'New Product', 'รายละเอียดสินค้า', 500.00, 'electronics', 'https://via.placeholder.com/150', '2025-09-29 03:28:41');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
