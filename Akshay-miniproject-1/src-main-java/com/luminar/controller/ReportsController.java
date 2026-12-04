
package com.luminar.controller;

import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.service.SalesService;

@Controller
@RequestMapping("/reports")
public class ReportsController {

    @Autowired
    private SalesService saleService;

    @GetMapping
    public ModelAndView reportsHome() {
        return new ModelAndView("reports/index");
    }

    @GetMapping("/daily")
    public ModelAndView dailyReport(@RequestParam("date") LocalDate date) {

        ModelAndView mav = new ModelAndView("reports/daily");

        mav.addObject("bills", saleService.getBillsByDate(date));
        mav.addObject("selectedDate", date);

        return mav;
    }
}
