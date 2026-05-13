package com.tka.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "grocery")
public class Grocery {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;             // Unique product ID

    private String name;        // Product name (e.g., Rice, Milk, Apple)
    private String category;    // Category (Vegetable, Fruit, Dairy, etc.)
    private double price;       // Price per unit
    private int quantity;       // Available stock
    private String netWeight;   // e.g., "1kg", "500ml"
    private String imageUrl;    // URL for product image

    public Grocery() {
    	
    	
    }

    public Grocery(int id, String name, String category, double price, int quantity, String netWeight, String imageUrl) {
        this.id = id;
        this.name = name;
        this.category = category;
        this.price = price;
        this.quantity = quantity;
        this.netWeight = netWeight;
        this.imageUrl = imageUrl;
    }

    // Getters and setters

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public String getNetWeight() { return netWeight; }
    public void setNetWeight(String netWeight) { this.netWeight = netWeight; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    @Override
    public String toString() {
        return "Grocery [id=" + id + ", name=" + name + ", category=" + category + 
               ", price=" + price + ", quantity=" + quantity + 
               ", netWeight=" + netWeight + ", imageUrl=" + imageUrl + "]";
    }
}
