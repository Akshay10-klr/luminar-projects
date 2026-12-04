package com.luminar.service;

import java.util.List;

import com.luminar.entity.Customer;

public interface CustomerService {
	 List<Customer> getAllCustomers();

	    Customer getCustomerById(Integer id);

	    Customer saveCustomer(Customer customer);

	    Customer updateCustomer(Customer customer);

	    void deleteCustomer(Customer customer);
}
