package com.luminar.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.luminar.entity.Flower;
import com.luminar.entity.FlowerRate;

public interface FlowerRateRepository extends JpaRepository<FlowerRate,Integer>{
	 List<FlowerRate> findByFlowerOrderByDateFlowerRateDesc(Flower flower);
	 void deleteByFlower(Flower flower);
}
