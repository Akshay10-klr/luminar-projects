package com.luminar.controller;

import java.math.BigDecimal;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.entity.Flower;
import com.luminar.entity.Stock;
import com.luminar.service.FlowerService;
import com.luminar.service.StockService;

@Controller
@RequestMapping("/stocks")
public class StockController {

    @Autowired
    private StockService stockService;

    @Autowired
    private FlowerService flowerService;

    // Display all stocks
    @GetMapping
    public ModelAndView viewStocks() {

        ModelAndView mav = new ModelAndView("stocks/list");

        mav.addObject("stocks", stockService.getAllStocks());

        return mav;
    }

    // Display add stock form
    @GetMapping("/add")
    public ModelAndView addStock() {

        ModelAndView mav = new ModelAndView("stocks/add");

        mav.addObject("flowers", flowerService.getAllFlowers());

        return mav;
    }

    // Save stock
    @PostMapping("/save")
    public String saveStock(
            @RequestParam("flowerId") Integer flowerId,
            @RequestParam("quantityAvailable") BigDecimal quantityAvailable) {

        Flower flower = flowerService.getFlowerById(flowerId);

        if (flower != null) {

            Stock stock = new Stock();

            stock.setFlower(flower);
            stock.setQuantityAvailable(quantityAvailable);

            stockService.saveStock(stock);
        }

        return "redirect:/stocks";
    }

    // Display edit form
    @GetMapping("/update/{id}")
    public ModelAndView editStock(@PathVariable("id") Integer id) {

        ModelAndView mav = new ModelAndView("stocks/edit");

        Stock stock = stockService.getStockById(id);

        if (stock == null) {
            return new ModelAndView("redirect:/stocks");
        }

        mav.addObject("stock", stock);

        return mav;
    }

    // Update stock
    @PostMapping("/update")
    public String updateStock(
            @RequestParam("stockId") Integer id,
            @RequestParam("quantityAvailable") BigDecimal quantityAvailable) {

        Stock stock = stockService.getStockById(id);

        if (stock != null) {
            stock.setQuantityAvailable(quantityAvailable);
            stockService.updateStock(stock);
        }

        return "redirect:/stocks";
    }
 // Delete stock
    @GetMapping("/delete/{id}")
    public String deleteStock(@PathVariable("id") Integer id) {

        Stock stock = stockService.getStockById(id);

        if (stock != null) {
            stockService.deleteStock(stock);
        }

        return "redirect:/stocks";
    }
}