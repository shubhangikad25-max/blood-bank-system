package com.bloodbank.controller;

import com.bloodbank.model.Donor;
import com.bloodbank.service.DonorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/donor")
public class DonorController {

    @Autowired
    private DonorService donorService;

    @GetMapping
    public String listDonors(Model model,
            @RequestParam(value = "searchGroup", required = false) String searchGroup) {

        if (searchGroup != null && !searchGroup.trim().isEmpty()) {
            model.addAttribute("donors", donorService.searchByBloodGroup(searchGroup.trim()));
        } else {
            model.addAttribute("donors", donorService.getAllDonors());
        }
        model.addAttribute("donor", new Donor());
        return "donor";
    }

    @PostMapping("/add")
    public String addDonor(@ModelAttribute("donor") Donor donor) {
        donorService.saveOrUpdate(donor);
        return "redirect:/donor";
    }

    @GetMapping("/delete/{id}")
    public String deleteDonor(@PathVariable("id") Long id) {
        donorService.delete(id);
        return "redirect:/donor";
    }
}
