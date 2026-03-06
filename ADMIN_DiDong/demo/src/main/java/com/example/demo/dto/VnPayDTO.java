package com.example.demo.dto;

/**
 * DTO classes cho VNPAY Payment Gateway
 */
public class VnPayDTO {

    /**
     * Request tạo thanh toán VNPAY từ frontend
     */
    public static class VnPayCreateRequest {
        private String orderType; // Loại hàng hóa: "other", "food", "fashion"...
        private long amount; // Số tiền (VND)
        private String orderDescription; // Mô tả đơn hàng
        private String name; // Tên khách hàng
        private Long orderId; // Order ID trong hệ thống (optional)

        // Constructors
        public VnPayCreateRequest() {
        }

        public VnPayCreateRequest(String orderType, long amount, String orderDescription, String name) {
            this.orderType = orderType;
            this.amount = amount;
            this.orderDescription = orderDescription;
            this.name = name;
        }

        // Getters and Setters
        public String getOrderType() {
            return orderType;
        }

        public void setOrderType(String orderType) {
            this.orderType = orderType;
        }

        public long getAmount() {
            return amount;
        }

        public void setAmount(long amount) {
            this.amount = amount;
        }

        public String getOrderDescription() {
            return orderDescription;
        }

        public void setOrderDescription(String orderDescription) {
            this.orderDescription = orderDescription;
        }

        public String getName() {
            return name;
        }

        public void setName(String name) {
            this.name = name;
        }

        public Long getOrderId() {
            return orderId;
        }

        public void setOrderId(Long orderId) {
            this.orderId = orderId;
        }
    }

    /**
     * Response trả về cho frontend sau khi tạo payment URL
     */
    public static class VnPayCreateResponse {
        private boolean success;
        private String paymentUrl; // URL redirect đến VNPAY
        private String message;
        private String txnRef; // Mã giao dịch tham chiếu

        public VnPayCreateResponse() {
        }

        public VnPayCreateResponse(boolean success, String paymentUrl, String message, String txnRef) {
            this.success = success;
            this.paymentUrl = paymentUrl;
            this.message = message;
            this.txnRef = txnRef;
        }

        public static VnPayCreateResponse success(String paymentUrl, String txnRef) {
            return new VnPayCreateResponse(true, paymentUrl, "Tạo thanh toán thành công", txnRef);
        }

        public static VnPayCreateResponse error(String message) {
            return new VnPayCreateResponse(false, null, message, null);
        }

        // Getters and Setters
        public boolean isSuccess() {
            return success;
        }

        public void setSuccess(boolean success) {
            this.success = success;
        }

        public String getPaymentUrl() {
            return paymentUrl;
        }

        public void setPaymentUrl(String paymentUrl) {
            this.paymentUrl = paymentUrl;
        }

        public String getMessage() {
            return message;
        }

        public void setMessage(String message) {
            this.message = message;
        }

        public String getTxnRef() {
            return txnRef;
        }

        public void setTxnRef(String txnRef) {
            this.txnRef = txnRef;
        }
    }

    /**
     * Response sau khi VNPAY callback về
     */
    public static class VnPayReturnResponse {
        private boolean success;
        private String orderDescription;
        private String transactionId;
        private String orderId;
        private String paymentMethod;
        private String token;
        private String vnpResponseCode;
        private String message;
        private long amount;

        public VnPayReturnResponse() {
        }

        // Getters and Setters
        public boolean isSuccess() {
            return success;
        }

        public void setSuccess(boolean success) {
            this.success = success;
        }

        public String getOrderDescription() {
            return orderDescription;
        }

        public void setOrderDescription(String orderDescription) {
            this.orderDescription = orderDescription;
        }

        public String getTransactionId() {
            return transactionId;
        }

        public void setTransactionId(String transactionId) {
            this.transactionId = transactionId;
        }

        public String getOrderId() {
            return orderId;
        }

        public void setOrderId(String orderId) {
            this.orderId = orderId;
        }

        public String getPaymentMethod() {
            return paymentMethod;
        }

        public void setPaymentMethod(String paymentMethod) {
            this.paymentMethod = paymentMethod;
        }

        public String getToken() {
            return token;
        }

        public void setToken(String token) {
            this.token = token;
        }

        public String getVnpResponseCode() {
            return vnpResponseCode;
        }

        public void setVnpResponseCode(String vnpResponseCode) {
            this.vnpResponseCode = vnpResponseCode;
        }

        public String getMessage() {
            return message;
        }

        public void setMessage(String message) {
            this.message = message;
        }

        public long getAmount() {
            return amount;
        }

        public void setAmount(long amount) {
            this.amount = amount;
        }
    }
}
