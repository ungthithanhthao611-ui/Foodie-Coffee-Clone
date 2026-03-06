package com.example.demo.controller;

import com.example.demo.entity.ChatRoom;
import com.example.demo.entity.ChatMessage;
import com.example.demo.repository.ChatRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/chat")
@CrossOrigin(origins = "*")
public class ChatController {

    @Autowired
    private ChatRepository chatRepository;

    /**
     * Create or get chat room
     * POST /api/chat/rooms
     */
    @PostMapping("/rooms")
    public ResponseEntity<?> createRoom(@RequestBody Map<String, Object> body) {
        try {
            System.out.println("=== CREATE ROOM REQUEST ===");
            System.out.println("Body: " + body);

            Long userId = Long.valueOf(body.get("userId").toString());
            Long productId = Long.valueOf(body.get("productId").toString());
            String productName = body.get("productName").toString();
            String productPhoto = body.get("productPhoto").toString();
            Double productPrice = Double.valueOf(body.get("productPrice").toString());

            System.out.println("Parsed params - userId: " + userId + ", productId: " + productId);

            ChatRoom room = chatRepository.createOrGetRoom(
                    userId, productId, productName, productPhoto, productPrice);

            System.out.println("Room created/retrieved: " + room.getId());

            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("room", room);

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            System.err.println("❌ ERROR in createRoom: " + e.getMessage());
            e.printStackTrace();

            Map<String, Object> error = new HashMap<>();
            error.put("success", false);
            error.put("message", e.getMessage());
            return ResponseEntity.ok(error);
        }
    }

    /**
     * Get all chat rooms (for admin)
     * GET /api/chat/rooms
     */
    @GetMapping("/rooms")
    public ResponseEntity<?> getAllRooms() {
        try {
            List<ChatRoom> rooms = chatRepository.getAllRooms();

            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("rooms", rooms);

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("success", false);
            error.put("message", e.getMessage());
            return ResponseEntity.ok(error);
        }
    }

    /**
     * Get room by ID
     * GET /api/chat/rooms/{roomId}
     */
    @GetMapping("/rooms/{roomId}")
    public ResponseEntity<?> getRoom(@PathVariable Long roomId) {
        try {
            ChatRoom room = chatRepository.getRoomById(roomId);

            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("room", room);

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("success", false);
            error.put("message", e.getMessage());
            return ResponseEntity.ok(error);
        }
    }

    /**
     * Send message
     * POST /api/chat/messages
     */
    @PostMapping("/messages")
    public ResponseEntity<?> sendMessage(@RequestBody Map<String, Object> body) {
        try {
            Long roomId = Long.valueOf(body.get("roomId").toString());
            Long senderId = Long.valueOf(body.get("senderId").toString());
            String senderType = body.get("senderType").toString();
            String text = body.get("text").toString();
            Boolean isProductCard = body.containsKey("isProductCard")
                    ? Boolean.valueOf(body.get("isProductCard").toString())
                    : false;

            ChatMessage message = chatRepository.sendMessage(
                    roomId, senderId, senderType, text, isProductCard);

            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", message);

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("success", false);
            error.put("message", e.getMessage());
            return ResponseEntity.ok(error);
        }
    }

    /**
     * Get messages in a room
     * GET /api/chat/rooms/{roomId}/messages
     */
    @GetMapping("/rooms/{roomId}/messages")
    public ResponseEntity<?> getMessages(@PathVariable Long roomId) {
        try {
            List<ChatMessage> messages = chatRepository.getMessages(roomId);

            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("messages", messages);

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("success", false);
            error.put("message", e.getMessage());
            return ResponseEntity.ok(error);
        }
    }

    /**
     * Mark room as read (admin)
     * PUT /api/chat/rooms/{roomId}/read
     */
    @PutMapping("/rooms/{roomId}/read")
    public ResponseEntity<?> markAsRead(@PathVariable Long roomId) {
        try {
            chatRepository.markAsRead(roomId);

            Map<String, Object> response = new HashMap<>();
            response.put("success", true);

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("success", false);
            error.put("message", e.getMessage());
            return ResponseEntity.ok(error);
        }
    }
}
