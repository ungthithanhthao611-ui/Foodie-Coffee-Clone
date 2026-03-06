package com.example.demo.dto.payment;

public class MomoCreateRequest {
    private long amount;
    private String orderId;
    private String orderInfo;

    public MomoCreateRequest() {
    }

    public MomoCreateRequest(long amount, String orderId, String orderInfo) {
        this.amount = amount;
        this.orderId = orderId;
        this.orderInfo = orderInfo;
    }

    public long getAmount() {
        return amount;
    }

    public void setAmount(long amount) {
        this.amount = amount;
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId;
    }

    public String getOrderInfo() {
        return orderInfo;
    }

    public void setOrderInfo(String orderInfo) {
        this.orderInfo = orderInfo;
    }
}
