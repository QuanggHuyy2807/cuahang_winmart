# CuaHangWinmart

Ứng dụng web thương mại điện tử mô phỏng siêu thị **WinMart**, xây dựng bằng **Java 21 + Jakarta EE (Servlet/JSP) + JDBC + MySQL**.

## Tính năng chính

### Khách hàng
- **Trang chủ & Danh mục**: Hiển thị sản phẩm theo danh mục, giá gốc, giá khuyến mãi và tồn kho (`HomeServlet`, `SearchServlet`, `ProductDetailServlet`).
- **Giỏ hàng & Đặt hàng**: Thêm/cập nhật/xóa sản phẩm trong giỏ, áp dụng voucher, đặt hàng và theo dõi/hủy đơn (`CartServlet`, `OrderServlet`).
- **Đánh giá sản phẩm**: Xem điểm trung bình và gửi đánh giá sao + bình luận (`ReviewServlet`).
- **Thành viên & Ưu đãi**: Đăng ký, đăng nhập, tích điểm thành viên và đổi voucher (`WIN20K`, `WIN50K`, `WIN100K`) tại `OfferServlet`.
- **Chatbot AI (Google Gemini)**: Hỗ trợ tư vấn mua sắm qua `ChatbotServlet` & `GeminiAIService` (có thể cấu hình key trực tiếp trong khung chat bằng lệnh `/setkey <API_KEY>`).

### Quản trị viên (Admin)
- **Dashboard thống kê**: Doanh thu, số lượng đơn hàng theo trạng thái, sản phẩm sắp hết hàng, biểu đồ doanh thu (`StatsDAO`, `admin-dashboard.jsp`).
- **Quản lý sản phẩm, đơn hàng & thành viên**: Cập nhật trạng thái đơn hàng, quản lý tài khoản thành viên (`AdminOrderServlet`, `AdminMemberServlet`).

## Công nghệ sử dụng

- **Backend**: Java 21, Jakarta EE 11 (`jakarta.jakartaee-api:11.0.0-M1`), Servlet & JSP
- **Frontend**: HTML5, CSS3, JSP
- **Cơ sở dữ liệu**: MySQL / MariaDB (XAMPP), `mysql-connector-java:8.0.33`
- **Build tool**: Maven (`war` packaging)

## Cấu trúc thư mục

```text
CuaHangWinmart/
├── src/main/java/com/winmart/
│   ├── controller/   # Các Servlet xử lý request (Home, Cart, Order, Auth, Chatbot, Admin...)
│   ├── dao/          # Lớp truy xuất dữ liệu JDBC
│   ├── model/        # Các entity/model (Product, Order, User, Review, Voucher...)
│   └── util/         # DBConnection, GeminiAIService, AIExplanationEngine
├── src/main/webapp/  # Trang JSP, CSS (assets/css) và WEB-INF
├── winmart_db.sql    # Toàn bộ schema & dữ liệu mẫu (8 bảng, 587 sản phẩm, 857 đơn hàng)
└── pom.xml           # Cấu hình Maven
```

## Hướng dẫn cài đặt & chạy

1. **Import cơ sở dữ liệu**:
   - Khởi động MySQL/MariaDB (ví dụ qua XAMPP).
   - Mở phpMyAdmin hoặc MySQL CLI và import file `winmart_db.sql`. File đã tự tạo database `winmart_db` và nạp sẵn toàn bộ dữ liệu.
2. **Kiểm tra cấu hình kết nối**:
   - Mặc định trong `src/main/java/com/winmart/util/DBConnection.java`:
     - URL: `jdbc:mysql://localhost:3306/winmart_db?useSSL=false&characterEncoding=UTF-8`
     - User: `root`, Password: `""` (trống).
3. **Build & Chạy dự án**:
   - Mở dự án bằng **NetBeans** (hoặc IDE hỗ trợ Jakarta EE + Maven), chọn **Clean and Build** rồi **Run** trên server (GlassFish / Payara / Tomcat tương thích Jakarta EE).

## Tài khoản mẫu

| Vai trò | Số điện thoại | Mật khẩu |
|---|---|---|
| Admin | `0999999999` | `admin123` |
| Thành viên | `0912345678` | `123456` |
