package com.example.demo.service;

import com.example.demo.entity.User;
import com.example.demo.repository.UserRepository;
import com.example.demo.security.JwtService;
import com.example.demo.dto.auth.LoginRequest;
import com.example.demo.dto.auth.LoginResponse;
import com.example.demo.dto.auth.RegisterRequest;
import com.example.demo.dto.auth.UserInfoResponse;
import com.example.demo.exception.DataAlreadyExistsException;
import com.example.demo.exception.UnauthorizedException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Random;
import com.example.demo.exception.ResourceNotFoundException;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final EmailService emailService;

    public AuthService(UserRepository userRepository,
            PasswordEncoder passwordEncoder,
            JwtService jwtService,
            EmailService emailService) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
        this.emailService = emailService;
    }

    // ========================================
    // ĐĂNG KÝ (Đã bổ sung đầy đủ thông tin)
    // ========================================
    public String register(RegisterRequest request) {
        // 1. Kiểm tra trùng Email
        if (userRepository.findByEmail(request.email).isPresent()) {
            throw new DataAlreadyExistsException("Email đã tồn tại trên hệ thống!");
        }

        // 2. Xử lý ngày sinh
        LocalDate dob = null;
        if (request.dob != null && !request.dob.isBlank()) {
            try {
                if (request.dob.contains("/")) {
                    dob = LocalDate.parse(request.dob, DateTimeFormatter.ofPattern("dd/MM/yyyy"));
                } else {
                    dob = LocalDate.parse(request.dob);
                }
            } catch (Exception e) {
                System.out.println("⚠️ Định dạng ngày sinh không hợp lệ: " + request.dob);
            }
        }

        // 3. Lưu User (Sử dụng saveWithFullInfo hoặc phương thức lưu của bạn)
        String hashedPassword = passwordEncoder.encode(request.password);
        userRepository.saveWithFullInfo(
                request.name,
                request.email,
                hashedPassword,
                "USER",
                request.phone,
                request.address,
                dob,
                request.gender);

        return "Đăng ký thành công";
    }

    // ========================================
    // ĐĂNG NHẬP
    // ========================================
    public LoginResponse loginWithUserInfo(LoginRequest request) {
        User user = userRepository.findByEmail(request.email)
                .orElseThrow(() -> new UnauthorizedException("Sai email hoặc mật khẩu"));

        if (!passwordEncoder.matches(request.password, user.getPassword())) {
            throw new UnauthorizedException("Sai email hoặc mật khẩu");
        }

        String role = (user.getRole() == null || user.getRole().isBlank()) ? "USER" : user.getRole();
        String token = jwtService.generateToken(user.getEmail(), role);

        UserInfoResponse userInfo = new UserInfoResponse(user.getId(), user.getName(), user.getEmail(), role);
        return new LoginResponse(token, userInfo);
    }

    public UserInfoResponse getUserFromToken(String token) {
        String email = jwtService.extractEmail(token);
        if (email == null || !jwtService.isTokenValid(token)) {
            throw new UnauthorizedException("Token không hợp lệ hoặc đã hết hạn");
        }
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new UnauthorizedException("Không tìm thấy người dùng"));
        return new UserInfoResponse(user.getId(), user.getName(), user.getEmail(), user.getRole());
    }

    // ========================================
    // QUÊN MẬT KHẨU
    // ========================================
    public void generateOtp(String email) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("Email không tồn tại trên hệ thống"));

        // Tạo OTP 6 số ngẫu nhiên
        String otp = String.format("%06d", new Random().nextInt(999999));

        // Lưu OTP vào User (hết hạn sau 5 phút)
        userRepository.updateOtp(email, otp, java.time.LocalDateTime.now().plusMinutes(5));

        // Gửi email
        String subject = "Mã xác thực OTP - Quên mật khẩu";
        String content = "Mã OTP của bạn là: " + otp + "\n\nMã này sẽ hết hạn sau 5 phút.";
        emailService.sendSimpleMessage(email, subject, content);
    }

    public boolean verifyOtp(String email, String otp) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("Email không tồn tại"));

        if (user.getOtpCode() == null || user.getOtpExpiryTime() == null) {
            return false;
        }

        if (java.time.LocalDateTime.now().isAfter(user.getOtpExpiryTime())) {
            return false;
        }

        return user.getOtpCode().equals(otp);
    }

    public void resetPassword(String email, String otp, String newPassword) {
        if (!verifyOtp(email, otp)) {
            throw new IllegalArgumentException("OTP không hợp lệ hoặc đã hết hạn");
        }

        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("Email không tồn tại"));

        // Cập nhật mật khẩu mới
        userRepository.updatePassword(email, passwordEncoder.encode(newPassword));

        // Xóa OTP sau khi dùng
        userRepository.updateOtp(email, null, null);
    }

    public void changePassword(Long userId, String oldPassword, String newPassword) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        if (!passwordEncoder.matches(oldPassword, user.getPassword())) {
            throw new IllegalArgumentException("Mật khẩu cũ không chính xác");
        }

        userRepository.updatePassword(user.getEmail(), passwordEncoder.encode(newPassword));
    }
}