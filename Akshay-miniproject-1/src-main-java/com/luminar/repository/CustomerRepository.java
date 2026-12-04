package com.luminar.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.luminar.entity.Customer;

public interface CustomerRepository extends JpaRepository<Customer,Integer> {

}
