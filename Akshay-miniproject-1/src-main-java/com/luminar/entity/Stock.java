package com.luminar.entity;

import java.math.BigDecimal;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "Stock")
public class Stock {
		

	    @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    @Column(name = "stock_id")
	    private Integer stockId;

	    @OneToOne
	    @JoinColumn(name = "flower_id")
	    private Flower flower;

	    @Column(name = "quantity_available")
	    private BigDecimal quantityAvailable;

	    public Stock() {
	    }

		public Integer getStockId() {
			return stockId;
		}

		public void setStockId(Integer stockId) {
			this.stockId = stockId;
		}

		public Flower getFlower() {
			return flower;
		}

		public void setFlower(Flower flower) {
			this.flower = flower;
		}

		public BigDecimal getQuantityAvailable() {
			return quantityAvailable;
		}

		public void setQuantityAvailable(BigDecimal quantityAvailable) {
			this.quantityAvailable = quantityAvailable;
		}

	   
	}

