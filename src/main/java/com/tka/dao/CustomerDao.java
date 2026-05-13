package com.tka.dao;

import org.springframework.data.jpa.repository.JpaRepository;
//import org.springframework.stereotype.Repository;

import com.tka.model.Customer;


public interface CustomerDao extends JpaRepository<Customer,Integer> {
	
	

}
