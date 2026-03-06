-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th1 16, 2026 lúc 11:02 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `api_di_dong`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ai_search_history`
--

CREATE TABLE `ai_search_history` (
  `id` bigint(20) NOT NULL,
  `mood` varchar(255) DEFAULT NULL,
  `search_time` datetime(6) DEFAULT NULL,
  `suggested_products` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `carts`
--

CREATE TABLE `carts` (
  `cart_id` bigint(20) NOT NULL,
  `total_price` double DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `carts`
--

INSERT INTO `carts` (`cart_id`, `total_price`, `user_id`) VALUES
(1, 100000, 1),
(2, 0, 5),
(3, 0, 8),
(4, 0, 6),
(5, 0, 7),
(6, 0, 13),
(7, 0, 12),
(8, 0, 14),
(9, 250090, 15),
(10, 0, 16);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart_items`
--

CREATE TABLE `cart_items` (
  `cart_item_id` bigint(20) NOT NULL,
  `discount` double NOT NULL,
  `product_id` bigint(20) DEFAULT NULL,
  `product_price` double NOT NULL,
  `quantity` int(11) DEFAULT NULL,
  `cart_id` bigint(20) DEFAULT NULL,
  `is_gift` tinyint(1) NOT NULL DEFAULT 0,
  `linked_product_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `cart_items`
--

INSERT INTO `cart_items` (`cart_item_id`, `discount`, `product_id`, `product_price`, `quantity`, `cart_id`, `is_gift`, `linked_product_id`) VALUES
(11, 0, 51, 100000, 1, 1, 0, NULL),
(86, 0, 56, 70000, 1, 10, 0, NULL),
(100, 0, 51, 100000, 1, 5, 0, NULL),
(101, 0, 54, 0, 1, 5, 1, 51),
(143, 0, 44, 8900, 1, 9, 0, NULL),
(144, 0, 53, 289000, 1, 9, 0, NULL),
(145, 0, 54, 0, 1, 9, 1, 53),
(146, 0, 49, 170000, 1, 9, 0, NULL),
(147, 0, 54, 0, 1, 9, 1, 49);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `category`
--

CREATE TABLE `category` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `category`
--

INSERT INTO `category` (`id`, `name`, `slug`, `deleted`) VALUES
(5, 'Cà phê', NULL, 0),
(6, 'Trà', NULL, 0),
(7, 'Nước ép', NULL, 0),
(8, 'Bánh ngọt', NULL, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chat_messages`
--

CREATE TABLE `chat_messages` (
  `id` bigint(20) NOT NULL,
  `room_id` bigint(20) NOT NULL,
  `sender_id` bigint(20) NOT NULL,
  `sender_type` enum('customer','admin') NOT NULL,
  `message_text` text DEFAULT NULL,
  `is_product_card` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `chat_messages`
--

INSERT INTO `chat_messages` (`id`, `room_id`, `sender_id`, `sender_type`, `message_text`, `is_product_card`, `created_at`) VALUES
(1, 1, 14, 'customer', 'Tôi muốn hỏi về sản phẩm: nước  chanh dây', 1, '2026-01-10 12:58:52'),
(2, 1, 14, 'customer', 'nước này có thêm topping ko', 0, '2026-01-10 12:59:13'),
(3, 1, 1, 'admin', 'có thể ', 0, '2026-01-10 13:01:29'),
(4, 1, 14, 'customer', 'tôi muốn thêm topping chân trâu trắng\n\n', 0, '2026-01-10 13:03:02'),
(5, 1, 1, 'admin', 'ò ôf ò', 0, '2026-01-10 13:03:18'),
(6, 1, 14, 'customer', 'anh anhhhhh\n', 0, '2026-01-10 13:06:48'),
(7, 1, 1, 'admin', 'GIỀ', 0, '2026-01-10 13:07:04'),
(8, 2, 14, 'customer', 'Tôi muốn hỏi về sản phẩm: bánh mì bơ', 1, '2026-01-10 13:12:02'),
(9, 2, 14, 'customer', 'túi này bao nhiêu tiền, có tặng free ko\n', 0, '2026-01-10 13:12:19'),
(10, 2, 1, 'admin', 'KO CÓ TẶNG', 0, '2026-01-10 13:12:35'),
(11, 2, 14, 'customer', 'ok\n', 0, '2026-01-10 13:12:43'),
(12, 3, 14, 'customer', 'Tôi muốn hỏi về sản phẩm: ComBo 3 bánh+ 3 nước ', 1, '2026-01-10 13:13:25'),
(13, 3, 14, 'customer', 'hehoooooloooo\n', 0, '2026-01-10 13:13:33'),
(14, 4, 8, 'customer', 'Tôi muốn hỏi về sản phẩm: ComBo 3 bánh+ 3 nước ', 1, '2026-01-10 13:14:17'),
(15, 4, 8, 'customer', 'HELLLOOOO', 0, '2026-01-10 13:14:25'),
(16, 5, 8, 'customer', 'Tôi muốn hỏi về sản phẩm: bánh mì bơ', 1, '2026-01-10 13:54:04'),
(17, 5, 8, 'customer', 'HOOKED UP', 0, '2026-01-10 13:54:19'),
(18, 5, 1, 'admin', 'He he', 0, '2026-01-10 13:54:38'),
(19, 6, 15, 'customer', 'Tôi muốn hỏi về sản phẩm: Túi Tote', 1, '2026-01-10 16:26:54'),
(20, 6, 15, 'customer', 'nua bao nhiu thì đx tặng túi\n', 0, '2026-01-10 16:27:31'),
(21, 6, 1, 'admin', 'chắc là 1 a', 0, '2026-01-10 16:27:46'),
(22, 7, 16, 'customer', 'Tôi muốn hỏi về sản phẩm: Bánh socola 1121', 1, '2026-01-13 02:40:37'),
(23, 7, 16, 'customer', 'bánh này giảm cân dùng được ko vậy', 0, '2026-01-13 02:40:54'),
(24, 7, 1, 'admin', 'kkkkkkkkkkkkkkkkkkkkkkkk', 0, '2026-01-13 02:41:05'),
(25, 7, 1, 'admin', 'hi', 0, '2026-01-14 01:00:05');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chat_rooms`
--

CREATE TABLE `chat_rooms` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `product_photo` varchar(255) DEFAULT NULL,
  `product_price` double DEFAULT NULL,
  `last_message` text DEFAULT NULL,
  `last_message_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `unread_count` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `chat_rooms`
--

INSERT INTO `chat_rooms` (`id`, `user_id`, `product_id`, `product_name`, `product_photo`, `product_price`, `last_message`, `last_message_time`, `unread_count`, `created_at`, `updated_at`) VALUES
(1, 14, 68, 'nước  chanh dây', '057252b8-3f81-4c51-9344-19db2432f93c_chanhday.jpg', 15000, 'GIỀ', '2026-01-10 13:07:04', 0, '2026-01-10 12:58:52', '2026-01-10 13:07:04'),
(2, 14, 70, 'bánh mì bơ', 'f00253b0-f5c6-4204-956a-ee89f1b3f08c_cn-11134207-7ras8-m7qdiwxgmwm7e1.webp', 12000, 'ok\n', '2026-01-10 13:12:43', 0, '2026-01-10 13:12:02', '2026-01-10 13:12:47'),
(3, 14, 52, 'ComBo 3 bánh+ 3 nước ', 'b4fb759d-1819-43d0-b1cc-25c781b0d029_tải xuống (3).png', 279000, 'hehoooooloooo\n', '2026-01-10 13:13:33', 0, '2026-01-10 13:13:25', '2026-01-10 13:13:41'),
(4, 8, 52, 'ComBo 3 bánh+ 3 nước ', 'b4fb759d-1819-43d0-b1cc-25c781b0d029_tải xuống (3).png', 279000, 'HELLLOOOO', '2026-01-10 13:14:25', 0, '2026-01-10 13:14:17', '2026-01-10 13:14:46'),
(5, 8, 70, 'bánh mì bơ', 'f00253b0-f5c6-4204-956a-ee89f1b3f08c_cn-11134207-7ras8-m7qdiwxgmwm7e1.webp', 12000, 'He he', '2026-01-10 13:54:38', 0, '2026-01-10 13:54:04', '2026-01-10 13:54:38'),
(6, 15, 55, 'Túi Tote', '1ff0365d-f781-4229-8d84-5f160345271f_sg-11134201-7rccv-m6km0sqb9dvt59.jpg', 2, 'chắc là 1 a', '2026-01-10 16:27:46', 0, '2026-01-10 16:26:54', '2026-01-10 16:27:46'),
(7, 16, 56, 'Bánh socola 1121', '5192a093-0ef5-4644-bddf-3d0ad8173286_socola.jpg', 70000, 'hi', '2026-01-14 01:00:05', 0, '2026-01-13 02:40:37', '2026-01-14 01:00:05');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `order_id` bigint(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `order_date` date DEFAULT NULL,
  `order_status` varchar(255) DEFAULT NULL,
  `payment_id` bigint(20) DEFAULT NULL,
  `payment_method` varchar(20) DEFAULT 'COD',
  `payment_status` varchar(20) DEFAULT 'UNPAID',
  `total_amount` double DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `discount_amount` double DEFAULT NULL,
  `voucher_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`order_id`, `email`, `order_date`, `order_status`, `payment_id`, `payment_method`, `payment_status`, `total_amount`, `address`, `customer_name`, `phone`, `user_id`, `discount_amount`, `voucher_id`) VALUES
(1, 'godofwarkratop123@gmail.com', '2025-12-20', 'PROCESSING', NULL, 'COD', 'UNPAID', 72000, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'an@gmail.com', '2025-12-20', 'PENDING', NULL, 'COD', 'UNPAID', 121000, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Hahaha@gmail.com', '2025-12-20', 'PENDING', NULL, 'COD', 'UNPAID', 86000, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'mery@gmail.com', '2025-12-20', 'PAID', NULL, 'COD', 'UNPAID', 112000, NULL, NULL, NULL, NULL, NULL, NULL),
(5, '', '2025-12-30', 'PENDING', NULL, 'COD', 'UNPAID', 900000, 'hm', 'test', '07777777777', 8, NULL, NULL),
(6, 'mini@gmail.com', '2025-12-30', 'PENDING', NULL, 'COD', 'UNPAID', 900000, 'hcm', 'mini', '09098987654', 6, NULL, NULL),
(7, 'mini@gmail.com', '2025-12-30', 'PENDING', NULL, 'COD', 'UNPAID', 115000, 'jv', 'mini', '099999999', 6, NULL, NULL),
(8, 'chu@gmail.com', '2025-12-30', 'PENDING', NULL, 'COD', 'UNPAID', 800000, 'hcm', 'chuchu', '0999999999', 7, 100000, 4),
(9, 'hehe@gmail.com', '2025-12-30', 'COMPLETED', NULL, 'COD', 'UNPAID', 458000, 'jh', 'hehe', '09999999', 8, 100000, 4),
(10, 'hehe@gmail.com', '2025-12-30', 'SHIPPING', NULL, 'COD', 'UNPAID', -9910, 'hvm', 'hehe', '099999999', 8, 10000, 3),
(11, 'hehe@gmail.com', '2025-12-30', 'CANCELLED', NULL, 'COD', 'UNPAID', 0, 'hhh', 'hehe', '0000000', 8, 0, NULL),
(12, 'hehe@gmail.com', '2025-12-30', 'PENDING', NULL, 'COD', 'UNPAID', 12000, '  m,dag\n', 'hehe', '979999', 8, 0, NULL),
(13, 'hehe@gmail.com', '2025-12-30', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, '  m,dag\n', 'hehe', '979999', 8, 0, NULL),
(14, 'hehe@gmail.com', '2025-12-30', 'PAID', NULL, 'COD', 'UNPAID', 885000, 'sfghf\n', 'hehe', '234568', 8, 15000, 2),
(15, 'cam@gmail.com', '2026-01-06', 'PENDING', NULL, 'COD', 'UNPAID', 3600000, 'hcm', 'cam', '0987898765', 13, 0, NULL),
(16, 'cam@gmail.com', '2026-01-06', 'SHIPPING', NULL, 'COD', 'UNPAID', 5350000, 'la', 'cam', '0987654321', 13, 50000, 1),
(17, 'cam@gmail.com', '2026-01-06', 'PAID', NULL, 'COD', 'UNPAID', 314000, 'Tăng nhơn Phú', 'cam', '09898789876', 13, 15000, 2),
(18, 'cam@gmail.com', '2026-01-06', 'CANCELLED', NULL, 'COD', 'UNPAID', -9998, 'ktx', 'cam', '09998898765', 13, 10000, 3),
(19, 'mit@gmail.com', '2026-01-07', 'PENDING', NULL, 'COD', 'UNPAID', 2840000, 'hcm', 'michuythu', '0989876567', 12, 50000, 1),
(20, 'mit@gmail.com', '2026-01-07', 'PENDING', NULL, 'COD', 'UNPAID', 274000, 'hcm', 'michuythu', '09999', 12, 15000, 2),
(21, 'hehe@gmail.com', '2026-01-07', 'PENDING', NULL, 'COD', 'UNPAID', 90000, 'hcm', 'hehe', '009999', 8, 0, NULL),
(22, 'hehe@gmail.com', '2026-01-07', 'PENDING', NULL, 'COD', 'UNPAID', 56000, 'hcm', 'hehe', '09898767876', 8, 0, NULL),
(23, 'hehe@gmail.com', '2026-01-07', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'hehe', '000000', 8, 0, NULL),
(24, 'hehe@gmail.com', '2026-01-07', 'PENDING', NULL, 'COD', 'UNPAID', 56000, 'hh', 'hehe', '09888888', 8, 0, NULL),
(25, 'hehe@gmail.com', '2026-01-07', 'PENDING', NULL, 'COD', 'UNPAID', 123000, 'kk', 'hehe', '0999999', 8, 0, 1),
(26, 'hehe@gmail.com', '2026-01-07', 'CANCELLED', NULL, 'COD', 'UNPAID', 0, 'hcm', 'hehe', '09999999999', 8, 0, NULL),
(27, 'hehe@gmail.com', '2026-01-07', 'PAID', NULL, 'COD', 'UNPAID', 0, 'hcm', 'heheVNP', '09999', 8, 0, NULL),
(28, 'hehe@gmail.com', '2026-01-07', 'PAID', NULL, 'COD', 'UNPAID', 0, 'hcm', 'heheVNP!TRANG', '111', 8, 0, NULL),
(29, 'hehe@gmail.com', '2026-01-07', 'PAID', NULL, 'COD', 'UNPAID', 0, 'HCM', 'hehedongtab', '099', 8, 0, NULL),
(30, 'hehe@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'hehe', '099999999', 8, 0, NULL),
(31, 'chanh@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hh', 'chanh', '099999', 14, 0, 1),
(32, 'chanh@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'chanh', '09999999999', 14, 0, NULL),
(33, 'chanh@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'chanh', '09999999999', 14, 0, NULL),
(34, 'chanh@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'chanh', '09444444', 14, 0, NULL),
(35, 'hehe@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hc,', 'hehe', '0000000999', 8, 0, NULL),
(36, 'hehe@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'hehe', '0999999999', 8, 0, NULL),
(37, 'hehe@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'jfk', 'hehe', '0999', 8, 0, NULL),
(38, 'hehe@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'hehe', '09999909', 8, 0, NULL),
(39, 'hehe@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'KK', 'hehe', '099090909', 8, 0, NULL),
(40, 'hehe@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'J', 'hehe', '0999909', 8, 0, NULL),
(41, 'hehe@gmail.com', '2026-01-10', 'PAID', NULL, 'COD', 'UNPAID', 0, 'HHHJ', 'hehe', '099999999999', 8, 0, NULL),
(42, 'hehe@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 123000, 'kkk', 'hehe', '0999988989', 8, 0, NULL),
(43, 'hehe@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'hehe', '09009090909', 8, 0, NULL),
(44, 'chanh@gmail.com', '2026-01-10', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'chanh', '099098978', 14, 0, NULL),
(45, 'chanh@gmail.com', '2026-01-10', 'COMPLETED', NULL, 'VNPAY', 'PAID', 123000, 'hcm', 'chanh', '098999999989', 14, 0, NULL),
(46, 'hehe@gmail.com', '2026-01-10', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, 'hcm', 'hehe', '09898765432', 8, 0, NULL),
(47, 'hehe@gmail.com', '2026-01-10', 'PENDING', NULL, 'COD', 'UNPAID', 0, 'hcm', 'hehe', '09898765432', 8, 0, NULL),
(48, 'mitsaygion@gmail.com', '2026-01-10', 'PENDING', NULL, 'COD', 'UNPAID', 0, 'hcm', 'mít sấy giòn', '0987656789', 15, 0, NULL),
(49, 'banhtrang@gmail.com', '2026-01-13', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 123000, 'hải phòng ', 'Bánh tráng trộn', '09898765457', 16, 0, 1),
(50, 'banhtrang@gmail.com', '2026-01-13', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', -10000, 'jcjn', 'Bánh tráng trộn', '09877664567', 16, 10000, 3),
(51, 'banhtrang@gmail.com', '2026-01-14', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'hcm', 'Bánh tráng trộn', '0989098767', 16, 0, NULL),
(52, 'banhtrang@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, 'hcm', 'Bánh tráng trộn', '0999999', 16, 0, NULL),
(53, 'hehe@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 123000, 'hcm', 'hehe', '098989889', 8, 0, NULL),
(54, 'hehe@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 123000, 'hcm', 'hehe', '0999999999', 8, 0, NULL),
(55, 'hehe@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 123000, 'hcm', 'hehe', '0999999999', 8, 0, NULL),
(56, 'hehe@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 123000, 'hcm', 'hehe', '0999999999', 8, 0, NULL),
(57, 'hehe@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 123000, 'hcm', 'hehe', '0999999999', 8, 0, NULL),
(58, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '226', 'hehe', '0987654421', 8, 0, NULL),
(59, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '226', 'hehe', '1234568963', 8, 0, NULL),
(60, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '009', 'hehehe', '12345678902', 8, 0, NULL),
(61, 'hehe@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '009', 'hehe', '12345678902', 8, 0, NULL),
(62, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '009', 'hay quá ', '0987654442', 8, 0, NULL),
(63, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '009', 'hay quá ', '0987654442', 8, 0, NULL),
(64, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '878', 'chao bạn ', '0987654321', 8, 0, NULL),
(65, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '878', 'chao bạn ', '0987654321', 8, 0, NULL),
(66, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '123', 'hehe', '1231231231233', 8, 0, NULL),
(67, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '123', 'hehe', '123123123123123', 8, 0, NULL),
(68, 'chu@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '123', 'chuchu', '123123123123', 7, 0, 1),
(69, 'chu@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', -10000, '456456', 'chuchu', '456456456456', 7, 10000, 3),
(70, 'chu@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '34', 'chuchu', '010101010101', 7, 0, 2),
(71, 'chu@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '23', 'chuchu', '23232232323223', 7, 0, NULL),
(72, 'chu@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '23', 'chuchu', '23232232323223', 7, 0, NULL),
(73, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 250000, '43', 'hehe', '123123123123123', 8, 0, NULL),
(74, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '65', 'hehe', '090909902032', 8, 0, NULL),
(75, 'hehe@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '65', 'hehe', '090909902032', 8, 0, NULL),
(76, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, '65', 'hehe', '090909902032', 8, 0, NULL),
(77, 'hehe@gmail.com', '2026-01-14', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, 'hcm', 'hehe', '0999999999999', 8, 0, NULL),
(78, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 0, 'hcm', 'hehe', '0999999999999', 8, 0, NULL),
(79, 'hehe@gmail.com', '2026-01-14', 'PENDING', NULL, 'MOMO', 'UNPAID', 56000, 'hcm', 'hehe', '0999999999', 8, 0, NULL),
(80, 'mitsaygion@gmail.com', '2026-01-15', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 280090, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'thanh thảo', '0989987887', 15, 0, NULL),
(81, 'mitsaygion@gmail.com', '2026-01-15', 'PENDING', NULL, 'MOMO', 'UNPAID', 280090, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'thanh thảo', '0989987887', 15, 0, NULL),
(82, 'mitsaygion@gmail.com', '2026-01-15', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, 'phuoc long b, Phường 15, Quận 10, Thành phố Hồ Chí Minh', 'huhu', '099887667', 15, 0, 1),
(83, 'mitsaygion@gmail.com', '2026-01-15', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', -10000, 'phuoc long b, Phường 15, Quận 10, Thành phố Hồ Chí Minh', 'huhu', '099887667', 15, 10000, 3),
(84, 'mitsaygion@gmail.com', '2026-01-15', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'thanh thảo', '0989987887', 15, 0, NULL),
(85, 'mitsaygion@gmail.com', '2026-01-15', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'mít sấy giòn', '0989987887', 15, 0, NULL),
(86, 'mitsaygion@gmail.com', '2026-01-15', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'mít sấy giòn', '0989987887', 15, 0, NULL),
(87, 'mitsaygion@gmail.com', '2026-01-15', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'thanh thảo', '0989987887', 15, 0, NULL),
(88, 'mitsaygion@gmail.com', '2026-01-15', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'thanh thảo', '0989987887', 15, 0, NULL),
(89, 'mitsaygion@gmail.com', '2026-01-15', 'PROCESSING', NULL, 'VNPAY', 'UNPAID', 0, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'thanh thảo', '0989987887', 15, 0, NULL),
(90, 'mitsaygion@gmail.com', '2026-01-15', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'thanh thảo', '0989987887', 15, 0, NULL),
(91, 'mitsaygion@gmail.com', '2026-01-15', 'CONFIRMED', NULL, 'MOMO', 'PAID', 0, '44 hcm, Phường Trúc Bạch, Quận Ba Đình, Thành phố Hà Nội', 'thanh thảo', '0989987887', 15, 0, NULL),
(92, 'mitsaygion@gmail.com', '2026-01-16', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, '90 tnp, pl b, quan 3, hcm', 'mít sấy giòn', '0900000000000000', 15, 0, NULL),
(93, 'mitsaygion@gmail.com', '2026-01-16', 'CONFIRMED', NULL, 'MOMO', 'PAID', 0, '90 tnp, pl b, quan 3, hcm', 'mít sấy giòn', '0900000000000000', 15, 0, NULL),
(94, 'mitsaygion@gmail.com', '2026-01-16', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, '104, plb, quan 3, hcm', 'chuoi', '09999998', 15, 0, NULL),
(95, 'mini@gmail.com', '2026-01-16', 'CONFIRMED', NULL, 'VNPAY', 'PAID', 0, '13 Ba Đình, Phường Phúc Xá, Quận Ba Đình, Thành phố Hà Nội', 'MINI', '0998898789', 6, 0, 1),
(96, 'mini@gmail.com', '2026-01-16', 'CANCELLED', NULL, 'VNPAY', 'PAID', 0, '13 Ba Đình, Phường Phúc Xá, Quận Ba Đình, Thành phố Hà Nội', 'MINI', '0998898789', 6, 0, 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` bigint(20) NOT NULL,
  `discount` double NOT NULL,
  `ordered_product_price` double NOT NULL,
  `product_id` bigint(20) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `order_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `discount`, `ordered_product_price`, `product_id`, `quantity`, `order_id`) VALUES
(1, 34000, 56000, 47, 2, 1),
(2, 0, 28000, 32, 1, 1),
(3, 37000, 123000, 48, 1, 2),
(4, 0, 35000, 30, 1, 2),
(5, 37000, 123000, 48, 1, 3),
(6, 0, 28000, 32, 4, 4),
(7, 0, 900000, 69, 1, 5),
(8, 0, 900000, 69, 1, 6),
(9, 0, 100000, 51, 1, 7),
(10, 0, 15000, 68, 1, 7),
(11, 0, 900000, 69, 1, 8),
(12, 0, 279000, 52, 2, 9),
(13, 0, 90, 72, 1, 10),
(14, 0, 12000, 70, 1, 12),
(15, 0, 900000, 69, 1, 14),
(16, 0, 900000, 69, 4, 15),
(17, 0, 900000, 69, 6, 16),
(18, 0, 289000, 53, 1, 17),
(19, 0, 40000, 33, 1, 17),
(20, 0, 2, 55, 1, 18),
(21, 0, 160000, 48, 2, 19),
(22, 0, 70000, 56, 11, 19),
(23, 0, 900000, 69, 2, 19),
(24, 0, 289000, 53, 1, 20),
(25, 0, 90000, 47, 1, 21),
(26, 0, 90000, 47, 1, 22),
(27, 0, 35000, 30, 1, 22),
(28, 0, 15000, 68, 1, 23),
(29, 0, 90000, 47, 1, 24),
(30, 0, 160000, 48, 1, 25),
(31, 0, 15000, 68, 1, 26),
(32, 0, 28000, 32, 1, 26),
(33, 0, 900000, 69, 5, 26),
(34, 0, 170000, 49, 1, 26),
(35, 0, 900000, 69, 2, 27),
(36, 0, 12000, 70, 3, 27),
(37, 0, 15000, 68, 4, 27),
(38, 0, 15000, 68, 7, 28),
(39, 0, 279000, 52, 1, 29),
(40, 0, 15000, 68, 2, 30),
(41, 0, 900000, 69, 1, 31),
(42, 0, 900000, 69, 1, 32),
(43, 0, 900000, 69, 1, 33),
(44, 0, 900000, 69, 1, 34),
(45, 0, 15000, 68, 2, 35),
(46, 0, 15000, 68, 2, 36),
(47, 0, 15000, 68, 2, 37),
(48, 0, 15000, 68, 2, 38),
(49, 0, 15000, 68, 2, 39),
(50, 0, 15000, 68, 2, 40),
(51, 0, 15000, 68, 2, 41),
(52, 0, 900000, 69, 1, 42),
(53, 0, 160000, 48, 1, 42),
(54, 0, 9, 71, 1, 43),
(55, 0, 900000, 69, 1, 44),
(56, 0, 160000, 48, 1, 45),
(57, 0, 12000, 70, 4, 46),
(58, 0, 12000, 70, 4, 47),
(59, 0, 12000, 70, 1, 48),
(60, 0, 279000, 52, 1, 48),
(61, 0, 0, 54, 1, 48),
(62, 0, 160000, 48, 1, 49),
(63, 0, 15000, 68, 1, 49),
(64, 0, 170000, 49, 1, 49),
(65, 0, 0, 54, 1, 49),
(66, 0, 900000, 69, 3, 50),
(67, 0, 900000, 69, 4, 51),
(68, 0, 70000, 56, 1, 52),
(69, 0, 9, 71, 1, 53),
(70, 0, 160000, 48, 1, 53),
(71, 0, 900000, 69, 2, 53),
(72, 0, 9, 71, 1, 54),
(73, 0, 160000, 48, 1, 54),
(74, 0, 900000, 69, 2, 54),
(75, 0, 9, 71, 1, 55),
(76, 0, 160000, 48, 1, 55),
(77, 0, 900000, 69, 2, 55),
(78, 0, 9, 71, 1, 56),
(79, 0, 160000, 48, 1, 56),
(80, 0, 900000, 69, 2, 56),
(81, 0, 9, 71, 1, 57),
(82, 0, 160000, 48, 1, 57),
(83, 0, 900000, 69, 2, 57),
(84, 0, 12000, 70, 1, 58),
(85, 0, 2, 73, 1, 59),
(86, 0, 2, 73, 1, 60),
(87, 0, 9, 71, 1, 64),
(88, 0, 900000, 69, 1, 66),
(89, 0, 70000, 56, 1, 67),
(90, 0, 900000, 69, 1, 68),
(91, 0, 15000, 68, 1, 69),
(92, 0, 279000, 52, 1, 70),
(93, 0, 0, 54, 1, 70),
(94, 0, 100000, 51, 1, 71),
(95, 0, 0, 54, 1, 71),
(96, 0, 100000, 51, 1, 72),
(97, 0, 0, 54, 1, 72),
(98, 0, 289000, 53, 1, 73),
(99, 0, 0, 54, 1, 73),
(100, 0, 70000, 56, 1, 74),
(101, 0, 900000, 69, 1, 77),
(102, 0, 900000, 69, 1, 78),
(103, 0, 90000, 47, 1, 79),
(104, 0, 2, 73, 11, 80),
(105, 0, 8900, 44, 1, 80),
(106, 0, 90000, 47, 5, 80),
(107, 0, 2, 73, 11, 81),
(108, 0, 8900, 44, 1, 81),
(109, 0, 90000, 47, 5, 81),
(110, 0, 900000, 69, 2, 82),
(111, 0, 70000, 56, 1, 83),
(112, 0, 70000, 56, 2, 84),
(113, 0, 70000, 56, 2, 85),
(114, 0, 70000, 56, 2, 86),
(115, 0, 70000, 56, 2, 87),
(116, 0, 70000, 56, 2, 88),
(117, 0, 70000, 56, 2, 89),
(118, 0, 70000, 56, 3, 90),
(119, 0, 2, 73, 15, 90),
(120, 0, 900000, 69, 1, 90),
(121, 0, 900000, 69, 1, 92),
(122, 0, 900000, 69, 3, 94),
(123, 0, 900000, 69, 1, 95),
(124, 0, 900000, 69, 3, 96);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `payment_transactions`
--

CREATE TABLE `payment_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) DEFAULT NULL,
  `transaction_id` varchar(100) NOT NULL COMMENT 'Mã giao dịch từ cổng thanh toán',
  `transaction_ref` varchar(100) DEFAULT NULL COMMENT 'Mã tham chiếu (txnRef)',
  `payment_method` varchar(20) NOT NULL COMMENT 'VNPAY, MOMO, COD',
  `amount` decimal(15,2) NOT NULL COMMENT 'Số tiền giao dịch',
  `status` varchar(20) NOT NULL DEFAULT 'PENDING' COMMENT 'PENDING, SUCCESS, FAILED, CANCELLED',
  `response_code` varchar(10) DEFAULT NULL,
  `response_message` text DEFAULT NULL,
  `bank_code` varchar(20) DEFAULT NULL,
  `bank_transaction_no` varchar(100) DEFAULT NULL,
  `card_type` varchar(20) DEFAULT NULL,
  `pay_type` varchar(20) DEFAULT NULL,
  `extra_data` text DEFAULT NULL,
  `order_info` varchar(255) DEFAULT NULL,
  `transaction_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product`
--

CREATE TABLE `product` (
  `id` bigint(20) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `price` double NOT NULL,
  `price_root` double NOT NULL DEFAULT 0,
  `qty` int(11) NOT NULL DEFAULT 0,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `category_id` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `deleted` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product`
--

INSERT INTO `product` (`id`, `description`, `photo`, `price`, `price_root`, `qty`, `title`, `slug`, `category_id`, `status`, `deleted`, `created_at`, `updated_at`) VALUES
(30, 'Cà phê sữa béo ngậy kiểu Sài Gòn', 'bacxiu.jpg', 35000, 0, 30, 'Bạc xỉu', 'product-30', 5, 1, 0, '2025-12-17 09:01:12', '2025-12-20 09:54:33'),
(31, 'Trà đào thanh mát, thơm cam sả', 'sodadau.jpg', 30000, 0, 54, 'Trà đào cam sả', 'product-31', 6, 1, 0, '2025-12-17 09:01:12', '2025-12-20 09:54:45'),
(32, 'Nước ép trái cây chua ngọt xí muội', 'ximuoi.jpg', 28000, 0, 5, 'Nước ép xí muội', 'product-32', 7, 1, 0, '2025-12-17 09:01:12', '2025-12-20 09:54:54'),
(33, 'Bánh ngọt vị xoài mềm mịn', 'banhxoai.jpg', 40000, 0, 0, 'Bánh xoài', 'product-33', 8, 1, 0, '2025-12-17 09:01:12', '2025-12-17 09:01:26'),
(44, 'ss', '57cdcad1-6362-4fef-a475-a913500843f6_a57d01ea7d02746af73b73b31238a19a-removebg-preview.png', 8900, 90, 7, 's', 'cam-sanheeff', 5, 1, 1, '2025-12-17 12:43:46', '2026-01-16 09:35:22'),
(45, 'Nước có màu đỏ cam đậm, thường là các loại trái cây có vị chua gắt như Mận, Xí muội, hoặc Sấu.', '70421864-b304-461d-8827-ef6d000fb180_sodadau.jpg', 80000, 67000, 5, 'Trà Ổi', 'tra-oi', 6, 1, 1, '2025-12-20 08:43:50', '2025-12-20 08:51:34'),
(47, 'hhgghhghg', 'e7d992fc-3839-4bff-9175-36b69235aca8_sodadau.jpg', 90000, 56000, 6, 'Trà Ổi', 'trai-cay', 6, 1, 0, '2025-12-20 08:57:01', '2025-12-20 08:57:01'),
(48, 'bánh việt quốc nhập khẩu', '28f42eea-163f-4302-8d13-39fa5aef2b55_vietquoc.jpg', 160000, 123000, 7, 'Bánh Việt Quốc', 'banh-viet-quoc', 8, 1, 0, '2025-12-20 13:07:27', '2025-12-20 13:07:27'),
(49, 'Thưởng thức combo bánh và nước thơm ngon, được chọn lọc từ những món được yêu thích nhất tại cửa hàng.\r\nMỗi combo bao gồm bánh tươi mềm – đồ uống mát lành, dùng kèm túi xách xinh xắn miễn phí, tiện lợi khi mang đi hoặc làm quà tặng.', '710353ab-d7fe-4510-b4c2-24b91ffa5f81_tải xuống (1).png', 170000, 0, 5, 'Combo Noel 1', 'no-enl-1', 8, 1, 0, '2025-12-20 14:58:43', '2025-12-20 14:58:43'),
(50, '✨ Điểm nổi bật:\r\n\r\nBánh ngọt mềm, hương vị hài hòa, làm mới mỗi ngày\r\n\r\nNước uống thơm ngon, giải khát, dễ uống\r\n\r\n🎁 Tặng kèm túi xách tiện dụng – đẹp, gọn, thân thiện môi trường\r\n\r\nPhù hợp dùng cá nhân, đi học, đi làm hoặc làm quà', '242d6483-5d25-4821-9d83-7288a9666e29_tải xuống (2).png', 169000, 0, 7, 'Combo Noel 2', 'com-bo-2', 8, 1, 0, '2025-12-20 14:59:38', '2025-12-20 14:59:38'),
(51, 'Combo bánh & nước thơm ngon – tiện lợi mỗi ngày\r\n🎁 Tặng kèm túi xinh • Tiết kiệm • Dễ man', '41d942af-615e-414b-8ebb-27e7359f5529_tải xuống.png', 100000, 0, 7, 'Combo Noel 3', 'c-b-3', 8, 1, 0, '2025-12-20 15:00:22', '2025-12-20 15:00:22'),
(52, 'Combo tiết kiệm dành cho nhóm bạn, gia đình hoặc team nhỏ.\r\nGồm 3 loại bánh ngọt thơm mềm kết hợp cùng 3 loại nước uống mát lành, mang đến trải nghiệm trọn vị – tiện lợi – tiết kiệm.', 'b4fb759d-1819-43d0-b1cc-25c781b0d029_tải xuống (3).png', 279000, 0, 5, 'ComBo 3 bánh+ 3 nước ', 'banh-nuoc', 8, 1, 0, '2025-12-20 15:01:30', '2025-12-20 15:01:30'),
(53, '✨ Điểm nổi bật:\r\n\r\n3 bánh đa dạng hương vị, bánh tươi mỗi ngày\r\n\r\n3 nước uống dễ uống, giải khát tốt\r\n\r\nPhù hợp đi học, đi làm, họp nhóm, sinh nhật nhỏ\r\n\r\nGiá ưu đãi hơn mua lẻ từng món', 'ae17832a-8867-440b-832b-ba021ce8d235_tải xuống (4).png', 289000, 250000, 8, 'Combo 3 bánh + 3 nước (1)', 'ba-ba', 8, 1, 0, '2025-12-20 15:02:24', '2025-12-20 15:02:24'),
(54, 'kkk', '1ff0365d-f781-4229-8d84-5f160345271f_sg-11134201-7rccv-m6km0sqb9dvt59.jpg', 0, 0, 1100, 'Túi Tote Canvas', 'kk', 5, 1, 0, '2025-12-20 15:08:57', '2026-01-16 09:39:54'),
(55, 'kkkkk', '1ff0365d-f781-4229-8d84-5f160345271f_sg-11134201-7rccv-m6km0sqb9dvt59.jpg', 2, 0, 600, 'Túi Tote', 'tui-tq', 8, 1, 0, '2025-12-20 15:09:36', '2026-01-16 09:39:45'),
(56, 'socoooooo', '5192a093-0ef5-4644-bddf-3d0ad8173286_socola.jpg', 70000, 0, 500, 'Bánh socola 1121', 'so-co-la', 8, 1, 0, '2025-12-21 08:02:42', '2026-01-16 09:38:57'),
(57, 'kkkkhkhkkh', 'f9f750a5-7bcc-459d-bfd7-b192f8574e0f_terami_su.jpg', 120000, 0, 12, 'bánh kem dâu tây', 'dau-tay', 8, 1, 1, '2025-12-24 07:04:21', '2025-12-24 07:30:12'),
(58, 'reeeeeeeeeeeeeee', 'e8a782a2-801f-43c6-9bdd-9dcd2d02c987_mochi.jpg', 900900, 0, 1, 'fhhhhhhhhhhhhhhhhhhh', 'h-g', 7, 1, 1, '2025-12-24 07:23:41', '2025-12-24 07:29:59'),
(63, 'reeeeeeeeeeeeeee', '98d62783-c3f4-450c-84a4-962492aaa0b6_mochi.jpg', 900900, 0, 1, 'fhhhhhhhhhhhhhhhhhhh', 'h-grrrrrr', 7, 1, 1, '2025-12-24 07:23:55', '2025-12-24 07:29:43'),
(64, 'reeeeeeeeeeeeeee', '1f4e9915-af54-490d-845f-a6e9b60aaf72_mochi.jpg', 900900, 0, 1, 'nước ép ảnh', 'nuoc-ep-chanh', 7, 1, 1, '2025-12-24 07:24:54', '2025-12-24 07:29:38'),
(66, 'hhhhhhhhhhhhhhhh', 'ddcbaa64-09f6-48e2-b3c8-579854f3098d_sinhtosocola.jpg', 8900000, 0, 12, 'cafe socola 233 ', 'ho-hu', 6, 1, 1, '2025-12-24 07:28:44', '2025-12-24 07:40:28'),
(68, 'chanh', '057252b8-3f81-4c51-9344-19db2432f93c_chanhday.jpg', 15000, 0, 1000, 'nước  chanh dây', 'nuoc-ep-chanh2', 7, 1, 0, '2025-12-24 07:34:50', '2026-01-16 09:38:48'),
(69, 'mít ngọt', 'a90d8a8c-f708-4b95-a65c-c9c48401fd92_mochi.jpg', 900000, 0, 1000, 'bánh mít sấy', 'mit-say', 8, 1, 0, '2025-12-24 07:41:12', '2026-01-16 09:38:41'),
(70, 'bánh mì bơ sữa', 'f00253b0-f5c6-4204-956a-ee89f1b3f08c_cn-11134207-7ras8-m7qdiwxgmwm7e1.webp', 12000, 0, 1000, 'bánh mì bơ', 'banh-mi', 8, 1, 0, '2025-12-24 08:36:06', '2026-01-16 09:38:34'),
(71, 'rrr', '073c6596-5402-4349-a4d1-fcbc5804023e_socola.jpg', 9, 0, 1000, 'rjeeeeeeeeeeeeeeeeeeeeeeeeeee', 'o-o', 8, 1, 0, '2025-12-24 13:39:34', '2026-01-16 09:38:26'),
(72, 'yyyy', '4d2a8b2b-90a7-4ab5-becb-a15bc62d9da1_terami_su.jpg', 90, 0, 1, 'hfhfhfhfhhfhhfhfhfhf', 'h-y', 7, 1, 1, '2025-12-24 13:42:47', '2026-01-07 02:12:35'),
(73, 'túi quà tặng', '3f1a9b33-b739-45cc-9c70-bf95ffd94a1f_sg-11134201-7rccv-m6km0sqb9dvt59.jpg', 2, 0, 1000, 'Túi Tole', 'tui-tole', 8, 1, 0, '2026-01-10 15:06:36', '2026-01-10 15:06:36'),
(74, 'kkkkkkkkkkkkkkkkkkkkkkkkkkkkk', '39da143f-7fe1-4026-8d71-2a6bbb946854_cach-lam-banh-fudge-socola-tan-chay-mem-min-thom-n-6-760x367.jpg', 7000000, 60000, 10000, 'Bánh tráng trộn', 'banh-trang-tron', 5, 1, 0, '2026-01-16 09:47:20', '2026-01-16 09:47:20');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `is_main` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_sizes`
--

CREATE TABLE `product_sizes` (
  `id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `size_name` varchar(50) NOT NULL,
  `price_extra` double DEFAULT 0,
  `stock_qty` int(11) DEFAULT 10
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_views`
--

CREATE TABLE `product_views` (
  `id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `viewed_at` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product_views`
--

INSERT INTO `product_views` (`id`, `product_id`, `user_id`, `viewed_at`) VALUES
(1, 56, 13, '2026-01-06 14:45:25.000000'),
(2, 55, 13, '2026-01-06 15:54:48.000000'),
(3, 51, 13, '2026-01-06 14:46:09.000000'),
(4, 48, 13, '2026-01-06 14:46:13.000000'),
(5, 49, 13, '2026-01-06 14:46:16.000000'),
(6, 53, 13, '2026-01-06 15:54:08.000000'),
(7, 33, 13, '2026-01-06 15:54:18.000000'),
(8, 69, 12, '2026-01-06 20:23:51.000000'),
(9, 48, 12, '2026-01-06 18:20:56.000000'),
(10, 56, 12, '2026-01-07 08:12:25.000000'),
(11, 53, 12, '2026-01-07 08:19:56.000000'),
(12, 68, 8, '2026-01-07 08:23:06.000000'),
(13, 50, 8, '2026-01-07 08:23:36.000000'),
(14, 69, 8, '2026-01-07 08:31:57.000000'),
(15, 70, 8, '2026-01-07 08:40:27.000000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `reviews`
--

CREATE TABLE `reviews` (
  `review_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) NOT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` between 1 and 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `reviews`
--

INSERT INTO `reviews` (`review_id`, `product_id`, `user_id`, `order_id`, `rating`, `comment`, `created_at`, `updated_at`) VALUES
(1, 48, 14, 45, 5, 'bánh ngon oke sẽ mua lại', '2026-01-10 10:19:46', '2026-01-10 10:19:46');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `toppings`
--

CREATE TABLE `toppings` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` double NOT NULL,
  `stock_qty` int(11) DEFAULT 10
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `toppings`
--

INSERT INTO `toppings` (`id`, `name`, `price`, `stock_qty`) VALUES
(1, 'Trân châu trắng', 5000, 10),
(2, 'Pudding trứng', 5000, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `role` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `otp_code` varchar(10) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `address`, `dob`, `gender`, `phone`, `otp_code`, `otp_expiry_time`) VALUES
(1, 'Tu', 'tu@gmail.com', NULL, '$2a$10$iYU3QnGYR8zlaKSO73yLue822xq2CnQce64BwLPxO0ZWXDvdCdEvS', NULL, '2025-12-19 11:48:15', '2026-01-14 03:06:22', 'ADMIN', NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'tin', 'phanthanhductin@gmail.com', NULL, '$2a$10$R.dxxcdcfvXANvLJzPaxWetV62jH.yBUcklvW7eBASvy9Vc9xJrZG', NULL, '2025-12-19 12:42:43', '2025-12-19 12:42:43', '', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'ngerhihi', 'hellonger@gmail.com', NULL, '$2a$10$0c4JvKrwE.M6JpK5o4osW.4T.zE2.DutWRRncPk7RiaYsB.o6pr8u', NULL, '2025-12-26 06:31:57', '2025-12-26 06:31:57', 'USER', NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'mini', 'mini@gmail.com', NULL, '$2a$10$5NZEIW..IWlzxcScme6zH.3eHlWyqJzDzJq9wAO7G1e833IULt48.', NULL, '2025-12-30 09:40:40', '2025-12-30 09:40:40', 'USER', NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'chuchu', 'chu@gmail.com', NULL, '$2a$10$/7gNZHqKfoOa8kLrV3jkDOqADj3PhjMjNyJsDg5gwLX4LAVHeWU1a', NULL, '2025-12-30 13:28:55', '2025-12-30 13:28:55', 'USER', NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'hehe', 'hehe@gmail.com', NULL, '$2a$10$K.Cm2AjcbEa5dehSPw0cPO/T/VCCqd2Mf2PXzy8WZeu8a00lSgCb.', NULL, '2025-12-30 13:34:45', '2026-01-14 03:14:17', 'ADMIN', NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'michuythu', 'mit@gmail.com', NULL, '$2a$10$Rr1OCTxtVIM0LhAX1Qk3fu5/cSmx4GhXS/vn6R0nSmEOuW0BRbQCy', NULL, '2026-01-06 06:14:29', '2026-01-06 06:14:29', 'USER', 'cần thơ', NULL, 'Nam', '0987654321', NULL, NULL),
(13, 'cam', 'cam@gmail.com', NULL, '$2a$10$UDaRz8c8WIhWeEAnb1UxietBHy2rQVVdoV3uDG/V9eOkqyPmivFi6', NULL, '2026-01-06 06:50:39', '2026-01-06 06:50:39', 'USER', 'km', '2024-04-09', 'Nam', '0987678908', NULL, NULL),
(14, 'chanh', 'chanh@gmail.com', NULL, '$2a$10$bH7PxXQweU5GfbelLNZqi.V9lCiwLKs5kmZRS0rxhoPWsqNmqKapi', NULL, '2026-01-10 07:19:56', '2026-01-10 07:19:56', 'USER', 'hcm', '2005-10-09', 'Nam', '09890989098', NULL, NULL),
(15, 'mít sấy giòn', 'mitsaygion@gmail.com', NULL, '$2a$10$r7YCxlr6ryKzrAG7Cubh6..ml2QvVexl5f6TSyyP21M/bNV7A8/wm', NULL, '2026-01-10 14:24:39', '2026-01-10 14:24:39', 'USER', 'hcm', '2000-10-02', 'Nữ', '0987678909', NULL, NULL),
(16, 'Bánh tráng trộn', 'banhtrang@gmail.com', NULL, '$2a$10$jxWSZIdV4NSWqYTSgkZS1OVHRsue5L6TSLdIWpVh6.0iFp01sKfGq', NULL, '2026-01-13 02:37:51', '2026-01-13 02:37:51', 'USER', 'hcmm', '2005-10-09', 'Khác', '0987878908', NULL, NULL),
(18, 'thaonene', 'phantin1302@gmail.com', NULL, '$2a$10$tXEne8kWkYHACK.LkokQPecq7Q.FO9Y8a7OI992Vqa0A/a8akufou', NULL, '2026-01-16 06:12:43', '2026-01-16 06:44:48', 'USER', '123', '2005-02-13', 'Nam', '0987654332', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `recipient_name` varchar(100) NOT NULL COMMENT 'Tên người nhận hàng',
  `phone` varchar(15) NOT NULL COMMENT 'Số điện thoại',
  `address_detail` varchar(255) NOT NULL COMMENT 'Số nhà, tên đường',
  `ward` varchar(100) DEFAULT NULL COMMENT 'Phường/Xã',
  `district` varchar(100) DEFAULT NULL COMMENT 'Quận/Huyện',
  `city` varchar(100) NOT NULL COMMENT 'Tỉnh/Thành phố',
  `full_address` text DEFAULT NULL COMMENT 'Địa chỉ đầy đủ',
  `address_type` varchar(20) DEFAULT 'HOME' COMMENT 'HOME: Nhà riêng, OFFICE: Công ty, OTHER: Khác',
  `is_default` tinyint(1) DEFAULT 0 COMMENT 'Địa chỉ mặc định',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user_addresses`
--

INSERT INTO `user_addresses` (`id`, `user_id`, `recipient_name`, `phone`, `address_detail`, `ward`, `district`, `city`, `full_address`, `address_type`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 15, 'mít sấy giòn', '0999999999', '09lf', 'nf', 'nfk', 'brk', '09lf, nf, nfk, brk', 'HOME', 1, '2026-01-15 09:08:21', '2026-01-15 09:08:21'),
(2, 15, 'chuoi', '09999998', '104', 'plb', 'quan 3', 'hcm', '104, plb, quan 3, hcm', 'OFFICE', 0, '2026-01-16 02:06:36', '2026-01-16 02:06:36'),
(3, 6, 'MINI', '0998898789', '13 Ba Đình', 'Phường Phúc Xá', 'Quận Ba Đình', 'Thành phố Hà Nội', '13 Ba Đình, Phường Phúc Xá, Quận Ba Đình, Thành phố Hà Nội', 'OFFICE', 1, '2026-01-16 07:41:51', '2026-01-16 07:41:51');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_collections`
--

CREATE TABLE `user_collections` (
  `id` bigint(20) NOT NULL,
  `item_code` varchar(255) NOT NULL,
  `obtained_at` datetime(6) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user_collections`
--

INSERT INTO `user_collections` (`id`, `item_code`, `obtained_at`, `user_id`) VALUES
(1, 'IPHONE_PIECE_2', '2026-01-16 15:22:52.000000', 6);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_vouchers`
--

CREATE TABLE `user_vouchers` (
  `id` bigint(20) NOT NULL,
  `is_used` bit(1) DEFAULT NULL,
  `saved_at` datetime(6) DEFAULT NULL,
  `used_at` datetime(6) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  `voucher_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `user_vouchers`
--

INSERT INTO `user_vouchers` (`id`, `is_used`, `saved_at`, `used_at`, `user_id`, `voucher_id`) VALUES
(1, b'1', '2025-12-30 19:59:32.000000', '2026-01-16 14:42:05.000000', 6, 1),
(2, b'1', '2025-12-30 19:59:37.000000', '2026-01-16 16:02:23.000000', 6, 2),
(3, b'0', '2025-12-30 20:04:20.000000', NULL, 6, 3),
(4, b'0', '2025-12-30 20:04:22.000000', NULL, 6, 4),
(5, b'0', '2025-12-30 20:04:25.000000', NULL, 6, 6),
(6, b'0', '2025-12-30 20:04:28.000000', NULL, 6, 7),
(7, b'1', '2025-12-30 20:29:21.000000', '2026-01-14 12:24:41.000000', 7, 1),
(8, b'1', '2025-12-30 20:29:24.000000', '2026-01-14 12:34:27.000000', 7, 2),
(9, b'1', '2025-12-30 20:29:26.000000', '2026-01-14 12:29:25.000000', 7, 3),
(10, b'1', '2025-12-30 20:29:27.000000', '2025-12-30 20:30:01.000000', 7, 4),
(11, b'0', '2025-12-30 20:29:28.000000', NULL, 7, 6),
(12, b'0', '2025-12-30 20:34:00.000000', NULL, 7, 7),
(13, b'1', '2025-12-30 20:35:15.000000', '2026-01-07 10:07:06.000000', 8, 1),
(14, b'1', '2025-12-30 20:35:17.000000', '2025-12-30 22:02:11.000000', 8, 2),
(15, b'1', '2025-12-30 20:35:25.000000', '2025-12-30 21:37:26.000000', 8, 3),
(16, b'1', '2025-12-30 20:35:41.000000', '2025-12-30 20:36:11.000000', 8, 4),
(17, b'0', '2025-12-30 21:24:01.000000', NULL, 8, 7),
(18, b'0', '2025-12-30 21:24:02.000000', NULL, 8, 6),
(19, b'1', '2026-01-06 14:20:46.000000', '2026-01-06 14:21:21.000000', 13, 1),
(20, b'1', '2026-01-06 14:20:47.000000', '2026-01-06 15:54:43.000000', 13, 2),
(21, b'1', '2026-01-06 14:20:49.000000', '2026-01-06 15:55:06.000000', 13, 3),
(22, b'1', '2026-01-06 18:21:00.000000', '2026-01-07 08:12:55.000000', 12, 1),
(23, b'0', '2026-01-06 18:21:01.000000', NULL, 12, 3),
(24, b'1', '2026-01-06 18:21:02.000000', '2026-01-07 08:21:09.000000', 12, 2),
(25, b'1', '2026-01-10 14:20:20.000000', '2026-01-10 14:20:38.000000', 14, 1),
(26, b'1', '2026-01-13 09:38:29.000000', '2026-01-13 09:38:57.000000', 16, 1),
(27, b'1', '2026-01-13 09:38:30.000000', '2026-01-13 11:18:25.000000', 16, 3),
(28, b'1', '2026-01-15 01:07:38.000000', '2026-01-15 01:07:48.000000', 15, 1),
(29, b'1', '2026-01-15 01:07:39.000000', '2026-01-15 01:09:21.000000', 15, 3);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint(20) NOT NULL,
  `code` varchar(50) NOT NULL,
  `discount` double NOT NULL,
  `min_order_amount` double DEFAULT 0,
  `expiry_date` date DEFAULT NULL,
  `usage_limit` int(11) DEFAULT 100,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `vouchers`
--

INSERT INTO `vouchers` (`id`, `code`, `discount`, `min_order_amount`, `expiry_date`, `usage_limit`, `is_active`) VALUES
(1, 'WELCOME50', 50000, 150000, '2026-11-20', 92, 1),
(2, 'FREESHIP', 15000, 50000, '2026-06-20', 495, 1),
(3, 'TRA10', 10000, 0, '2026-05-20', 195, 1),
(4, 'PARTY100', 100000, 500000, '2025-12-31', 98, 1),
(5, 'FLASH30', 30000, 99000, '2025-12-20', 100, 1),
(6, 'THANKS20', 20000, 100000, '2025-12-30', 10, 1),
(7, 'SALENOEL', 100000, 300000, '2025-12-31', 10, 1);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `ai_search_history`
--
ALTER TABLE `ai_search_history`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`cart_id`);

--
-- Chỉ mục cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`cart_item_id`),
  ADD KEY `FKpcttvuq4mxppo8sxggjtn5i2c` (`cart_id`);

--
-- Chỉ mục cho bảng `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_chat_message_room` (`room_id`),
  ADD KEY `idx_chat_message_time` (`created_at`);

--
-- Chỉ mục cho bảng `chat_rooms`
--
ALTER TABLE `chat_rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_chat_room_user` (`user_id`),
  ADD KEY `idx_chat_room_product` (`product_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `FKbioxgbv59vetrxe0ejfubep1w` (`order_id`);

--
-- Chỉ mục cho bảng `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_payment_user_id` (`user_id`),
  ADD KEY `idx_payment_order_id` (`order_id`),
  ADD KEY `idx_payment_status` (`status`),
  ADD KEY `idx_payment_method` (`payment_method`),
  ADD KEY `idx_payment_transaction_id` (`transaction_id`),
  ADD KEY `idx_payment_created_at` (`created_at`);

--
-- Chỉ mục cho bảng `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `FK1mtsbur82frn64de7balymq9s` (`category_id`);

--
-- Chỉ mục cho bảng `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `product_sizes`
--
ALTER TABLE `product_sizes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `product_views`
--
ALTER TABLE `product_views`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD UNIQUE KEY `unique_review` (`user_id`,`product_id`,`order_id`),
  ADD KEY `fk_reviews_product` (`product_id`),
  ADD KEY `fk_reviews_order` (`order_id`);

--
-- Chỉ mục cho bảng `toppings`
--
ALTER TABLE `toppings`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Chỉ mục cho bảng `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_addresses_user_id` (`user_id`),
  ADD KEY `idx_user_addresses_is_default` (`is_default`);

--
-- Chỉ mục cho bảng `user_collections`
--
ALTER TABLE `user_collections`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `user_vouchers`
--
ALTER TABLE `user_vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKbkm2rdj5iur98b7u0ve192lq8` (`user_id`,`voucher_id`),
  ADD KEY `FK40ig7khk2v79rbqaj98mf1g2q` (`voucher_id`);

--
-- Chỉ mục cho bảng `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `ai_search_history`
--
ALTER TABLE `ai_search_history`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `carts`
--
ALTER TABLE `carts`
  MODIFY `cart_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `cart_item_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=152;

--
-- AUTO_INCREMENT cho bảng `category`
--
ALTER TABLE `category`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT cho bảng `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT cho bảng `chat_rooms`
--
ALTER TABLE `chat_rooms`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=97;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

--
-- AUTO_INCREMENT cho bảng `payment_transactions`
--
ALTER TABLE `payment_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `product`
--
ALTER TABLE `product`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT cho bảng `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `product_sizes`
--
ALTER TABLE `product_sizes`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `product_views`
--
ALTER TABLE `product_views`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT cho bảng `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `toppings`
--
ALTER TABLE `toppings`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT cho bảng `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `user_collections`
--
ALTER TABLE `user_collections`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `user_vouchers`
--
ALTER TABLE `user_vouchers`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT cho bảng `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `FKpcttvuq4mxppo8sxggjtn5i2c` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`);

--
-- Các ràng buộc cho bảng `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD CONSTRAINT `fk_chat_room` FOREIGN KEY (`room_id`) REFERENCES `chat_rooms` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `FKbioxgbv59vetrxe0ejfubep1w` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Các ràng buộc cho bảng `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD CONSTRAINT `fk_payment_trans_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_payment_trans_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `FK1mtsbur82frn64de7balymq9s` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`);

--
-- Các ràng buộc cho bảng `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`);

--
-- Các ràng buộc cho bảng `product_sizes`
--
ALTER TABLE `product_sizes`
  ADD CONSTRAINT `product_sizes_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `fk_reviews_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reviews_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reviews_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `fk_user_address_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `user_vouchers`
--
ALTER TABLE `user_vouchers`
  ADD CONSTRAINT `FK40ig7khk2v79rbqaj98mf1g2q` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
