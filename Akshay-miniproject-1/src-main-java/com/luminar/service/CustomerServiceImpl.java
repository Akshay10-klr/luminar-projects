package com.luminar.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.luminar.entity.Customer;
import com.luminar.repository.CustomerRepository;

@Service
public class CustomerServiceImpl implements CustomerService{
	 @Autowired
	    private CustomerRepository customerRepository;

	    @Override
	    public List<Customer> getAllCustomers() {
	        return customerRepository.findAll();
	    }

	    @Override
	    public Customer getCustomerById(Integer id) {
	        return customerRepository.findById(id).orElse(null);
	    }

	    @Override
	    public Customer saveCustomer(Customer customer) {
	        return customerRepository.save(customer);
	    }

	    @Override
	    public Customer updateCustomer(Customer customer) {
	        return customerRepository.save(customer);
	    }

	    @Override
	    public void deleteCustomer(Customer customer) {
	        customerRepository.delete(customer);
	    }
}
