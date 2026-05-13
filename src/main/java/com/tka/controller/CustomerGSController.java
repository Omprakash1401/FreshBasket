package com.tka.controller;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Customer;
import com.tka.service.CustomerService;

@Controller
public class CustomerGSController {
	
	@Autowired
	CustomerService customerservice;
	
	String msg;

	@PostMapping("/add-customer")
	public String addCustomer(@ModelAttribute Customer customer, Model model) {
		boolean isadded= customerservice.addCustomer(customer);
		
		if(isadded) {
			msg="customer registered succesfully...";
		}else {
			msg="Something went wrong...";
		}
		model.addAttribute("msg", msg);
		return "register";
	}
	
	@PostMapping("/verifyLogin")
    public String verifyLogin(@RequestParam String username,
                              @RequestParam String password,
                              Model model) {
        boolean isverify = customerservice.verifyLogin(username, password);

        if (isverify ) {
            
            model.addAttribute("msg", "Login successful!");
            return "index";   // JSP page after successful login
        } else {
            model.addAttribute("error", "Invalid username or password!");
            return "login";     // Redirect back to login page
        }
    }
	
	@GetMapping("/get-allCustomers")
	public String getAllCustomers(Model model) {
		List<Customer> customerList=customerservice.getAllCustomers();
		model.addAttribute("customerList", customerList);
		return "allGSCustomersDetails";
	}
	
	 @GetMapping("/logout")
	    public String logout(HttpSession session) {
	        session.invalidate();  // destroy session
	        return "login"; // redirect back to login.jsp
	    }
	
	

}
