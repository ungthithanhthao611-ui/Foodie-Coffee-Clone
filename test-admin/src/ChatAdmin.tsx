import React, { useState, useEffect, useRef } from 'react';
import './ChatAdmin.css';

const API_BASE = 'http://localhost:8080/api';

interface ChatRoom {
    id: number;
    userId: number;
    productId: number;
    productName: string;
    productPhoto: string;
    productPrice: number;
    lastMessage: string;
    lastMessageTime: string;
    unreadCount: number;
}

interface ChatMessage {
    id: number;
    roomId: number;
    senderId: number;
    senderType: 'customer' | 'admin';
    messageText: string;
    isProductCard: boolean;
    createdAt: string;
}

export default function ChatAdmin() {
    const [rooms, setRooms] = useState<ChatRoom[]>([]);
    const [selectedRoom, setSelectedRoom] = useState<ChatRoom | null>(null);
    const [messages, setMessages] = useState<ChatMessage[]>([]);
    const [inputText, setInputText] = useState('');
    const [loading, setLoading] = useState(true);
    const messagesEndRef = useRef<HTMLDivElement>(null);
    const pollInterval = useRef<any>(null);

    // Load rooms on mount
    useEffect(() => {
        loadRooms();
        const interval = setInterval(loadRooms, 5000); // Reload every 5s
        return () => clearInterval(interval);
    }, []);

    // Poll messages when room selected
    useEffect(() => {
        if (selectedRoom) {
            loadMessages();
            if (pollInterval.current) clearInterval(pollInterval.current);
            pollInterval.current = setInterval(loadMessages, 2000);
        }
        return () => {
            if (pollInterval.current) clearInterval(pollInterval.current);
        };
    }, [selectedRoom]);

    // Scroll to bottom
    useEffect(() => {
        messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
    }, [messages]);

    const loadRooms = async () => {
        try {
            const res = await fetch(`${API_BASE}/chat/rooms`);
            const data = await res.json();

            if (data.success) {
                setRooms(data.rooms);
            }
        } catch (error) {
            console.error('Error loading rooms:', error);
        } finally {
            setLoading(false);
        }
    };

    const handleSelectRoom = async (room: ChatRoom) => {
        setSelectedRoom(room);

        // Mark as read
        try {
            await fetch(`${API_BASE}/chat/rooms/${room.id}/read`, { method: 'PUT' });
            loadRooms(); // Reload to update unread count
        } catch (error) {
            console.error('Error marking as read:', error);
        }
    };

    const loadMessages = async () => {
        if (!selectedRoom) return;

        try {
            const res = await fetch(`${API_BASE}/chat/rooms/${selectedRoom.id}/messages`);
            const data = await res.json();

            if (data.success) {
                setMessages(data.messages);
            }
        } catch (error) {
            console.error('Error loading messages:', error);
        }
    };

    const handleSend = async () => {
        if (!inputText.trim() || !selectedRoom) return;

        try {
            await fetch(`${API_BASE}/chat/messages`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    roomId: selectedRoom.id,
                    senderId: 1, // Admin ID
                    senderType: 'admin',
                    text: inputText,
                    isProductCard: false,
                }),
            });

            setInputText('');
            loadMessages();
        } catch (error) {
            console.error('Error sending message:', error);
        }
    };

    const formatTime = (dateString: string) => {
        const date = new Date(dateString);
        return date.toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' });
    };

    if (loading) {
        return (
            <div className="loading-container">
                <div className="spinner"></div>
                <p>Đang tải...</p>
            </div>
        );
    }

    return (
        <div className="chat-admin-container">
            {/* Left Sidebar - Rooms List */}
            <div className="rooms-sidebar">
                <div className="rooms-header">
                    <h2>💬 Tin nhắn khách hàng</h2>
                </div>

                <div className="rooms-list">
                    {rooms.length === 0 ? (
                        <div className="empty-rooms">
                            <p>Chưa có tin nhắn nào</p>
                        </div>
                    ) : (
                        rooms.map((room) => (
                            <div
                                key={room.id}
                                className={`room-item ${selectedRoom?.id === room.id ? 'active' : ''}`}
                                onClick={() => handleSelectRoom(room)}
                            >
                                <div className="room-product-name">{room.productName}</div>
                                <div className="room-user-id">Khách #{room.userId}</div>
                                <div className="room-last-message">
                                    {room.lastMessage}
                                    {room.unreadCount > 0 && (
                                        <span className="unread-badge">{room.unreadCount}</span>
                                    )}
                                </div>
                            </div>
                        ))
                    )}
                </div>
            </div>

            {/* Right - Chat Area */}
            <div className="chat-area">
                {selectedRoom ? (
                    <>
                        {/* Chat Header */}
                        <div className="chat-header">
                            <div>
                                <h3>{selectedRoom.productName}</h3>
                                <p className="chat-subtitle">
                                    Khách hàng #{selectedRoom.userId} | {selectedRoom.productPrice.toLocaleString()}đ
                                </p>
                            </div>
                        </div>

                        {/* Messages */}
                        <div className="chat-messages">
                            {messages.map((msg) => (
                                <div
                                    key={msg.id}
                                    className={`message ${msg.senderType === 'admin' ? 'admin' : 'customer'}`}
                                >
                                    <div className="message-bubble">
                                        <div className="message-text">{msg.messageText}</div>
                                        <div className="message-time">{formatTime(msg.createdAt)}</div>
                                    </div>
                                </div>
                            ))}
                            <div ref={messagesEndRef} />
                        </div>

                        {/* Input Area */}
                        <div className="chat-input-area">
                            <input
                                type="text"
                                className="chat-input"
                                placeholder="Nhập tin nhắn để tư vấn khách hàng..."
                                value={inputText}
                                onChange={(e) => setInputText(e.target.value)}
                                onKeyPress={(e) => e.key === 'Enter' && handleSend()}
                            />
                            <button className="send-button" onClick={handleSend} disabled={!inputText.trim()}>
                                <span>Gửi</span>
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
                                    <path d="M2.01 21L23 12 2.01 3 2 10l15 2-15 2z" />
                                </svg>
                            </button>
                        </div>
                    </>
                ) : (
                    <div className="empty-chat">
                        <div className="empty-icon">📨</div>
                        <h3>Chọn tin nhắn để bắt đầu</h3>
                        <p>Chọn một cuộc hội thoại từ danh sách bên trái</p>
                    </div>
                )}
            </div>
        </div>
    );
}
