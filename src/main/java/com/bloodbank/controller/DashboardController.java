package com.bloodbank.controller;

import com.bloodbank.model.Donor;
import com.bloodbank.model.Patient;
import com.bloodbank.model.User;
import com.bloodbank.repository.ReportJdbcRepository;
import com.bloodbank.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

@Controller
public class DashboardController {

    @Autowired private BloodStockService      stockService;
    @Autowired private ReportJdbcRepository   reportRepo;
    @Autowired private DonorService           donorService;
    @Autowired private PatientService         patientService;
    @Autowired private AppointmentService     appointmentService;
    @Autowired private RequestService         requestService;
    @Autowired private DonationCampService    campService;

    @GetMapping({"/", "/dashboard"})
    public String dashboard(HttpSession session, Model model) {
        String role = (String) session.getAttribute("userRole");

        if ("DONOR".equals(role)) {
            return donorDashboard(session, model);
        } else if ("PATIENT".equals(role)) {
            return patientDashboard(session, model);
        } else {
            return adminDashboard(model);
        }
    }

    private String adminDashboard(Model model) {
        stockService.initializeDefaults();

        // Stats
        model.addAttribute("totalDonors",       donorService.getTotalCount());
        model.addAttribute("totalPatients",      patientService.getTotalCount());
        model.addAttribute("totalAppointments",  appointmentService.getTotalCount());
        model.addAttribute("pendingAppointments",appointmentService.getCountByStatus("PENDING"));
        model.addAttribute("pendingRequests",    requestService.getCountByStatus("PENDING"));

        // Summary table
        List<Map<String, Object>> summary = reportRepo.getSummaryReport();
        model.addAttribute("summary", summary);

        // Blood stock for chart
        model.addAttribute("allStocks", stockService.getAllStock());

        // Emergency requests
        model.addAttribute("emergencyRequests", requestService.getEmergencyRequests());

        // Upcoming camps
        model.addAttribute("upcomingCamps", campService.getUpcomingCamps());

        return "adminDashboard";
    }

    private String donorDashboard(HttpSession session, Model model) {
        Object userObj = session.getAttribute("user");
        if (userObj instanceof User) {
            User user = (User) userObj;
            Donor donor = donorService.getByUserId(user.getId());
            if (donor != null) {
                model.addAttribute("donor", donor);
                model.addAttribute("appointments", appointmentService.getByDonorId(donor.getId()));
            }
        }
        model.addAttribute("upcomingCamps", campService.getUpcomingCamps());
        model.addAttribute("allStocks",     stockService.getAllStock());
        return "donorDashboard";
    }

    private String patientDashboard(HttpSession session, Model model) {
        Object userObj = session.getAttribute("user");
        if (userObj instanceof User) {
            User user = (User) userObj;
            Patient patient = patientService.getByUserId(user.getId());
            if (patient != null) {
                model.addAttribute("patient", patient);
                model.addAttribute("myRequests", requestService.getByPatientId(patient.getId()));
            }
        }
        model.addAttribute("allStocks", stockService.getAllStock());
        return "patientDashboard";
    }
}
