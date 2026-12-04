package com.luminar.entity;

import java.math.BigDecimal;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;

@Entity
public class SaleItem {
	 @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    @Column(name = "item_id")
	    private Integer itemId;

	    @ManyToOne
	    @JoinColumn(name = "bill_no")
	    private SalesHead salesHead;

	    @Column(name = "sl_no")
	    private Integer slNo;

	    @ManyToOne
	    @JoinColumn(name = "flower_id")
	    private Flower flower;

	    @Column(name = "qty")
	    private BigDecimal qty;

	    @Column(name = "rate")
	    private BigDecimal rate;

	    @Column(name = "amount")
	    private BigDecimal amount;

		public Integer getItemId() {
			return itemId;
		}

		public void setItemId(Integer itemId) {
			this.itemId = itemId;
		}

		public SalesHead getSalesHead() {
			return salesHead;
		}

		public void setSalesHead(SalesHead salesHead) {
			this.salesHead = salesHead;
		}

		public Integer getSlNo() {
			return slNo;
		}

		public void setSlNo(Integer slNo) {
			this.slNo = slNo;
		}

		public Flower getFlower() {
			return flower;
		}

		public void setFlower(Flower flower) {
			this.flower = flower;
		}

		public BigDecimal getQty() {
			return qty;
		}

		public void setQty(BigDecimal qty) {
			this.qty = qty;
		}

		public BigDecimal getRate() {
			return rate;
		}

		public void setRate(BigDecimal rate) {
			this.rate = rate;
		}

		public BigDecimal getAmount() {
			return amount;
		}

		public void setAmount(BigDecimal amount) {
			this.amount = amount;
		}
	    
}
