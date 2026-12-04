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
public class FlowerRate {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private Integer flowerRateId;
	 @ManyToOne
	    @JoinColumn(name = "flower_id")
	    private Flower flower;
	 
	 @Column(name="date_flower_rate")
	 private LocalDate dateFlowerRate;
	 @Column(name="flower_rate")
	 private BigDecimal flowerRate;
	 public FlowerRate() {
		 
	 }
	public Integer getFlowerRateId() {
		return flowerRateId;
	}
	public void setFlowerRateId(Integer flowerRateId) {
		this.flowerRateId = flowerRateId;
	}
	public Flower getFlower() {
		return flower;
	}
	public void setFlower(Flower flower) {
		this.flower = flower;
	}
	public LocalDate getDateFlowerRate() {
		return dateFlowerRate;
	}
	public void setDateFlowerRate(LocalDate dateFlowerRate) {
		this.dateFlowerRate = dateFlowerRate;
	}
	public BigDecimal getFlowerRate() {
		return flowerRate;
	}
	public void setFlowerRate(BigDecimal flowerRate) {
		this.flowerRate = flowerRate;
	}

}
