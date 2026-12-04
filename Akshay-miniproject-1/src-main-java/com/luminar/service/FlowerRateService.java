package com.luminar.service;

import com.luminar.entity.Flower;
import com.luminar.entity.FlowerRate;

public interface FlowerRateService {

    FlowerRate saveFlowerRate(FlowerRate flowerRate);

    FlowerRate getLatestRate(Flower flower);
    void deleteRatesByFlower(Flower flower);
    

}
