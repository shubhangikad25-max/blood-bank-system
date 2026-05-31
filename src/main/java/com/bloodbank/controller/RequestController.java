package com.bloodbank.controller;

import com.bloodbank.model.Patient;
import com.bloodbank.model.Request;
import com.bloodbank.model.User;
import com.bloodbank.service.PatientService;
import com.bloodbank.service.RequestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/request")
public class RequestController {

    @Autowired private RequestService requestService;
    @Autowired private PatientService patientService;

    @GetMapping
    public String listRequests(Model model) {
        model.addAttribute("requests",  requestService.getAllRequests());
        model.addAttribute("patients",  patientService.getAllPatients());
        return "request";
    }

    @PostMapping("/add")
    public String addRequest(
            @RequestParam("patientId")  Long    patientId,
            @RequestParam("bloodGroup") String  bloodGroup,
            @RequestParam("urgency")    String  urgency,
            @RequestParam(value = "isEmergency", required = false) Boolean isEmergency,
            RedirectAttributes ra) {

        Patient patient = patientService.getById(patientId);
        if (patient != null) {
            Request req = new Request();
            req.setPatient(patient);
            req.setBloodGroup(bloodGroup);
            req.setUrgency(urgency);
            req.setStatus("PENDING");
            req.setIsEmergency(isEmergency != null && isEmergency);
            requestService.saveOrUpdate(req);
            ra.addFlashAttribute("success", "Blood request submitted successfully.");
        }
        return "redirect:/request";
    }

    // Patient self-request from patient dashboard
    @PostMapping("/patient/add")
    public String patientAddRequest(
            @RequestParam("bloodGroup") String  bloodGroup,
            @RequestParam("urgency")    String  urgency,
            @RequestParam(value = "isEmergency", required = false) Boolean isEmergency,
            HttpSession session,
            RedirectAttributes ra) {

        Object userObj = session.getAttribute("user");
        if (userObj instanceof User) {
            Patient patient = patientService.getByUserId(((User) userObj).getId());
            if (patient != null) {
                Request req = new Request();
                req.setPatient(patient);
                req.setBloodGroup(bloodGroup);
                req.setUrgency(urgency);
                req.setStatus("PENDING");
                req.setIsEmergency(isEmergency != null && isEmergency);
                requestService.saveOrUpdate(req);
                ra.addFlashAttribute("success", "Your blood request has been submitted.");
            }
        }
        return "redirect:/dashboard";
    }

    @GetMapping("/process/{id}")
    public String processRequest(
            @PathVariable("id") Long id,
            @RequestParam("action") String action,
            RedirectAttributes ra) {
        String message = requestService.processRequest(id, action);
        ra.addFlashAttribute("message", message);
        return "redirect:/request";
    }
}
