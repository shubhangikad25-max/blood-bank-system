package com.bloodbank.controller;

import com.bloodbank.model.DonationCamp;
import com.bloodbank.service.DonationCampService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;

@Controller
@RequestMapping("/camp")
public class CampController {

    @Autowired
    private DonationCampService campService;

    @GetMapping
    public String listCamps(Model model) {
        model.addAttribute("camps", campService.getAllCamps());
        return "camp";
    }

    @PostMapping("/add")
    public String addCamp(
            @RequestParam("name")        String    name,
            @RequestParam("location")    String    location,
            @RequestParam("date") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date,
            @RequestParam("organizer")   String    organizer,
            @RequestParam("contactInfo") String    contactInfo,
            @RequestParam(value = "description", required = false) String description,
            RedirectAttributes ra) {

        DonationCamp camp = new DonationCamp();
        camp.setName(name);
        camp.setLocation(location);
        camp.setDate(date);
        camp.setOrganizer(organizer);
        camp.setContactInfo(contactInfo);
        camp.setDescription(description);
        campService.saveOrUpdate(camp);
        ra.addFlashAttribute("success", "Donation camp added successfully.");
        return "redirect:/camp";
    }

    @GetMapping("/delete/{id}")
    public String deleteCamp(@PathVariable("id") Long id, RedirectAttributes ra) {
        campService.delete(id);
        ra.addFlashAttribute("success", "Camp deleted.");
        return "redirect:/camp";
    }
}
