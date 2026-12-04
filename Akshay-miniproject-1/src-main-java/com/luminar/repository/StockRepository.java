package com.luminar.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.luminar.entity.Flower;
import com.luminar.entity.Stock;

public interface StockRepository  extends JpaRepository<Stock,Integer>{
	Stock findByFlower(Flower flower);
}
