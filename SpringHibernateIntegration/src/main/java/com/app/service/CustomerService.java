package com.app.service;

import java.util.List;

import com.app.entity.Customer;

public interface CustomerService {
	public Customer saveCustomer(Customer theCustomer);
	public List<Customer> getAllCustomers();
	public Customer getCustomerById(int theId);
	public void deleteCustomerByid(int theId);
	
}
