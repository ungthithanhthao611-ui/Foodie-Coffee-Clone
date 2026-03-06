package com.example.demo.config;

import org.apache.commons.codec.digest.HmacAlgorithms;
import org.apache.commons.codec.digest.HmacUtils;
import java.nio.charset.StandardCharsets;

/**
 * Utility class for HMAC hashing
 * - SHA256: Used by MoMo
 * - SHA512: Used by VNPay
 */
public class HmacUtil {

    /**
     * HMAC SHA256 - For MoMo
     */
    public static String hmacSHA256(String data, String key) {
        return new HmacUtils(HmacAlgorithms.HMAC_SHA_256, key)
                .hmacHex(data.getBytes(StandardCharsets.UTF_8));
    }

    /**
     * HMAC SHA512 - For VNPay
     */
    public static String hmacSHA512(String data, String key) {
        return new HmacUtils(HmacAlgorithms.HMAC_SHA_512, key)
                .hmacHex(data.getBytes(StandardCharsets.UTF_8));
    }
}
