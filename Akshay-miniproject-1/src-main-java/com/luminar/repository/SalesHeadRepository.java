package com.luminar.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.luminar.entity.SalesHead;

public interface SalesHeadRepository extends JpaRepository<SalesHead,Integer> {


    List<SalesHead> findByBillDate(LocalDate billDate);

    List<SalesHead> findByBillDateBetween(LocalDate startDate, LocalDate endDate);
}
