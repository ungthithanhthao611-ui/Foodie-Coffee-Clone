package com.example.demo.controller;

import com.example.demo.entity.UserCollection;
import com.example.demo.repository.UserCollectionRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/collections")
@CrossOrigin(origins = "*")
public class CollectionController {

    private final UserCollectionRepository collectionRepository;

    public CollectionController(UserCollectionRepository collectionRepository) {
        this.collectionRepository = collectionRepository;
    }

    // Lấy danh sách mảnh ghép của user
    @GetMapping("/{userId}")
    public ResponseEntity<?> getUserCollection(@PathVariable Long userId) {
        List<UserCollection> list = collectionRepository.findByUserId(userId);
        List<String> codes = list.stream().map(UserCollection::getItemCode).collect(Collectors.toList());
        return ResponseEntity.ok(codes);
    }

    // Thêm mảnh ghép mới (khi mở hộp)
    @PostMapping("/add")
    public ResponseEntity<?> addPiece(@RequestBody Map<String, Object> body) {
        try {
            Long userId = Long.parseLong(body.get("userId").toString());
            String itemCode = body.get("itemCode").toString();

            // Kiểm tra trùng nếu cần (nhưng game có thể cho trùng để khó hơn, ở đây ta cho
            // phép trùng hoặc không tùy logic)
            // Logic: Mảnh ghép thì không cần trùng, ai có rồi thì thôi. Voucher thì có thể
            // nhiều.
            // Để đơn giản: Nếu là Mảnh ghép iPhone -> Check exists.

            boolean isUniqueItem = itemCode.startsWith("IPHONE_PIECE");

            if (isUniqueItem && collectionRepository.existsByUserIdAndItemCode(userId, itemCode)) {
                return ResponseEntity.ok(Map.of("success", true, "message", "Đã có mảnh này rồi"));
            }

            UserCollection newItem = new UserCollection(userId, itemCode);
            collectionRepository.save(newItem);

            return ResponseEntity.ok(Map.of("success", true, "message", "Đã thêm vào bộ sưu tập"));

        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("success", false, "message", e.getMessage()));
        }
    }
}
