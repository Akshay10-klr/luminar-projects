
package com.luminar.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.entity.Customer;
import com.luminar.service.CustomerService;

@Controller
@RequestMapping("/customers")
public class CustomerController {

    @Autowired
    private CustomerService customerService;

    // Display all customers
    @GetMapping
    public ModelAndView viewCustomers() {

        ModelAndView mav = new ModelAndView("customers/list");
        mav.addObject("customers", customerService.getAllCustomers());

        return mav;
    }

    // Display add customer form
    @GetMapping("/add")
    public String addCustomer() {
        return "customers/add";
    }

    // Save customer
    @PostMapping("/save")
    public String saveCustomer(@ModelAttribute Customer customer) {

        customerService.saveCustomer(customer);

        return "redirect:/customers";
    }

    // Display edit customer form
    @GetMapping("/update/{id}")
    public ModelAndView editCustomer(@PathVariable("id") Integer id) {

        Customer customer = customerService.getCustomerById(id);

        if (customer == null) {
            return new ModelAndView("redirect:/customers");
        }

        ModelAndView mav = new ModelAndView("customers/edit");
        mav.addObject("customer", customer);

        return mav;
    }

    // Update customer
    @PostMapping("/update")
    public String updateCustomer(@ModelAttribute Customer customer) {

        customerService.updateCustomer(customer);

        return "redirect:/customers";
    }

    // Delete customer
    @GetMapping("/delete/{id}")
    public String deleteCustomer(@PathVariable("id") Integer id) {

        Customer customer = customerService.getCustomerById(id);

        if (customer != null) {
            customerService.deleteCustomer(customer);
        }

        return "redirect:/customers";
    }
}
