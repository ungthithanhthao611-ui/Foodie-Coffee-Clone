package com.example.demo.controller;

import com.example.demo.entity.UserAddress;
import com.example.demo.repository.UserAddressRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/addresses")
@CrossOrigin(origins = { "http://localhost:5173", "http://localhost:8081" })
public class UserAddressController {

    private final UserAddressRepository addressRepository;

    public UserAddressController(UserAddressRepository addressRepository) {
        this.addressRepository = addressRepository;
    }

    // 1. Lấy tất cả địa chỉ của user
    @GetMapping("/user/{userId}")
    public List<UserAddress> getAddressesByUser(@PathVariable Long userId) {
        return addressRepository.findByUserIdOrderByIsDefaultDescCreatedAtDesc(userId);
    }

    // 2. Lấy địa chỉ mặc định của user
    @GetMapping("/user/{userId}/default")
    public ResponseEntity<?> getDefaultAddress(@PathVariable Long userId) {
        return addressRepository.findByUserIdAndIsDefaultTrue(userId)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    // 3. Thêm địa chỉ mới
    @PostMapping
    @Transactional
    public ResponseEntity<?> createAddress(@RequestBody UserAddress address) {
        // Nếu là địa chỉ đầu tiên hoặc được set làm mặc định
        if (address.getIsDefault() == null) {
            address.setIsDefault(false);
        }

        // Nếu user chưa có địa chỉ nào, set địa chỉ này làm mặc định
        long count = addressRepository.countByUserId(address.getUserId());
        if (count == 0) {
            address.setIsDefault(true);
        }

        // Nếu đang set làm mặc định, bỏ mặc định của các địa chỉ khác
        if (Boolean.TRUE.equals(address.getIsDefault())) {
            addressRepository.clearDefaultAddress(address.getUserId());
        }

        // Tạo full address
        String fullAddress = String.format("%s, %s, %s, %s",
                address.getAddressDetail() != null ? address.getAddressDetail() : "",
                address.getWard() != null ? address.getWard() : "",
                address.getDistrict() != null ? address.getDistrict() : "",
                address.getCity() != null ? address.getCity() : "");
        address.setFullAddress(fullAddress);

        UserAddress saved = addressRepository.save(address);
        return ResponseEntity.ok(Map.of(
                "success", true,
                "message", "Thêm địa chỉ thành công",
                "address", saved));
    }

    // 4. Cập nhật địa chỉ
    @PutMapping("/{id}")
    @Transactional
    public ResponseEntity<?> updateAddress(@PathVariable Long id, @RequestBody UserAddress address) {
        return addressRepository.findById(id)
                .map(existing -> {
                    // Kiểm tra xem user có quyền sửa không
                    if (!existing.getUserId().equals(address.getUserId())) {
                        return ResponseEntity.badRequest().body(Map.of(
                                "success", false,
                                "message", "Không có quyền sửa địa chỉ này"));
                    }

                    // Nếu đang set làm mặc định, bỏ mặc định của các địa chỉ khác
                    if (Boolean.TRUE.equals(address.getIsDefault()) && !Boolean.TRUE.equals(existing.getIsDefault())) {
                        addressRepository.clearDefaultAddress(address.getUserId());
                    }

                    existing.setRecipientName(address.getRecipientName());
                    existing.setPhone(address.getPhone());
                    existing.setAddressDetail(address.getAddressDetail());
                    existing.setWard(address.getWard());
                    existing.setDistrict(address.getDistrict());
                    existing.setCity(address.getCity());
                    existing.setAddressType(address.getAddressType());
                    existing.setIsDefault(address.getIsDefault());

                    // Cập nhật full address
                    String fullAddress = String.format("%s, %s, %s, %s",
                            address.getAddressDetail() != null ? address.getAddressDetail() : "",
                            address.getWard() != null ? address.getWard() : "",
                            address.getDistrict() != null ? address.getDistrict() : "",
                            address.getCity() != null ? address.getCity() : "");
                    existing.setFullAddress(fullAddress);

                    UserAddress updated = addressRepository.save(existing);
                    return ResponseEntity.ok(Map.of(
                            "success", true,
                            "message", "Cập nhật địa chỉ thành công",
                            "address", updated));
                })
                .orElse(ResponseEntity.notFound().build());
    }

    // 5. Xóa địa chỉ
    @DeleteMapping("/{id}")
    @Transactional
    public ResponseEntity<?> deleteAddress(@PathVariable Long id, @RequestParam Long userId) {
        return addressRepository.findById(id)
                .map(address -> {
                    if (!address.getUserId().equals(userId)) {
                        return ResponseEntity.badRequest().body(Map.of(
                                "success", false,
                                "message", "Không có quyền xóa địa chỉ này"));
                    }

                    addressRepository.delete(address);

                    // Nếu xóa địa chỉ mặc định, set địa chỉ đầu tiên còn lại làm mặc định
                    if (Boolean.TRUE.equals(address.getIsDefault())) {
                        List<UserAddress> remaining = addressRepository
                                .findByUserIdOrderByIsDefaultDescCreatedAtDesc(userId);
                        if (!remaining.isEmpty()) {
                            UserAddress newDefault = remaining.get(0);
                            newDefault.setIsDefault(true);
                            addressRepository.save(newDefault);
                        }
                    }

                    return ResponseEntity.ok(Map.of(
                            "success", true,
                            "message", "Xóa địa chỉ thành công"));
                })
                .orElse(ResponseEntity.notFound().build());
    }

    // 6. Set địa chỉ mặc định
    @PutMapping("/{id}/set-default")
    @Transactional
    public ResponseEntity<?> setDefaultAddress(@PathVariable Long id, @RequestParam Long userId) {
        return addressRepository.findById(id)
                .map(address -> {
                    if (!address.getUserId().equals(userId)) {
                        return ResponseEntity.badRequest().body(Map.of(
                                "success", false,
                                "message", "Không có quyền thay đổi địa chỉ này"));
                    }

                    // Bỏ mặc định của các địa chỉ khác
                    addressRepository.clearDefaultAddress(userId);

                    // Set địa chỉ này làm mặc định
                    address.setIsDefault(true);
                    addressRepository.save(address);

                    return ResponseEntity.ok(Map.of(
                            "success", true,
                            "message", "Đã đặt làm địa chỉ mặc định"));
                })
                .orElse(ResponseEntity.notFound().build());
    }
}
