# 👤 QUẢN LÝ NGƯỜI DÙNG - HƯỚNG DẪN SỬ DỤNG

## ✨ Tính Năng Mới

### 1️⃣ **Danh Sách User (UserList)**
- ✅ Hiển thị tất cả user
- ✅ Phân biệt role: ADMIN (đỏ) vs USER (xanh)
- ✅ Hiển thị ngày tạo
- ✅ 3 nút action:
  - 👁️ **Xem** - Chi tiết user
  - ✏️ **Sửa** - Chỉnh role
  - 🗑️ **Xóa** - Xóa user (có confirm)

---

### 2️⃣ **Chi Tiết User (UserShow)** - 4 TABS

#### 📋 **Tab 1: Thông Tin**
- ID
- Tên đầy đủ
- Email
- Vai trò (chip màu)
- Ngày đăng ký
- Cập nhật lần cuối

#### 📦 **Tab 2: Đơn Hàng**
- Danh sách đơn **THÀNH CÔNG**
- Mã đơn
- Ngày đặt
- Tổng tiền
- Phương thức thanh toán
- Click vào đơn để xem chi tiết

#### ❌ **Tab 3: Đơn Hủy**
- Danh sách đơn **BỊ HỦY**
- Lý do hủy
- Cảnh báo: Không thể khôi phục

#### 📊 **Tab 4: Thống Kê**
- Tổng đơn hàng
- Đơn thành công
- Đơn hủy
- Tổng chi tiêu
- Phân loại khách hàng (VIP/Thường)

---

### 3️⃣ **Xóa User**

#### 🔒 **Bảo vệ:**
- ❌ KHÔNG thể xóa ADMIN
- ⚠️ Confirm dialog với thông tin user
- ✅ Xóa VĨNH VIỄN khỏi SQL

#### 🎯 **Cách dùng:**
1. Click nút **Xóa** (icon thùng rác)
2. Confirm popup hiện:
   ```
   ⚠️ BẠN CHẮC CHẮN MUỐN XÓA?
   
   User: Nguyễn Văn A
   Email: nguyenvana@gmail.com
   
   KHÔNG THỂ HOÀN TÁC!
   ```
3. Click **OK** → Xóa
4. Thông báo: "✅ Đã xóa user thành công!"

---

## 🚀 Cách Sử Dụng

### **Xem Chi Tiết User:**
1. Vào trang **Người dùng**
2. Click **Xem** (icon mắt) hoặc click vào row
3. Xem 4 tabs:
   - Thông tin
   - Đơn hàng
   - Đơn hủy
   - Thống kê

### **Chỉnh Sửa Role:**
1. Click **Sửa** (icon bút)
2. Đổi role: USER ↔ ADMIN
3. Click **Save**

### **Xóa User:**
1. Click **Xóa** (icon thùng rác đỏ)
2. Confirm
3. User bị xóa khỏi database

---

## 📊 Chi Tiết Tabs

### 📋 **Tab Thông Tin**
```
┌─────────────────────────┐
│ ID: 15                  │
│ Tên: Nguyễn Văn A      │
│ Email: a@gmail.com     │
│ Vai trò: [USER]        │ (chip xanh)
│ Ngày đăng ký: ...      │
│ Cập nhật: ...          │
└─────────────────────────┘
```

### 📦 **Tab Đơn Hàng**
```
┌──────────────────────────────────────────┐
│ Mã đơn │ Ngày đặt │ Tổng tiền │ Trạng thái │
├──────────────────────────────────────────┤
│ #123   │ 10/01    │ 250,000đ  │ Thành công │
│ #124   │ 11/01    │ 150,000đ  │ Thành công │
└──────────────────────────────────────────┘

💡 Gợi ý: Click vào đơn hàng để xem chi tiết
```

### ❌ **Tab Đơn Hủy**
```
┌──────────────────────────────────────────────────┐
│ Mã đơn │ Ngày │ Tổng tiền │ Trạng thái │ Lý do  │
├──────────────────────────────────────────────────┤
│ #125   │ 12/01│ 100,000đ  │ Đã hủy    │ Đổi ý │
└──────────────────────────────────────────────────┘

⚠️ Lưu ý: Đơn hàng đã hủy không thể khôi phục
```

### 📊 **Tab Thống Kê**
```
┌────────────────────────────────────────┐
│  15           12          3      2.8tr │
│ Tổng đơn│Thành công│Đơn hủy│ Tổng chi │
└────────────────────────────────────────┘

💡 Khách hàng VIP - Đã chi tiêu trên 1 triệu
```

---

## ⚙️ Backend Requirements

### **UserController.java** cần có:

```java
// DELETE endpoint
@DeleteMapping("/{id}")
public ResponseEntity<?> deleteUser(@PathVariable Long id) {
    userRepository.deleteById(id);
    return ResponseEntity.ok().build();
}
```

### **OrderController.java** cần filter:

```java
// GET /api/orders?userId=123&status=SUCCESS
@GetMapping
public List<Order> getOrders(
    @RequestParam(required = false) Long userId,
    @RequestParam(required = false) String status
) {
    // Filter logic
}
```

---

## 🎨 UI Features

### **Buttons:**
- 👁️ Xem (Xanh) - Luôn enabled
- ✏️ Sửa (Cam) - Luôn enabled  
- 🗑️ Xóa (Đỏ) - Disabled nếu ADMIN

### **Chips:**
- `[ADMIN]` - Đỏ
- `[USER]` - Xanh
- `[Thành công]` - Xanh lá
- `[Đã hủy]` - Đỏ

### **Alerts:**
- Info (xanh) - Gợi ý
- Warning (vàng) - Cảnh báo
- Success (xanh lá) - Thành công
- Error (đỏ) - Lỗi

---

## 🔐 Security

1. ✅ ADMIN không thể bị xóa
2. ✅ Confirm trước khi xóa
3. ✅ Hiển thị thông tin rõ ràng trong confirm
4. ✅ Toast notification sau khi xóa

---

## 🧪 Testing

### **Test Case 1: Xem Chi Tiết**
1. Click "Xem" user #15
2. Verify: Hiển thị 4 tabs
3. Switch tabs → OK

### **Test Case 2: Xóa USER**
1. Click "Xóa" user role USER
2. Confirm popup → OK
3. Verify: User bị xóa, refresh list

### **Test Case 3: Xóa ADMIN (Fail)**
1. Click "Xóa" user role ADMIN
2. Verify: Button disabled hoặc warning

### **Test Case 4: Xem Đơn Hàng**
1. Vào tab "Đơn hàng"
2. Verify: Chỉ hiện đơn SUCCESS
3. Click đơn → Xem chi tiết

### **Test Case 5: Xem Đơn Hủy**
1. Vào tab "Đơn hủy"
2. Verify: Chỉ hiện đơn CANCELLED
3. Verify: Alert warning hiện

---

## 📝 Notes

- Mouse hover trên row → Highlight
- Click row → Mở trang Show
- Stats hiện mock data (cần integrate API)
- ReferenceManyField auto fetch orders theo userId

---

**Tạo bởi**: Google Gemini AI
**Ngày**: 2026-01-13
**Version**: User Management v2.0 🚀
