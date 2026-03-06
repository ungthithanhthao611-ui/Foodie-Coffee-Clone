package com.example.demo.controller;

import com.example.demo.dto.cart.CancelOrderRequest;
import com.example.demo.dto.cart.CheckoutRequest;
import com.example.demo.entity.Order;
import com.example.demo.repository.OrderRepository;
import com.example.demo.service.OrderService;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Collections;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/orders")
@CrossOrigin(origins = { "http://localhost:5173", "http://localhost:8081" }, exposedHeaders = { "Content-Range" })
public class OrderController {

    private final OrderService orderService;
    private final ObjectMapper objectMapper;

    public OrderController(OrderService orderService, ObjectMapper objectMapper) {
        this.orderService = orderService;
        this.objectMapper = objectMapper;
    }

    // 1. CHECKOUT
    @PostMapping("/checkout")
    public ResponseEntity<?> checkout(@RequestBody CheckoutRequest request) {
        Long orderId = orderService.checkout(request);
        return ResponseEntity.ok(Map.of(
                "success", true,
                "orderId", orderId,
                "message", "ORDER_SUCCESS"));
    }

    /**
     * 2. ADMIN: React-Admin List + ReferenceManyField sẽ gọi:
     * GET
     * /api/orders?filter={"userId":16,"status":"CONFIRMED"}&range=[0,24]&sort=["id","DESC"]
     *
     * => Backend phải parse filter (JSON string) mới đúng.
     */
    @GetMapping
    public ResponseEntity<List<Order>> getAllOrders(
            // React-admin params
            @RequestParam(value = "filter", required = false) String filterJson,
            @RequestParam(value = "range", required = false) String rangeJson,
            @RequestParam(value = "sort", required = false) String sortJson,

            // fallback: nếu bạn muốn vẫn hỗ trợ query kiểu cũ ?userId=..&status=..
            @RequestParam(value = "userId", required = false) Long userId,
            @RequestParam(value = "status", required = false) String status) {
        // ✅ 1) Parse filter JSON của React-admin
        if (filterJson != null && !filterJson.isBlank()) {
            try {
                Map<String, Object> filter = objectMapper.readValue(
                        filterJson, new TypeReference<Map<String, Object>>() {
                        });

                // React-admin target="user_id" hoặc "userId"
                if (userId == null) {
                    Object userIdObj = filter.get("user_id");
                    if (userIdObj == null)
                        userIdObj = filter.get("userId");
                    if (userIdObj != null) {
                        userId = ((Number) userIdObj).longValue();
                    }
                }

                // status có thể là "status" hoặc "orderStatus"
                if (status == null) {
                    Object s = filter.get("status");
                    if (s == null)
                        s = filter.get("orderStatus");
                    if (s != null)
                        status = String.valueOf(s);
                }

            } catch (Exception e) {
                // nếu parse lỗi thì cứ coi như không có filter
                e.printStackTrace();
            }
        }

        // ✅ 2) Lấy data theo filter (tối thiểu đúng userId/status)
        List<Order> orders;
        if (userId != null && status != null) {
            orders = orderService.getOrdersByUserAndStatus(userId, status);
        } else if (userId != null) {
            orders = orderService.getOrdersByUser(userId, null);
        } else if (status != null) {
            orders = orderService.getOrdersByStatus(status);
        } else {
            orders = orderService.getAllOrders();
        }

        // ✅ 3) Range (pagination) - React-admin cần Content-Range
        // Nếu bạn chưa làm phân trang DB thì mình cắt list theo range để React-admin
        // khỏi lỗi.
        int total = orders.size();
        int from = 0;
        int to = Math.max(0, total - 1);

        if (rangeJson != null && !rangeJson.isBlank()) {
            try {
                List<Integer> range = objectMapper.readValue(rangeJson, new TypeReference<List<Integer>>() {
                });
                if (range.size() == 2) {
                    from = Math.max(0, range.get(0));
                    to = Math.min(total - 1, range.get(1));
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        List<Order> page;
        if (total == 0 || from > to) {
            page = Collections.emptyList();
        } else {
            page = orders.subList(from, to + 1);
        }

        HttpHeaders headers = new HttpHeaders();
        headers.add("Content-Range", "orders " + from + "-" + to + "/" + total);
        headers.add("Access-Control-Expose-Headers", "Content-Range");
        return ResponseEntity.ok().headers(headers).body(page);
    }

    // 3. Lấy chi tiết 1 đơn hàng (React Admin Show/Edit)
    @GetMapping("/{id}")
    public Order getOrderById(@PathVariable Long id) {
        return orderService.getById(id);
    }

    // 4. ADMIN: Cập nhật trạng thái (React Admin gọi PUT /{id})
    @PutMapping("/{id}")
    public Order updateOrder(@PathVariable Long id, @RequestBody Order order) {
        orderService.updateOrderStatus(id, order.getOrderStatus());
        return order;
    }

    // API phụ (nếu cần)
    @PutMapping("/{id}/status")
    public void updateStatus(@PathVariable Long id, @RequestParam String status) {
        orderService.updateOrderStatus(id, status);
    }

    // 5. ADMIN & CLIENT: Lấy chi tiết sản phẩm
    @GetMapping("/{id}/items")
    public List<OrderRepository.OrderItemDetail> getOrderItems(@PathVariable Long id) {
        return orderService.getOrderItems(id);
    }

    // 6. CLIENT: Lấy đơn theo user
    @GetMapping("/user/{userId}")
    public List<Order> getOrdersByUser(
            @PathVariable Long userId,
            @RequestParam(required = false) String status) {
        return orderService.getOrdersByUser(userId, status);
    }

    // 7. CLIENT: Hủy đơn
    @PostMapping("/{id}/cancel")
    public ResponseEntity<String> cancelOrder(@PathVariable Long id, @RequestBody CancelOrderRequest request) {
        orderService.cancelOrder(id, request.getReason());
        return ResponseEntity.ok("ORDER_CANCELLED");
    }
}
