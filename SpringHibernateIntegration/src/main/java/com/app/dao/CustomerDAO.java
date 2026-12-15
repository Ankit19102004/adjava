package com.app.dao;

import java.util.List;

import com.app.entity.Customer;

public interface CustomerDAO {
	public Customer saveCustomer(Customer theCustomer);
	public List<Customer> getAllCustomers();
	public Customer getCustomerById(int theId);
	public void deleteCustomerByid(int theId);
	
}

