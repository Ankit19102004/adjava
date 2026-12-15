package com.app.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.app.entity.Customer;

@Repository
public class CustomerDAOImpl implements CustomerDAO{

	
	@Autowired
	private SessionFactory sessionFactory;
	Session session=null;
	
	@Override
	public Customer saveCustomer(Customer theCustomer) {
		// TODO Auto-generated method stub
		session=sessionFactory.getCurrentSession();
		Customer customer=session.merge(theCustomer);
		return customer;
	}

	@Override
	public List<Customer> getAllCustomers() {
		// TODO Auto-generated method stub
		session=sessionFactory.getCurrentSession();
		List<Customer> list=session.createQuery("from Customer", Customer.class).getResultList();
		return list;
	}

	@Override
	public Customer getCustomerById(int theId) {
		// TODO Auto-generated method stub
		session=sessionFactory.getCurrentSession();
		return session.get(Customer.class, theId);
	}

	@Override
	public void deleteCustomerByid(int theId) {
		// TODO Auto-generated method stub
		session=sessionFactory.getCurrentSession();
		Customer customer=session.byId(Customer.class).load(theId);
		session.remove(customer);
	}
	
}
