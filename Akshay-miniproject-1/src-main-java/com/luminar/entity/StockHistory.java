package com.luminar.entity;

import java.math.BigDecimal;
import java.time.LocalDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;

@Entity
public class StockHistory {
@Id
@GeneratedValue(strategy=GenerationType.IDENTITY)
private Integer stockHistoryId;

@ManyToOne
@JoinColumn(name = "flower_id")
private Flower flower;

@Column(name = "Stock_date")
private LocalDate stockDate;

@Column(name = "Stock_quantity")
private BigDecimal stockQuantity;
public StockHistory() {
	
}
public Integer getStockHistoryId() {
	return stockHistoryId;
}
public void setStockHistoryId(Integer stockHistoryId) {
	this.stockHistoryId = stockHistoryId;
}
public Flower getFlower() {
	return flower;
}
public void setFlower(Flower flower) {
	this.flower = flower;
}
public LocalDate getStockDate() {
	return stockDate;
}
public void setStockDate(LocalDate stockDate) {
	this.stockDate = stockDate;
}
public BigDecimal getStockQuantity() {
	return stockQuantity;
}
public void setStockQuantity(BigDecimal stockQuantity) {
	this.stockQuantity = stockQuantity;
}

}
