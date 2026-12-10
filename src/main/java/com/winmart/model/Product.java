package com.winmart.model;

public class Product {
    private int id;
    private String name;
    private double price;
    private double oldPrice;
    private String imageUrl;
    private int discountBadge;
    private int categoryId;
    private String categoryName;
    private int stockQuantity;
    private String description;

    public Product() {}

    // Constructor đầy đủ (dùng cho truy vấn DB)
    public Product(int id, String name, double price, double oldPrice, String imageUrl, int discountBadge, int categoryId, String categoryName, int stockQuantity) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.oldPrice = oldPrice;
        this.imageUrl = imageUrl;
        this.discountBadge = discountBadge;
        this.categoryId = categoryId;
        this.categoryName = categoryName;
        this.stockQuantity = stockQuantity;
    }

    // Constructor cũ (tương thích ngược)
    public Product(int id, String name, double price, double oldPrice, String imageUrl, int discountBadge) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.oldPrice = oldPrice;
        this.imageUrl = imageUrl;
        this.discountBadge = discountBadge;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public double getOldPrice() { return oldPrice; }
    public void setOldPrice(double oldPrice) { this.oldPrice = oldPrice; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public int getDiscountBadge() { return discountBadge; }
    public void setDiscountBadge(int discountBadge) { this.discountBadge = discountBadge; }

    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }

    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }

    public int getStockQuantity() { return stockQuantity; }
    public void setStockQuantity(int stockQuantity) { this.stockQuantity = stockQuantity; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}