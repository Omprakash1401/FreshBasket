package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Cart;
import com.tka.model.Grocery;
import com.tka.service.CartService;
import com.tka.service.GroceryService;

@Controller
public class CartController {

	@Autowired
    CartService cartservice;

    @Autowired
    GroceryService groceryservice;

    @PostMapping("/addToCart")
    public String addToCart(@RequestParam("id") int id, Model model) {
        Grocery grocery = groceryservice.getGroceryById(id);
        if (grocery != null) {
            Cart cart = new Cart(grocery.getId(), grocery.getName(),
                    grocery.getPrice(), 1, grocery.getImageUrl());
            cartservice.addToCart(cart);
        }
        model.addAttribute("cartItems", cartservice.getAllCartItems());
        model.addAttribute("total", cartservice.getTotalAmount());
        return "grocerycart";
    }


    @GetMapping("/cart")
    
    public String viewCart(Model model) {
        model.addAttribute("cartItems", cartservice.getAllCartItems());
        model.addAttribute("total", cartservice.getTotalAmount());
        return "grocerycart";
    }

    @GetMapping("/removeFromCart/{id}")
    public String removeFromCart(@PathVariable int id) {
        cartservice.removeFromCart(id);
        return "redirect:/cart";
    }

    @GetMapping("/clearCart")
    public String clearCart() {
        cartservice.clearCart();
        return "redirect:/cart";
    }
    
    @GetMapping("/checkout")
    public String checkout(Model model) {
        model.addAttribute("cartItems", cartservice.getAllCartItems());
        model.addAttribute("total", cartservice.getTotalAmount());
        return "grocerybill";
    }

    @PostMapping("/placeOrder")
    public String placeOrder(Model model) {
        double total = cartservice.getTotalAmount();
        cartservice.clearCart();
        model.addAttribute("msg", "Your order has been placed successfully! Total Bill: ₹" + total);
        return "ordersuccess";  // create a simple JSP with success message
    }

}

