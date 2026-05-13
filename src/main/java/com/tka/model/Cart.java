package com.tka.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "cart")
public class Cart {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private int groceryId;
    private String groceryName;
    private double price;
    private int quantity;
    private String imageUrl;

    public Cart() {}

    public Cart(int groceryId, String groceryName, double price, int quantity, String imageUrl) {
        this.groceryId = groceryId;
        this.groceryName = groceryName;
        this.price = price;
        this.quantity = quantity;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getGroceryId() { return groceryId; }
    public void setGroceryId(int groceryId) { this.groceryId = groceryId; }

    public String getGroceryName() { return groceryName; }
    public void setGroceryName(String groceryName) { this.groceryName = groceryName; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
}