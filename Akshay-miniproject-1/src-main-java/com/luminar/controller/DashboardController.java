package com.luminar.controller;

import java.math.BigDecimal;
import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.service.FlowerService;
import com.luminar.service.CustomerService;
import com.luminar.service.SalesService;
import com.luminar.service.StockService;

@Controller
public class DashboardController {

    @Autowired
    private FlowerService flowerService;

    @Autowired
    private CustomerService customerService;

    @Autowired
    private SalesService salesService;

    @Autowired
    private StockService stockService;

    @GetMapping("/")
    public ModelAndView dashboard() {

        ModelAndView mav = new ModelAndView("dashboard/index");

        // Total flowers
        mav.addObject("totalFlowers",
                flowerService.getAllFlowers().size());

        // Total customers
        mav.addObject("totalCustomers",
                customerService.getAllCustomers().size());

        // Today's bills
        mav.addObject("todayBills",
                salesService.getBillsByDate(LocalDate.now()).size());

        // Low stock items (below 1000 grams)
        long lowStockCount = stockService.getAllStocks()
                .stream()
                .filter(stock -> stock.getQuantityAvailable() != null
                        && stock.getQuantityAvailable()
                                .compareTo(new BigDecimal("1000")) < 0)
                .count();

        mav.addObject("lowStockItems", lowStockCount);

        return mav;
    }
}