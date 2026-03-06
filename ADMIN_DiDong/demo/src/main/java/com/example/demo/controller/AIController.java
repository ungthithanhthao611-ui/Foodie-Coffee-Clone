package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import com.example.demo.repository.ProductRepository;
import com.example.demo.entity.Product;

import java.util.*;

@RestController
@RequestMapping("/api/ai")
@CrossOrigin(origins = "*")
public class AIController {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private com.example.demo.repository.AISearchHistoryRepository aiHistoryRepo;

    @Autowired
    private com.fasterxml.jackson.databind.ObjectMapper objectMapper;

    /**
     * Chat endpoint - Gợi ý sản phẩm theo mood
     * POST /api/ai/chat
     * Body: { mood }
     */
    @PostMapping("/chat")
    public ResponseEntity<?> chat(@RequestBody Map<String, String> body) {
        try {
            String mood = body.get("mood");

            // Get mood response
            Map<String, Object> response = getMoodResponse(mood);

            // Log to Database (Bonus Point Requirement: Add data to DB)
            try {
                com.example.demo.entity.AISearchHistory history = new com.example.demo.entity.AISearchHistory();
                history.setMood(mood);
                history.setSearchTime(java.time.LocalDateTime.now());
                history.setSuggestedProducts(objectMapper.writeValueAsString(response.get("products")));
                aiHistoryRepo.save(history);
            } catch (Exception e) {
                System.out.println("⚠️ Could not save AI history: " + e.getMessage());
            }

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("success", false);
            error.put("message", "Lỗi: " + e.getMessage());
            return ResponseEntity.ok(error);
        }
    }

    private Map<String, Object> getMoodResponse(String mood) throws Exception {
        Map<String, Object> result = new HashMap<>();

        // Fetch all products
        List<Product> allProducts = productRepository.findActive(null);

        String message = "";
        List<Map<String, Object>> suggestedProducts = new ArrayList<>();

        switch (mood) {
            case "tired": // Mệt mỏi
                message = "Mệt mỏi rồi hả? Hãy nghỉ ngơi với món ngọt thư giãn nhé! 😴💙\n\nGợi ý cho bạn:";
                suggestedProducts = findProducts(allProducts, Arrays.asList("Bánh Việt Quốc", "Bạc Xỉu"));
                break;

            case "excited": // Hào hứng
                message = "Wow! Hào hứng quá! Cùng bạn bè thưởng thức combo vui vẻ nào! 🤩🎉\n\nCombo cho nhóm bạn:";
                suggestedProducts = findProducts(allProducts, Arrays.asList("Combo", "Bánh", "Trà"));
                break;

            case "focus": // Cần tập trung
                message = "Cần tập trung cao độ? Đây là năng lượng cho bạn! 🧠⚡\n\nGợi ý:";
                suggestedProducts = findProducts(allProducts, Arrays.asList("Bạc Xỉu", "Bánh Sôcôla", "Socola"));
                break;

            case "sad": // Đang buồn
                message = "Đừng buồn nữa! Món ngọt sẽ làm bạn vui hơn đấy! ☹️💛\n\nMón an ủi tâm hồn:";
                suggestedProducts = findProducts(allProducts,
                        Arrays.asList("Bánh Xoài", "Trà Ổi", "Trà Đào", "Bánh Việt Quốc"));
                break;

            default:
                message = "Xin chào! Hãy chọn tâm trạng của bạn để nhận gợi ý nhé! 😊";
        }

        result.put("message", message);
        result.put("products", suggestedProducts);
        result.put("success", true);

        return result;
    }

    private List<Map<String, Object>> findProducts(List<Product> allProducts, List<String> keywords) {
        List<Map<String, Object>> results = new ArrayList<>();

        for (Product product : allProducts) {
            for (String keyword : keywords) {
                if (product.getTitle().toLowerCase().contains(keyword.toLowerCase())) {
                    Map<String, Object> p = new HashMap<>();
                    p.put("id", product.getId());
                    p.put("title", product.getTitle());
                    p.put("price", product.getPrice());
                    p.put("photo", product.getPhoto());
                    p.put("description", product.getDescription());

                    // Avoid duplicates
                    boolean exists = results.stream().anyMatch(r -> r.get("id").equals(product.getId()));
                    if (!exists) {
                        results.add(p);
                    }
                    break;
                }
            }
        }

        // Limit to 4 products
        if (results.size() > 4) {
            results = results.subList(0, 4);
        }

        return results;
    }
}
