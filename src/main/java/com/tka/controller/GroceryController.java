package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Grocery;
//import com.tka.model.Product;
import com.tka.service.GroceryService;

@Controller
public class GroceryController {
	
	@Autowired
	GroceryService groceryservice;
	String msg;
	
	@PostMapping("/add-grocery")
	public String addProduct(@ModelAttribute Grocery grocery, Model model) {
		boolean isadded= groceryservice.addGrocery(grocery);
		
		if(isadded) {
			msg="Grocery added succesfully...";
		}else {
			msg="Something went wrong...";
		}
		model.addAttribute("msg", msg);
		return "addGrocery";

	}
	
	@GetMapping("/get-allGrocerys")
	public String getAllGrocerys(Model model) {
		List<Grocery> groceryList=groceryservice.getAllGrocerys();
		model.addAttribute("groceryList", groceryList);
		return "allGroceryDetails";
	}
	
//	@GetMapping("/get-groceryshop")
//    public String getShopPage(Model model) {
//        List<Grocery> groceryList = groceryservice.getAllGrocerys();
//        model.addAttribute("groceryList", groceryList);
//        return "groceryshop";  // grid view (shop.jsp)
//    }
	
	@GetMapping("get-groceryshop")
    public String shopPage(@RequestParam(required = false) String category, Model model) {
        List<Grocery> groceries;

        if (category == null || category.trim().isEmpty()) {
            groceries = groceryservice.getAllGrocerys();
        } else {
            groceries = groceryservice.getGrocerysByCategory(category);
        }

        model.addAttribute("groceries", groceries);
        model.addAttribute("category", category); // to keep dropdown selected
        return "groceryshop";
    }
}
