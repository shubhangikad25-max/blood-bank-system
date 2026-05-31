package com.bloodbank.controller;

import com.bloodbank.service.BloodStockService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/stock")
public class StockController {

    @Autowired
    private BloodStockService stockService;

    @GetMapping
    public String viewStock(Model model) {
        model.addAttribute("stocks", stockService.getAllStock());
        return "stock";
    }
}
