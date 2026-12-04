package com.luminar.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.luminar.entity.Flower;
import com.luminar.entity.Stock;
import com.luminar.entity.StockHistory;

public interface StockHistoryRepository extends JpaRepository<StockHistory,Integer>{

	
}
