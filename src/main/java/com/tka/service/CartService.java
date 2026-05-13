package com.tka.service;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.dao.CartDao;
import com.tka.model.Cart;

import java.util.List;

@Service
public class CartService {

    @Autowired
    CartDao cartdao;

    public List<Cart> getAllCartItems() {
        return cartdao.findAll();
    }

    public void addToCart(Cart cart) {
    	cartdao.save(cart);
    }

    public void removeFromCart(int id) {
    	cartdao.deleteById(id);
    }

    public void clearCart() {
    	cartdao.deleteAll();
    }

    public double getTotalAmount() {
        return cartdao.findAll().stream()
                .mapToDouble(item -> item.getPrice() * item.getQuantity())
                .sum();
    }
}