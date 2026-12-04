
package com.luminar.controller;

import java.math.BigDecimal;
import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.entity.Flower;
import com.luminar.entity.FlowerRate;
import com.luminar.service.FlowerService;
import com.luminar.service.FlowerRateService;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/flowers")
public class FlowerController {

    @Autowired
    private FlowerService flowerService;

    @Autowired
    private FlowerRateService flowerRateService;

    // Display all flowers
    @GetMapping
    public ModelAndView viewFlowers() {

        ModelAndView mav = new ModelAndView("flowers/list");

        List<Flower> flowers = flowerService.getAllFlowers();

        List<Map<String, Object>> flowerRows = new ArrayList<>();

        for (Flower flower : flowers) {

            Map<String, Object> row = new HashMap<>();

            row.put("flower", flower);

            FlowerRate latestRate = flowerRateService.getLatestRate(flower);

            row.put("flowerRate",
                    latestRate != null ? latestRate.getFlowerRate() : null);

            flowerRows.add(row);
        }

        mav.addObject("flowerRows", flowerRows);

        return mav;
    }

    // Display Add Flower form
    @GetMapping("/add")
    public String addFlower() {
        return "flowers/add";
    }

    // Save flower and its initial price
    @PostMapping("/save")
    public String saveFlower(
            @RequestParam("flowerName") String flowerName,
            @RequestParam("flowerRate") BigDecimal flowerRate) {

        Flower flower = new Flower();
        flower.setFlowerName(flowerName);

        Flower savedFlower = flowerService.saveFlower(flower);

        FlowerRate rate = new FlowerRate();
        rate.setFlower(savedFlower);
        rate.setFlowerRate(flowerRate);
        rate.setDateFlowerRate(LocalDate.now());

        flowerRateService.saveFlowerRate(rate);

        return "redirect:/flowers";
    }

    // Display Edit Flower form
    @GetMapping("/update/{flowerId}")
    public ModelAndView updateFlower(
            @PathVariable("flowerId") Integer id) {

        ModelAndView mav = new ModelAndView("flowers/edit");

        Flower flower = flowerService.getFlowerById(id);

        if (flower == null) {
            return new ModelAndView("redirect:/flowers");
        }

        FlowerRate latestRate = flowerRateService.getLatestRate(flower);

        mav.addObject("flower", flower);
        mav.addObject("flowerRate",
                latestRate != null ? latestRate.getFlowerRate() : BigDecimal.ZERO);

        return mav;
    }

    // Save updated flower and price
    @PostMapping("/update")
    public String saveUpdatedFlower(
            @RequestParam("flowerId") Integer id,
            @RequestParam("flowerName") String flowerName,
            @RequestParam("flowerRate") BigDecimal flowerRate) {

        Flower flower = flowerService.getFlowerById(id);

        if (flower != null) {

            flower.setFlowerName(flowerName);
            flowerService.updateFlower(flower);

            FlowerRate latestRate = flowerRateService.getLatestRate(flower);

            if (latestRate == null ||
                    latestRate.getFlowerRate().compareTo(flowerRate) != 0) {

                FlowerRate newRate = new FlowerRate();
                newRate.setFlower(flower);
                newRate.setFlowerRate(flowerRate);
                newRate.setDateFlowerRate(LocalDate.now());

                flowerRateService.saveFlowerRate(newRate);
            }
        }

        return "redirect:/flowers";
    }

    @GetMapping("/delete/{id}")
    public String deleteFlower(@PathVariable("id") Integer id) {

        Flower flower = flowerService.getFlowerById(id);

        if (flower != null) {
            flowerRateService.deleteRatesByFlower(flower);
            flowerService.deleteFlower(flower);
        }

        return "redirect:/flowers";
    }
}
