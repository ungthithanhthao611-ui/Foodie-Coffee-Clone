package com.example.demo.service.impl;

import com.example.demo.dto.MomoResponse;
import com.example.demo.service.MomoService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestTemplate;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;

@Service
public class MomoServiceImpl implements MomoService {

    @Value("${momo.partner-code}")
    private String partnerCode;

    @Value("${momo.access-key}")
    private String accessKey;

    @Value("${momo.secret-key}")
    private String secretKey;

    @Value("${momo.endpoint}")
    private String endpoint;

    @Value("${momo.redirect-url}")
    // Change to existing frontend success page
    private String redirectUrl = "http://localhost:8081/payment-success";

    @Value("${momo.ipn-url}")
    private String ipnUrl;

    @Value("${momo.request-type}")
    private String requestType;

    @Override
    public MomoResponse createPayment(long amount, String orderId, String orderInfo) {
        try {
            // FIX ERROR 41: MoMo requires unique OrderId for every request.
            // We append current timestamp to make it unique.
            String uniqueOrderId = orderId + "_" + System.currentTimeMillis();

            // Use uniqueOrderId as requestId as well for consistency
            String requestId = uniqueOrderId;
            String extraData = "";

            // Simplify order info to avoid encoding issues
            String cleanOrderInfo = "Thanh toan don hang #" + orderId;

            // DEBUG LOGS
            System.out.println("=== MOMO REQUEST DEBUG ===");
            System.out.println("Original OrderID: " + orderId);
            System.out.println("Unique OrderID (Sent to MoMo): " + uniqueOrderId);
            System.out.println("Amount: " + amount);
            System.out.println("Endpoint: " + endpoint);

            // RAW SIGNATURE CONSTRUCTION (Strict Alphabetical Order)
            // accessKey + amount + extraData + ipnUrl + orderId + orderInfo + partnerCode +
            // redirectUrl + requestId + requestType
            String rawSignature = "accessKey=" + accessKey +
                    "&amount=" + amount +
                    "&extraData=" + extraData +
                    "&ipnUrl=" + ipnUrl +
                    "&orderId=" + uniqueOrderId + // MUST MATCH PAYLOAD
                    "&orderInfo=" + cleanOrderInfo +
                    "&partnerCode=" + partnerCode +
                    "&redirectUrl=" + redirectUrl +
                    "&requestId=" + requestId + // MUST MATCH PAYLOAD
                    "&requestType=" + requestType;

            System.out.println(">> Raw Signature: " + rawSignature);

            String signature = hmacSHA256(rawSignature, secretKey);
            System.out.println(">> Signature: " + signature);

            // PAYLOAD CONSTRUCTION
            Map<String, Object> payload = new LinkedHashMap<>();
            payload.put("partnerCode", partnerCode);
            payload.put("partnerName", "Momo Test Shop");
            payload.put("storeId", "MomoTestStore");
            payload.put("requestId", requestId);
            payload.put("amount", amount);
            payload.put("orderId", uniqueOrderId);
            payload.put("orderInfo", cleanOrderInfo);
            payload.put("redirectUrl", redirectUrl);
            payload.put("ipnUrl", ipnUrl);
            payload.put("lang", "vi");
            payload.put("extraData", extraData);
            payload.put("requestType", requestType);
            payload.put("signature", signature);

            System.out.println(">> Sending Payload: " + payload);

            // EXECUTE REQUEST
            RestTemplate restTemplate = new RestTemplate();
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);

            HttpEntity<Map<String, Object>> entity = new HttpEntity<>(payload, headers);

            ResponseEntity<MomoResponse> response = restTemplate.postForEntity(endpoint, entity, MomoResponse.class);

            if (response.getBody() != null) {
                System.out.println("✅ MoMo Success Response: " + response.getBody());
            }

            return response.getBody();

        } catch (HttpClientErrorException e) {
            System.err.println("❌ MoMo Client Error: " + e.getResponseBodyAsString());
            MomoResponse err = new MomoResponse();
            err.setResultCode(e.getStatusCode().value());
            err.setMessage(e.getResponseBodyAsString());
            return err;
        } catch (Exception e) {
            System.err.println("❌ MoMo System Error: " + e.getMessage());
            MomoResponse err = new MomoResponse();
            err.setResultCode(99);
            err.setMessage(e.getMessage());
            return err;
        }
    }

    private String hmacSHA256(String data, String key) {
        try {
            Mac mac = Mac.getInstance("HmacSHA256");
            SecretKeySpec secretKeySpec = new SecretKeySpec(key.getBytes(StandardCharsets.UTF_8), "HmacSHA256");
            mac.init(secretKeySpec);
            byte[] hash = mac.doFinal(data.getBytes(StandardCharsets.UTF_8));
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1)
                    hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (Exception e) {
            return "";
        }
    }
}
