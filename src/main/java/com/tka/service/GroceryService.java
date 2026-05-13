package com.tka.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.dao.GroceryDao;
import com.tka.model.Grocery;

@Service 
public class GroceryService {

	@Autowired
	GroceryDao grocerydao;
	public boolean addGrocery(Grocery grocery) {
		Grocery saveProduct = grocerydao.save(grocery);
		if(saveProduct!=null) {
			return true;
		}
		return false;
	}
	
	
	public List<Grocery> getAllGrocerys() {
		return grocerydao.findAll();
	}


	public List<Grocery> getGrocerysByCategory(String category) {
		return grocerydao.findByCategoryIgnoreCase(category);
	}

	public Grocery getGroceryById(int id) {
        Optional<Grocery> opt = grocerydao.findById(id);
        return opt.orElse(null); // or throw new EntityNotFoundException("Grocery not found")
    }
}
