# Tea & Bakery Mobile App

## 1. Giới thiệu dự án

**Tea & Bakery Mobile App** là ứng dụng di động hỗ trợ người dùng đặt mua trà, bánh ngọt và các sản phẩm ăn uống trực tuyến, với cách hoạt động tương tự các ứng dụng đặt món hiện đại như ShopeeFood.

Ứng dụng được xây dựng nhằm mang đến trải nghiệm mua sắm nhanh, tiện lợi và thân thiện trên nền tảng mobile. Người dùng có thể tìm kiếm sản phẩm, xem chi tiết món, thêm vào giỏ hàng, thanh toán online, chat với cửa hàng và theo dõi trạng thái đơn hàng ngay trên ứng dụng.

Ngoài các chức năng thương mại điện tử cơ bản, hệ thống còn tích hợp thêm các tính năng nâng cao như:

- Tìm kiếm sản phẩm bằng hình ảnh
- Chat hỗ trợ với cửa hàng
- Thanh toán online
- Mini game nhận voucher khuyến mãi
- Theo dõi đơn hàng theo trạng thái

---

## 2. Mục tiêu dự án

Dự án được xây dựng để mô phỏng một ứng dụng bán hàng mobile thực tế trong lĩnh vực đồ uống và bánh ngọt.

Mục tiêu chính:

- Hỗ trợ người dùng đặt mua trà, bánh ngọt và đồ ăn vặt trực tuyến
- Tạo trải nghiệm tương tự app giao đồ ăn hiện đại
- Tích hợp thanh toán online thuận tiện
- Tăng tương tác giữa người dùng và cửa hàng bằng chức năng chat
- Ứng dụng tìm kiếm sản phẩm bằng hình ảnh để nâng cao trải nghiệm
- Tăng sự hấp dẫn của ứng dụng bằng game nhận voucher

---

## 3. Công nghệ sử dụng

### Backend
- **Spring Boot**
- Xây dựng RESTful API
- Xử lý nghiệp vụ:
  - xác thực người dùng
  - quản lý sản phẩm
  - giỏ hàng
  - đơn hàng
  - thanh toán
  - chat
  - voucher
  - game / phần thưởng

### Frontend
- **Demo2** là thư mục chứa phần Frontend của ứng dụng mobile
- Giao diện người dùng
- Hiển thị dữ liệu sản phẩm, danh mục, giỏ hàng, đơn hàng
- Tương tác với Backend API

### Cơ sở dữ liệu
- MySQL / PostgreSQL

---

## 4. Chức năng chính của hệ thống

### 4.1. Tài khoản người dùng
- Đăng ký tài khoản
- Đăng nhập / đăng xuất
- Quên mật khẩu
- Cập nhật hồ sơ cá nhân
- Quản lý địa chỉ giao hàng

### 4.2. Danh mục sản phẩm
Hệ thống hỗ trợ nhiều nhóm sản phẩm như:

- Trà sữa
- Trà trái cây
- Bánh ngọt
- Bánh kem
- Đồ ăn vặt
- Combo ưu đãi

### 4.3. Quản lý sản phẩm
- Hiển thị danh sách sản phẩm
- Xem chi tiết sản phẩm
- Hiển thị giá, mô tả, hình ảnh
- Chọn số lượng
- Xem sản phẩm nổi bật, bán chạy, khuyến mãi

### 4.4. Tìm kiếm sản phẩm
- Tìm kiếm theo tên
- Tìm kiếm theo danh mục
- Tìm kiếm theo mức giá
- **Tìm kiếm sản phẩm bằng hình ảnh**
  - Người dùng tải ảnh lên
  - Hệ thống phân tích ảnh
  - Gợi ý các sản phẩm phù hợp hoặc tương tự

### 4.5. Giỏ hàng
- Thêm sản phẩm vào giỏ hàng
- Cập nhật số lượng
- Xóa sản phẩm khỏi giỏ hàng
- Tính tổng tiền đơn hàng

### 4.6. Đặt hàng
- Nhập địa chỉ giao hàng
- Chọn phương thức giao hàng
- Chọn phương thức thanh toán
- Xác nhận đơn hàng

### 4.7. Thanh toán online
- Thanh toán khi nhận hàng (COD)
- Chuyển khoản ngân hàng
- Thanh toán online qua cổng thanh toán

### 4.8. Chat với cửa hàng
- Gửi tin nhắn cho shop
- Hỏi thông tin sản phẩm
- Tư vấn món phù hợp
- Hỗ trợ đơn hàng
- Giải đáp khuyến mãi

### 4.9. Theo dõi đơn hàng
- Xem danh sách đơn hàng
- Xem chi tiết từng đơn
- Theo dõi trạng thái:
  - Chờ xác nhận
  - Đang chuẩn bị
  - Đang giao
  - Đã giao
  - Đã hủy

### 4.10. Voucher và khuyến mãi
- Nhận voucher giảm giá
- Áp dụng voucher khi thanh toán
- Hiển thị chương trình khuyến mãi hiện có

### 4.11. Mini game nhận voucher
- Người dùng tham gia mini game trong app
- Nhận phần thưởng là voucher hoặc ưu đãi
- Tăng trải nghiệm tương tác và giữ chân người dùng

### 4.12. Quản trị hệ thống
Admin có thể:

- Quản lý sản phẩm
- Quản lý danh mục
- Quản lý đơn hàng
- Quản lý khách hàng
- Quản lý chat
- Quản lý voucher
- Quản lý nội dung khuyến mãi
- Theo dõi doanh thu và thống kê

---

## 5. Luồng hoạt động chính của ứng dụng

### Bước 1: Người dùng truy cập ứng dụng
- Đăng ký hoặc đăng nhập
- Xem danh mục và sản phẩm nổi bật

### Bước 2: Tìm kiếm sản phẩm
- Tìm theo tên
- Tìm theo danh mục
- Tìm bằng hình ảnh

### Bước 3: Xem chi tiết sản phẩm
- Hình ảnh
- Giá
- Mô tả
- Khuyến mãi liên quan

### Bước 4: Thêm vào giỏ hàng
- Chọn số lượng
- Thêm sản phẩm vào giỏ

### Bước 5: Đặt hàng
- Chọn địa chỉ giao hàng
- Chọn phương thức thanh toán
- Áp dụng voucher

### Bước 6: Thanh toán
- Thanh toán online hoặc COD
- Hệ thống ghi nhận trạng thái thanh toán

### Bước 7: Theo dõi đơn hàng
- Người dùng xem tiến trình xử lý đơn
- Nhận cập nhật trạng thái đơn hàng

### Bước 8: Tương tác thêm với ứng dụng
- Chat với shop
- Chơi mini game nhận voucher
- Sử dụng voucher cho đơn hàng tiếp theo

---

## 6. Cấu trúc thư mục dự án

```bash
.
├── ADMIN_DiDong/        # Backend Spring Boot
├── Demo2/               # Frontend mobile app
├── README.md
└── .gitignore