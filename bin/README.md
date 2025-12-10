## Website quản lý tour & đặt tour online (Spring Boot)

### 1. Yêu cầu môi trường
- **Java**: 17 trở lên (cài JDK, đặt `JAVA_HOME`)
- **Maven**: 3.8+ (để dùng lệnh `mvn`)

### 2. Cách chạy project
Mở terminal tại thư mục chứa `pom.xml` (thư mục `D:\hoc\HTML CSS\baitap`) và chạy:

```bash
mvn spring-boot:run
```

Hoặc build thành file jar:

```bash
mvn clean package
java -jar target/tour-booking-0.0.1-SNAPSHOT.jar
```

Sau khi server chạy, mở trình duyệt và truy cập:
- Trang khách hàng: `http://localhost:8080/`
- Danh mục tour + lọc: `http://localhost:8080/tours`
- Đặt tour: chọn 1 tour rồi bấm **Đặt tour**
- Trang quản trị tour: `http://localhost:8080/tours/admin`

### 3. Chức năng đã có
- **Khách hàng**
  - Xem danh mục tour, chi tiết tour
  - Lọc tour theo địa điểm, giá tối đa, số ngày
  - Đặt tour online (nhập họ tên, email, số điện thoại, số khách)
  - Màn hình xác nhận đặt tour (giả lập gửi email xác nhận)
- **Quản trị**
  - Xem danh sách tour
  - Thêm / sửa / xóa tour
  - Nhập đủ thông tin: tên tour, ảnh, giá, địa điểm, số ngày, ngày khởi hành, số khách tối đa, mô tả chi tiết

> Dự án dùng dữ liệu lưu trong bộ nhớ (không cần cài database) nên chỉ dùng để demo, khi restart server dữ liệu thêm mới sẽ mất.


