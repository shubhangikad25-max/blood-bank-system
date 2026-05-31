package com.bloodbank.controller;

import com.bloodbank.model.Appointment;
import com.bloodbank.model.Donor;
import com.bloodbank.service.AppointmentService;
import com.bloodbank.service.DonorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;

@Controller
@RequestMapping("/appointment")
public class AppointmentController {

    @Autowired private AppointmentService appointmentService;
    @Autowired private DonorService       donorService;

    @GetMapping
    public String listAppointments(Model model) {
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        model.addAttribute("donors",       donorService.getAllDonors());
        return "appointment";
    }

    @PostMapping("/add")
    public String addAppointment(
            @RequestParam("donorId") Long donorId,
            @RequestParam("date") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date,
            RedirectAttributes ra) {

        Donor donor = donorService.getById(donorId);
        if (donor == null) {
            ra.addFlashAttribute("error", "Donor not found.");
            return "redirect:/appointment";
        }
        // Check next eligible date
        if (donor.getNextEligibleDate() != null && date.isBefore(donor.getNextEligibleDate())) {
            ra.addFlashAttribute("error", "Donor is not eligible to donate until " + donor.getNextEligibleDate());
            return "redirect:/appointment";
        }
        Appointment appt = new Appointment();
        appt.setDonor(donor);
        appt.setDate(date);
        appt.setStatus("PENDING");
        appointmentService.saveOrUpdate(appt);
        ra.addFlashAttribute("success", "Appointment scheduled successfully.");
        return "redirect:/appointment";
    }

    @PostMapping("/process/{id}")
    public String processAppointment(
            @PathVariable("id") Long id,
            @RequestParam("status") String status,
            @RequestParam(value = "adminNote", required = false) String adminNote,
            RedirectAttributes ra) {
        appointmentService.processAppointment(id, status, adminNote);
        ra.addFlashAttribute("success", "Appointment " + status.toLowerCase() + " successfully.");
        return "redirect:/appointment";
    }
}
