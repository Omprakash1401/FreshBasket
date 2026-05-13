package com.tka.dao;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.tka.model.Grocery;


public interface GroceryDao extends JpaRepository<Grocery,Integer>{

	List<Grocery> findByCategoryIgnoreCase(String category);

}
