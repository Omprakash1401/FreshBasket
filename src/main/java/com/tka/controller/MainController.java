package com.tka.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MainController {

	@GetMapping("/")
	public String firstPage() {
		System.out.println("> firstPage");
		return "index";
	}
	

	@GetMapping("/get-loginPage")
	public String getLoginPage() {
		System.out.println("> loginPage");
		return "login";
	}
	
	@GetMapping("/get-signUpPage")
	public String getSignupPage() {
		System.out.println("> signupPage");
		return "register";
	}
	
	@GetMapping("/get-addGrocery")
	public String getAddProductPage() {
		System.out.println("> addProductPage");
		return "addGrocery";
	}
}
