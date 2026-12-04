
package com.luminar.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.luminar.entity.Flower;
import com.luminar.entity.FlowerRate;
import com.luminar.repository.FlowerRateRepository;

@Service
public class FlowerRateServiceImpl implements FlowerRateService {

    @Autowired
    private FlowerRateRepository flowerRateRepository;

    public FlowerRate saveFlowerRate(FlowerRate flowerRate) {
        return flowerRateRepository.save(flowerRate);
    }

    public FlowerRate getLatestRate(Flower flower) {

        List<FlowerRate> rates =
                flowerRateRepository.findByFlowerOrderByDateFlowerRateDesc(flower);

        if (rates.isEmpty()) {
            return null;
        }

        return rates.get(0);
    }

	@Override
	@Transactional
	public void deleteRatesByFlower(Flower flower) {
		 flowerRateRepository.deleteByFlower(flower);
		
	}
}
