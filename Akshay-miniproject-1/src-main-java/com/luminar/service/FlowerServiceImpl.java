package com.luminar.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.luminar.entity.Flower;
import com.luminar.repository.FlowerRepository;
@Service
public class FlowerServiceImpl implements FlowerService{

	@Autowired
	private FlowerRepository flowerRepository;
	@Override
	public Flower saveFlower(Flower flower) {
		
		return flowerRepository.save(flower);
	}

	@Override
	public List<Flower> getAllFlowers() {
		
		return flowerRepository.findAll();
	}

	@Override
	public Flower getFlowerById(Integer id) {
		
		return flowerRepository.findById(id).orElse(null);
	}

	@Override
	public Flower updateFlower(Flower flower) {
		
		return flowerRepository.save(flower);
	}

	@Override
	public void deleteFlower(Flower flower) {
		flowerRepository.delete(flower);
		
	}

	

}
