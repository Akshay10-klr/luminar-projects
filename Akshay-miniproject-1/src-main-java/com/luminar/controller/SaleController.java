package com.luminar.controller;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.entity.SalesHead;
import com.luminar.service.CustomerService;
import com.luminar.service.FlowerService;
import com.luminar.service.SalesService;

@Controller
@RequestMapping("/sales")
public class SaleController {

    @Autowired
    private SalesService saleService;

    @Autowired
    private CustomerService customerService;

    @Autowired
    private FlowerService flowerService;

    // Display all bills
    @GetMapping
    public ModelAndView viewBills() {

        ModelAndView mav = new ModelAndView("sales/list");

        mav.addObject("bills", saleService.getAllBills());

        return mav;
    }

    // Open create bill page
    @GetMapping("/add")
    public ModelAndView addBill() {

        ModelAndView mav = new ModelAndView("sales/add");

        mav.addObject("customers", customerService.getAllCustomers());
        mav.addObject("flowers", flowerService.getAllFlowers());

        return mav;
    }

    // Save bill
    @PostMapping("/save")
    public String saveBill(
            @RequestParam("customerId") Integer customerId,
            @RequestParam("flowerIds") List<Integer> flowerIds,
            @RequestParam("quantities") List<BigDecimal> quantities) {

        SalesHead salesHead = saleService.saveBill(
                customerId, flowerIds, quantities);

        return "redirect:/sales/view/" + salesHead.getBillNo();
    }

    // View a particular bill
    @GetMapping("/view/{id}")
    public ModelAndView viewBill(@PathVariable("id") Integer id) {

        SalesHead salesHead = saleService.getBillById(id);

        if (salesHead == null) {
            return new ModelAndView("redirect:/sales");
        }

        ModelAndView mav = new ModelAndView("sales/view");

        mav.addObject("salesHead", salesHead);

        return mav;
    }
}