package com.example.demo.service;

import jakarta.servlet.http.HttpServletRequest;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.SortedMap;
import java.util.TreeMap;

public class VnPayLibrary {

    private final SortedMap<String, String> requestData = new TreeMap<>();

    // Encode RFC3986 chuẩn VNPay
    private static String encode(String value) {
        try {
            return URLEncoder.encode(value, StandardCharsets.UTF_8)
                    .replace("+", "%20")
                    .replace("*", "%2A")
                    .replace("%7E", "~");
        } catch (Exception e) {
            return value;
        }
    }

    // HMAC SHA512
    public static String hmacSHA512(String key, String data) {
        try {
            Mac mac = Mac.getInstance("HmacSHA512");
            SecretKeySpec secretKey =
                    new SecretKeySpec(key.getBytes(StandardCharsets.UTF_8), "HmacSHA512");
            mac.init(secretKey);

            byte[] bytes = mac.doFinal(data.getBytes(StandardCharsets.UTF_8));
            StringBuilder hash = new StringBuilder();
            for (byte b : bytes) {
                hash.append(String.format("%02x", b & 0xff));
            }
            return hash.toString();
        } catch (Exception e) {
            throw new RuntimeException("VNPay HMAC error", e);
        }
    }

    // Add param
    public void addRequestData(String key, String value) {
        if (key != null && value != null && !value.isBlank()) {
            requestData.put(key, value.trim());
        }
    }

    // Create payment URL chuẩn sandbox VNPay
    public String createRequestUrl(String baseUrl, String hashSecret) {

        StringBuilder hashData = new StringBuilder();
        StringBuilder query = new StringBuilder();
        boolean first = true;

        for (var entry : requestData.entrySet()) {
            if (!first) {
                hashData.append('&');
                query.append('&');
            }
            first = false;

            // HASH DATA: encode VALUE
            hashData.append(entry.getKey())
                    .append('=')
                    .append(encode(entry.getValue()));

            // QUERY STRING: encode cả key & value
            query.append(encode(entry.getKey()))
                 .append('=')
                 .append(encode(entry.getValue()));
        }

        String secureHash = hmacSHA512(hashSecret, hashData.toString());

        query.append("&vnp_SecureHashType=HmacSHA512");
        query.append("&vnp_SecureHash=").append(secureHash);

        // DEBUG
        System.out.println("========== VNPAY FINAL DEBUG ==========");
        System.out.println("HASH DATA (ENCODED): " + hashData);
        System.out.println("SECURE HASH        : " + secureHash);
        System.out.println("======================================");

        return baseUrl + "?" + query;
    }

    // IP
    public static String getIpAddress(HttpServletRequest request) {
        String ip = request.getHeader("X-Forwarded-For");
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getRemoteAddr();
        }
        return "0:0:0:0:0:0:0:1".equals(ip) ? "127.0.0.1" : ip;
    }
}
