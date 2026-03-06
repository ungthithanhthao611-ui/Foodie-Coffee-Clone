package com.example.demo.controller;

import com.example.demo.dto.MomoResponse;
import com.example.demo.dto.payment.MomoCreateRequest;
import com.example.demo.service.MomoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/payment/momo")
@CrossOrigin(origins = "*")
public class MomoController {

    @Autowired
    private MomoService momoService;

    @PostMapping
    public ResponseEntity<?> createPayment(@RequestBody MomoCreateRequest request) {
        try {
            // Validate input
            if (request.getAmount() <= 0) {
                return ResponseEntity.badRequest().body("Amount must be greater than 0");
            }
            if (request.getOrderId() == null || request.getOrderId().isEmpty()) {
                return ResponseEntity.badRequest().body("OrderId is required");
            }

            // Call MoMo service
            MomoResponse response = momoService.createPayment(
                    request.getAmount(),
                    request.getOrderId(),
                    request.getOrderInfo() != null ? request.getOrderInfo()
                            : "Thanh toan don hang " + request.getOrderId());

            if (response != null && response.getResultCode() == 0) {
                return ResponseEntity.ok(response);
            } else {
                return ResponseEntity.status(500).body(response);
            }
        } catch (Exception e) {
            return ResponseEntity.status(500).body("Error creating MoMo payment: " + e.getMessage());
        }
    }

    @PostMapping("/ipn")
    public ResponseEntity<?> ipn(@RequestBody Object data) {
        // Handle IPN from MoMo (Update order status here)
        System.out.println("Received IPN from MoMo: " + data);
        return ResponseEntity.noContent().build();
    }
}
