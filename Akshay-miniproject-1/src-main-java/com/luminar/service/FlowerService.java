package com.luminar.service;

import java.util.List;

import com.luminar.entity.Flower;

public interface FlowerService {
	 Flower saveFlower(Flower flower);

	    List<Flower> getAllFlowers();

	    Flower getFlowerById(Integer id);

	    Flower updateFlower(Flower flower);

	    void deleteFlower(Flower flower);
}
