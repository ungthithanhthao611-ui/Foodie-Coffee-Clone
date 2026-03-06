package com.example.demo.repository;

import com.example.demo.entity.ChatRoom;
import com.example.demo.entity.ChatMessage;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@Repository
public class ChatRepository {

    private final DataSource dataSource;

    public ChatRepository(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    // ============ CHAT ROOMS ============

    public ChatRoom createOrGetRoom(Long userId, Long productId, String productName, String productPhoto,
            Double productPrice) {
        String selectSql = "SELECT * FROM chat_rooms WHERE user_id = ? AND product_id = ?";

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(selectSql)) {

            ps.setLong(1, userId);
            ps.setLong(2, productId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRoom(rs);
                }
            }
        } catch (Exception e) {
            throw new RuntimeException("Error finding room: " + e.getMessage());
        }

        // Room doesn't exist, create new
        String insertSql = """
                    INSERT INTO chat_rooms
                    (user_id, product_id, product_name, product_photo, product_price, last_message, unread_count)
                    VALUES (?, ?, ?, ?, ?, 'Bắt đầu trò chuyện', 0)
                """;

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setLong(1, userId);
            ps.setLong(2, productId);
            ps.setString(3, productName);
            ps.setString(4, productPhoto);
            ps.setDouble(5, productPrice);

            ps.executeUpdate();

            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    ChatRoom room = new ChatRoom();
                    room.setId(rs.getLong(1));
                    room.setUserId(userId);
                    room.setProductId(productId);
                    room.setProductName(productName);
                    room.setProductPhoto(productPhoto);
                    room.setProductPrice(productPrice);
                    return room;
                }
            }
        } catch (Exception e) {
            throw new RuntimeException("Error creating room: " + e.getMessage());
        }

        return null;
    }

    public List<ChatRoom> getAllRooms() {
        String sql = "SELECT * FROM chat_rooms ORDER BY last_message_time DESC";
        List<ChatRoom> rooms = new ArrayList<>();

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                rooms.add(mapRoom(rs));
            }
        } catch (Exception e) {
            throw new RuntimeException("Error fetching rooms: " + e.getMessage());
        }

        return rooms;
    }

    public ChatRoom getRoomById(Long roomId) {
        String sql = "SELECT * FROM chat_rooms WHERE id = ?";

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setLong(1, roomId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRoom(rs);
                }
            }
        } catch (Exception e) {
            throw new RuntimeException("Error fetching room: " + e.getMessage());
        }

        return null;
    }

    public void updateLastMessage(Long roomId, String message, String senderType) {
        String sql = """
                    UPDATE chat_rooms
                    SET last_message = ?,
                        last_message_time = NOW(),
                        unread_count = ?
                    WHERE id = ?
                """;

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, message);
            ps.setInt(2, senderType.equals("customer") ? 1 : 0);
            ps.setLong(3, roomId);

            ps.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException("Error updating room: " + e.getMessage());
        }
    }

    public void markAsRead(Long roomId) {
        String sql = "UPDATE chat_rooms SET unread_count = 0 WHERE id = ?";

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setLong(1, roomId);
            ps.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException("Error marking read: " + e.getMessage());
        }
    }

    // ============ MESSAGES ============

    public ChatMessage sendMessage(Long roomId, Long senderId, String senderType, String text, Boolean isProductCard) {
        String sql = """
                    INSERT INTO chat_messages
                    (room_id, sender_id, sender_type, message_text, is_product_card)
                    VALUES (?, ?, ?, ?, ?)
                """;

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setLong(1, roomId);
            ps.setLong(2, senderId);
            ps.setString(3, senderType);
            ps.setString(4, text);
            ps.setBoolean(5, isProductCard);

            ps.executeUpdate();

            // Update room's last message
            updateLastMessage(roomId, text, senderType);

            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    ChatMessage msg = new ChatMessage();
                    msg.setId(rs.getLong(1));
                    msg.setRoomId(roomId);
                    msg.setSenderId(senderId);
                    msg.setSenderType(senderType);
                    msg.setMessageText(text);
                    msg.setIsProductCard(isProductCard);
                    return msg;
                }
            }
        } catch (Exception e) {
            throw new RuntimeException("Error sending message: " + e.getMessage());
        }

        return null;
    }

    public List<ChatMessage> getMessages(Long roomId) {
        String sql = "SELECT * FROM chat_messages WHERE room_id = ? ORDER BY created_at ASC";
        List<ChatMessage> messages = new ArrayList<>();

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setLong(1, roomId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    messages.add(mapMessage(rs));
                }
            }
        } catch (Exception e) {
            throw new RuntimeException("Error fetching messages: " + e.getMessage());
        }

        return messages;
    }

    // ============ MAPPERS ============

    private ChatRoom mapRoom(ResultSet rs) throws SQLException {
        ChatRoom room = new ChatRoom();
        room.setId(rs.getLong("id"));
        room.setUserId(rs.getLong("user_id"));
        room.setProductId(rs.getLong("product_id"));
        room.setProductName(rs.getString("product_name"));
        room.setProductPhoto(rs.getString("product_photo"));
        room.setProductPrice(rs.getDouble("product_price"));
        room.setLastMessage(rs.getString("last_message"));
        room.setLastMessageTime(rs.getTimestamp("last_message_time").toLocalDateTime());
        room.setUnreadCount(rs.getInt("unread_count"));
        room.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        return room;
    }

    private ChatMessage mapMessage(ResultSet rs) throws SQLException {
        ChatMessage msg = new ChatMessage();
        msg.setId(rs.getLong("id"));
        msg.setRoomId(rs.getLong("room_id"));
        msg.setSenderId(rs.getLong("sender_id"));
        msg.setSenderType(rs.getString("sender_type"));
        msg.setMessageText(rs.getString("message_text"));
        msg.setIsProductCard(rs.getBoolean("is_product_card"));
        msg.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        return msg;
    }
}
