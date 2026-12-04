package com.luminar.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;

@Entity
public class SalesHead {
	 @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    @Column(name = "bill_no")
	    private Integer billNo;

	    @Column(name = "bill_date")
	    private LocalDate billDate;

	    @ManyToOne
	    @JoinColumn(name = "customer_id")
	    private Customer customer;

	    @Column(name = "total_amount", precision = 12, scale = 2)
	    private BigDecimal totalAmount;

	    @OneToMany(mappedBy = "salesHead")
	    private List<SaleItem> salesItems;
	    
	    public SalesHead() {
	    	
	    }

		public Integer getBillNo() {
			return billNo;
		}

		public void setBillNo(Integer billNo) {
			this.billNo = billNo;
		}

		public LocalDate getBillDate() {
			return billDate;
		}

		public void setBillDate(LocalDate billDate) {
			this.billDate = billDate;
		}

		public Customer getCustomer() {
			return customer;
		}

		public void setCustomer(Customer customer) {
			this.customer = customer;
		}

		public BigDecimal getTotalAmount() {
			return totalAmount;
		}

		public void setTotalAmount(BigDecimal totalAmount) {
			this.totalAmount = totalAmount;
		}

		public List<SaleItem> getSalesItems() {
			return salesItems;
		}

		public void setSalesItems(List<SaleItem> salesItems) {
			this.salesItems = salesItems;
		}
	    
}
