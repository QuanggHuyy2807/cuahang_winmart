package com.winmart.model;

public class UserVoucher {
    private int id;
    private int userId;
    private int voucherId;
    private boolean isUsed;
    private String claimedAt;
    
    // Thuộc tính bổ sung để lấy chi tiết voucher khi query JOIN
    private Voucher voucher;
    
    public UserVoucher() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getVoucherId() { return voucherId; }
    public void setVoucherId(int voucherId) { this.voucherId = voucherId; }

    public boolean isUsed() { return isUsed; }
    public void setUsed(boolean used) { isUsed = used; }

    public String getClaimedAt() { return claimedAt; }
    public void setClaimedAt(String claimedAt) { this.claimedAt = claimedAt; }

    public Voucher getVoucher() { return voucher; }
    public void setVoucher(Voucher voucher) { this.voucher = voucher; }
}
