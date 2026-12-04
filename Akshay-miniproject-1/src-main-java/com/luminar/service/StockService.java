package com.luminar.service;

import java.util.List;

import com.luminar.entity.Stock;

public interface StockService {
	  List<Stock> getAllStocks();

	    Stock getStockById(Integer id);

	    Stock saveStock(Stock stock);

	    Stock updateStock(Stock stock);

	    void deleteStock(Stock stock);
}
