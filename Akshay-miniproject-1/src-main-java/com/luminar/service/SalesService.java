package com.luminar.service;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

import com.luminar.entity.SalesHead;

public interface SalesService {

    List<SalesHead> getAllBills();

    SalesHead getBillById(Integer billNo);

    SalesHead saveBill(
            Integer customerId,
            List<Integer> flowerIds,
            List<BigDecimal> quantities
        );
    
    List<SalesHead> getBillsByDate(LocalDate date);

    List<SalesHead> getBillsBetweenDates(LocalDate startDate, LocalDate endDate);
}