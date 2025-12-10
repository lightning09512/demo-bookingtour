-- ============================================
-- FILE SQL HOÀN CHỈNH CHO HỆ THỐNG TOUR BOOKING
-- Website quản lý tour và đặt tour online
-- ============================================
-- File này có thể chạy trực tiếp để tạo database và dữ liệu mẫu
-- Chạy file này trong MySQL/MariaDB hoặc bất kỳ SQL client nào
-- ============================================

-- Tạo database (bỏ comment nếu cần)
-- CREATE DATABASE IF NOT EXISTS tour_booking_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- USE tour_booking_db;

-- ============================================
-- XÓA CÁC BẢNG CŨ (NẾU CÓ) - ĐỂ TẠO MỚI
-- ============================================
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS tours;
DROP TABLE IF EXISTS users;

-- ============================================
-- BẢNG: tours (Danh mục Tour)
-- ============================================
CREATE TABLE tours (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL COMMENT 'Tên tour',
    image_url VARCHAR(500) NOT NULL COMMENT 'URL ảnh tour',
    price DECIMAL(15, 2) NOT NULL CHECK (price >= 0) COMMENT 'Giá tour (VNĐ)',
    location VARCHAR(100) NOT NULL COMMENT 'Địa điểm',
    days INT NOT NULL CHECK (days >= 1) COMMENT 'Số ngày',
    start_date DATE NOT NULL COMMENT 'Ngày khởi hành',
    max_guests INT NOT NULL CHECK (max_guests >= 1) COMMENT 'Giới hạn số người (max khách)',
    description TEXT NOT NULL COMMENT 'Mô tả chi tiết',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời gian tạo',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Thời gian cập nhật'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- BẢNG: users (Người dùng - Admin/Khách hàng)
-- ============================================
CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE COMMENT 'Tên đăng nhập',
    password VARCHAR(255) NOT NULL COMMENT 'Mật khẩu (lưu plain text để test, trong thực tế nên mã hóa)',
    full_name VARCHAR(100) COMMENT 'Họ tên đầy đủ',
    email VARCHAR(255) COMMENT 'Email',
    role VARCHAR(20) DEFAULT 'USER' COMMENT 'Vai trò: ADMIN, USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời gian tạo',
    INDEX idx_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- BẢNG: bookings (Đặt Tour)
-- ============================================
CREATE TABLE bookings (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    tour_id BIGINT NOT NULL COMMENT 'ID tour được đặt',
    customer_name VARCHAR(100) NOT NULL COMMENT 'Tên khách hàng',
    customer_email VARCHAR(255) NOT NULL COMMENT 'Email khách hàng',
    customer_phone VARCHAR(20) NOT NULL COMMENT 'Số điện thoại khách hàng',
    number_of_guests INT NOT NULL CHECK (number_of_guests >= 1) COMMENT 'Số lượng khách',
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời gian đặt tour',
    status VARCHAR(20) DEFAULT 'PENDING' COMMENT 'Trạng thái: PENDING, CONFIRMED, CANCELLED',
    FOREIGN KEY (tour_id) REFERENCES tours(id) ON DELETE CASCADE,
    INDEX idx_tour_id (tour_id),
    INDEX idx_customer_email (customer_email),
    INDEX idx_booking_date (booking_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- DỮ LIỆU MẪU - TOURS
-- ============================================
INSERT INTO tours (name, image_url, price, location, days, start_date, max_guests, description) VALUES
('Tour Đà Nẵng 3N2Đ', 'https://picsum.photos/seed/danang/800/400', 3500000.00, 'Đà Nẵng', 3, '2025-12-11', 20, 'Khám phá thành phố biển Đà Nẵng, Bà Nà Hills và Hội An cổ kính. Tour bao gồm tham quan cầu Rồng, bãi biển Mỹ Khê, Bà Nà Hills với cáp treo dài nhất thế giới, và phố cổ Hội An về đêm.'),
('Tour Phú Quốc 4N3Đ', 'https://picsum.photos/seed/phuquoc/800/400', 5500000.00, 'Phú Quốc', 4, '2025-12-18', 25, 'Nghỉ dưỡng cao cấp tại Đảo Ngọc Phú Quốc, tham quan Vinwonders & Safari. Tour bao gồm tắm biển tại các bãi biển đẹp nhất, tham quan vườn tiêu, làng chài, và trải nghiệm ẩm thực địa phương.'),
('Tour Hà Nội - Sapa 3N2Đ', 'https://picsum.photos/seed/sapa/800/400', 4200000.00, 'Sapa', 3, '2025-12-15', 30, 'Khám phá vùng núi Tây Bắc, tham quan Fansipan và các bản làng dân tộc. Tour bao gồm leo núi Fansipan bằng cáp treo, tham quan bản Cát Cát, bản Tả Phìn, và trải nghiệm văn hóa các dân tộc thiểu số.'),
('Tour Nha Trang 4N3Đ', 'https://picsum.photos/seed/nhatrang/800/400', 4800000.00, 'Nha Trang', 4, '2025-12-20', 22, 'Tận hưởng biển xanh cát trắng, tham quan Vinpearl và các đảo xung quanh. Tour bao gồm tắm biển, lặn biển ngắm san hô, tham quan Vinpearl Land, và thưởng thức hải sản tươi ngon.'),
('Tour Hạ Long 2N1Đ', 'https://picsum.photos/seed/halong/800/400', 2800000.00, 'Hạ Long', 2, '2025-12-10', 15, 'Du thuyền vịnh Hạ Long, tham quan hang Sửng Sốt và đảo Titop. Tour bao gồm ngủ đêm trên du thuyền, chèo kayak, tham quan các hang động đẹp nhất vịnh Hạ Long, và ngắm hoàng hôn trên vịnh.'),
('Tour Huế 3N2Đ', 'https://picsum.photos/seed/hue/800/400', 3800000.00, 'Huế', 3, '2025-12-22', 18, 'Tham quan Đại Nội, lăng Tự Đức, chùa Thiên Mụ và sông Hương. Tour bao gồm tham quan các di tích lịch sử, thưởng thức ẩm thực cung đình Huế, và đi thuyền rồng trên sông Hương.'),
('Tour Đà Lạt 3N2Đ', 'https://picsum.photos/seed/dalat/800/400', 3200000.00, 'Đà Lạt', 3, '2025-12-25', 20, 'Khám phá thành phố ngàn hoa, tham quan các đồi chè, vườn dâu tây và các điểm check-in nổi tiếng. Tour bao gồm tham quan Hồ Xuân Hương, Dinh Bảo Đại, và trải nghiệm không khí mát mẻ của Đà Lạt.'),
('Tour Cần Thơ - Châu Đốc 3N2Đ', 'https://picsum.photos/seed/cantho/800/400', 3600000.00, 'Cần Thơ', 3, '2025-12-28', 25, 'Khám phá miền Tây sông nước, tham quan chợ nổi Cái Răng, chùa Hang và làng nổi. Tour bao gồm đi thuyền trên sông Cửu Long, tham quan các làng nghề truyền thống, và thưởng thức đặc sản miền Tây.');

-- ============================================
-- DỮ LIỆU MẪU - USERS (Để test đăng nhập)
-- ============================================
-- Lưu ý: Password được lưu plain text để dễ test
-- Trong thực tế nên mã hóa password bằng BCrypt hoặc SHA-256
-- ============================================
INSERT INTO users (username, password, full_name, email, role) VALUES
-- Tài khoản Admin
('admin', 'admin123', 'Quản trị viên hệ thống', 'admin@travelpro.com', 'ADMIN'),
('manager', 'manager123', 'Nguyễn Văn Quản lý', 'manager@travelpro.com', 'ADMIN'),

-- Tài khoản User thường (để test)
('user1', 'user123', 'Trần Thị Ngọc', 'user1@email.com', 'USER'),
('user2', 'user123', 'Lê Văn Nam', 'user2@email.com', 'USER'),
('khachhang', 'khach123', 'Phạm Thị Hoa', 'khachhang@email.com', 'USER'),
('test', 'test123', 'Người dùng Test', 'test@email.com', 'USER'),

-- Tài khoản demo
('demo', 'demo123', 'Tài khoản Demo', 'demo@travelpro.com', 'USER'),
('asd', 'asd123', 'Người dùng ASD', 'asd@gmail.com', 'USER');

-- ============================================
-- DỮ LIỆU MẪU - BOOKINGS (Các lượt đặt tour)
-- ============================================
INSERT INTO bookings (tour_id, customer_name, customer_email, customer_phone, number_of_guests, status, booking_date) VALUES
-- Booking cho Tour Đà Nẵng (tour_id = 1)
(1, 'Nguyễn Văn A', 'nguyenvana@email.com', '0901234567', 2, 'CONFIRMED', '2025-01-10 14:30:00'),
(1, 'Trần Thị B', 'tranthib@email.com', '0912345678', 1, 'CONFIRMED', '2025-01-11 09:15:00'),
(1, 'asd', 'asd@gmail.com', '123', 3, 'CONFIRMED', '2025-05-12 10:20:00'),
(1, 'Lê Văn C', 'levanc@email.com', '0923456789', 2, 'PENDING', '2025-01-13 11:00:00'),

-- Booking cho Tour Phú Quốc (tour_id = 2)
(2, 'Phạm Thị D', 'phamthid@email.com', '0934567890', 3, 'CONFIRMED', '2025-01-12 16:45:00'),
(2, 'Hoàng Văn E', 'hoangvane@email.com', '0945678901', 4, 'CONFIRMED', '2025-01-13 13:30:00'),
(2, 'Vũ Thị F', 'vuthif@email.com', '0956789012', 2, 'PENDING', '2025-01-14 08:30:00'),

-- Booking cho Tour Sapa (tour_id = 3)
(3, 'Đỗ Văn G', 'dovang@email.com', '0967890123', 2, 'CONFIRMED', '2025-01-13 15:00:00'),
(3, 'Bùi Thị H', 'buithih@email.com', '0978901234', 3, 'CONFIRMED', '2025-01-13 16:15:00'),
(3, 'Ngô Văn I', 'ngovani@email.com', '0989012345', 1, 'CONFIRMED', '2025-01-14 10:00:00'),

-- Booking cho Tour Nha Trang (tour_id = 4)
(4, 'Lý Thị K', 'lythik@email.com', '0990123456', 2, 'CONFIRMED', '2025-01-14 11:30:00'),
(4, 'Trương Văn L', 'truongvanl@email.com', '0901234568', 3, 'PENDING', '2025-01-14 14:00:00'),

-- Booking cho Tour Hạ Long (tour_id = 5)
(5, 'Đinh Thị M', 'dinhthim@email.com', '0912345679', 2, 'CONFIRMED', '2025-01-15 09:00:00'),

-- Booking cho Tour Huế (tour_id = 6)
(6, 'Võ Văn N', 'vovann@email.com', '0923456780', 2, 'CONFIRMED', '2025-01-15 10:30:00'),
(6, 'Dương Thị O', 'duongthio@email.com', '0934567891', 1, 'CONFIRMED', '2025-01-15 15:00:00'),

-- Booking cho Tour Đà Lạt (tour_id = 7)
(7, 'Bạch Văn P', 'bachvanp@email.com', '0945678902', 3, 'CONFIRMED', '2025-01-16 08:00:00'),

-- Booking cho Tour Cần Thơ (tour_id = 8)
(8, 'Hồ Thị Q', 'hothiq@email.com', '0956789013', 2, 'PENDING', '2025-01-16 11:00:00');

-- ============================================
-- KIỂM TRA DỮ LIỆU ĐÃ INSERT
-- ============================================
-- Chạy các câu lệnh sau để kiểm tra:

-- SELECT COUNT(*) as total_tours FROM tours;
-- SELECT COUNT(*) as total_users FROM users;
-- SELECT COUNT(*) as total_bookings FROM bookings;

-- ============================================
-- CÁC TRUY VẤN HỮU ÍCH
-- ============================================

-- 1. Xem tất cả tour
-- SELECT * FROM tours ORDER BY created_at DESC;

-- 2. Xem tất cả user
-- SELECT id, username, full_name, email, role, created_at FROM users;

-- 3. Xem tất cả booking với thông tin tour
-- SELECT 
--     b.id as booking_id,
--     b.customer_name,
--     b.customer_email,
--     b.customer_phone,
--     b.number_of_guests,
--     b.status,
--     b.booking_date,
--     t.name as tour_name,
--     t.location,
--     t.price
-- FROM bookings b 
-- JOIN tours t ON b.tour_id = t.id 
-- ORDER BY b.booking_date DESC;

-- 4. Xem danh sách khách hàng đã đặt tour theo tour_id
-- SELECT 
--     b.*, 
--     t.name as tour_name,
--     t.location
-- FROM bookings b 
-- JOIN tours t ON b.tour_id = t.id 
-- WHERE b.tour_id = 1 
-- ORDER BY b.booking_date DESC;

-- 5. Đếm số lượng booking theo tour
-- SELECT 
--     t.id, 
--     t.name, 
--     COUNT(b.id) as total_bookings, 
--     SUM(b.number_of_guests) as total_guests,
--     t.max_guests,
--     (t.max_guests - COALESCE(SUM(b.number_of_guests), 0)) as available_slots
-- FROM tours t 
-- LEFT JOIN bookings b ON t.id = b.tour_id AND b.status != 'CANCELLED'
-- GROUP BY t.id, t.name, t.max_guests;

-- 6. Xem tour còn chỗ trống (chưa đạt max_guests)
-- SELECT 
--     t.*, 
--     COALESCE(SUM(b.number_of_guests), 0) as booked_guests,
--     t.max_guests - COALESCE(SUM(b.number_of_guests), 0) as available_slots
-- FROM tours t 
-- LEFT JOIN bookings b ON t.id = b.tour_id AND b.status != 'CANCELLED'
-- GROUP BY t.id
-- HAVING available_slots > 0;

-- 7. Test đăng nhập (kiểm tra username và password)
-- SELECT * FROM users WHERE username = 'admin' AND password = 'admin123';
-- SELECT * FROM users WHERE username = 'user1' AND password = 'user123';

-- 8. Xem booking theo trạng thái
-- SELECT 
--     status,
--     COUNT(*) as count
-- FROM bookings
-- GROUP BY status;

-- 9. Xem top tour được đặt nhiều nhất
-- SELECT 
--     t.id,
--     t.name,
--     COUNT(b.id) as booking_count,
--     SUM(b.number_of_guests) as total_guests
-- FROM tours t
-- LEFT JOIN bookings b ON t.id = b.tour_id
-- GROUP BY t.id, t.name
-- ORDER BY booking_count DESC;

-- 10. Xem thông tin user và số booking của họ (nếu có liên kết)
-- SELECT 
--     u.username,
--     u.full_name,
--     u.email,
--     COUNT(b.id) as total_bookings
-- FROM users u
-- LEFT JOIN bookings b ON u.email = b.customer_email
-- GROUP BY u.id, u.username, u.full_name, u.email;

-- ============================================
-- HƯỚNG DẪN SỬ DỤNG
-- ============================================
-- 1. Mở MySQL/MariaDB client hoặc phpMyAdmin
-- 2. Tạo database (nếu chưa có): CREATE DATABASE tour_booking_db;
-- 3. Chọn database: USE tour_booking_db;
-- 4. Chạy toàn bộ file SQL này
-- 5. Kiểm tra dữ liệu bằng các câu SELECT ở trên

-- ============================================
-- TÀI KHOẢN ĐỂ TEST ĐĂNG NHẬP
-- ============================================
-- Admin:
--   Username: admin      Password: admin123
--   Username: manager    Password: manager123
--
-- User:
--   Username: user1      Password: user123
--   Username: user2      Password: user123
--   Username: khachhang   Password: khach123
--   Username: test        Password: test123
--   Username: demo        Password: demo123
--   Username: asd         Password: asd123

-- ============================================
-- KẾT THÚC FILE SQL
-- ============================================

