package com.example.demo.service;

import com.example.demo.dto.MomoResponse;

public interface MomoService {
    MomoResponse createPayment(long amount, String orderId, String orderInfo);
}
