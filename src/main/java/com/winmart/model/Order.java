package com.winmart.model;

public class Order {
    private int id;
    private int userId;
    private String userName;
    private double totalAmount;
    private String status;
    private String shippingAddress;
    private String phone;
    private String note;
    private String createdAt;

    public Order() {}

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getShippingAddress() { return shippingAddress; }
    public void setShippingAddress(String shippingAddress) { this.shippingAddress = shippingAddress; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }

    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }

    // Helper: Tên trạng thái tiếng Việt
    public String getStatusText() {
        switch (status) {
            case "pending": return "Chờ xử lý";
            case "shipping": return "Đang giao";
            case "completed": return "Hoàn thành";
            case "cancelled": return "Đã hủy";
            default: return status;
        }
    }

    // Helper: CSS class cho badge trạng thái
    public String getStatusBadgeClass() {
        switch (status) {
            case "pending": return "bg-warning text-dark";
            case "shipping": return "bg-primary";
            case "completed": return "bg-success";
            case "cancelled": return "bg-danger";
            default: return "bg-secondary";
        }
    }
}
