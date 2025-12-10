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

    CREATE TABLE users (
        id BIGINT PRIMARY KEY AUTO_INCREMENT,
        username VARCHAR(50) NOT NULL UNIQUE COMMENT 'Tên đăng nhập',
        password VARCHAR(255) NOT NULL COMMENT 'Mật khẩu (đã mã hóa)',
        full_name VARCHAR(100) COMMENT 'Họ tên đầy đủ',
        email VARCHAR(255) COMMENT 'Email',
        role VARCHAR(20) DEFAULT 'ADMIN' COMMENT 'Vai trò: ADMIN, USER',
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời gian tạo',
        INDEX idx_username (username)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
