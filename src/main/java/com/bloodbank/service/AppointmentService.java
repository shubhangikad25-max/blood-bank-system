package com.bloodbank.service;

import com.bloodbank.model.Appointment;
import com.bloodbank.model.Donor;
import com.bloodbank.repository.AppointmentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Service
@Transactional
public class AppointmentService {

    @Autowired
    private AppointmentRepository appointmentRepository;

    @Autowired
    private BloodStockService stockService;

    @Autowired
    private DonorService donorService;

    public void saveOrUpdate(Appointment appointment) {
        appointmentRepository.saveOrUpdate(appointment);
    }

    public Appointment getById(Long id) {
        return appointmentRepository.findById(id);
    }

    public List<Appointment> getAllAppointments() {
        return appointmentRepository.findAll();
    }

    public List<Appointment> getByDonorId(Long donorId) {
        return appointmentRepository.findByDonorId(donorId);
    }

    public long getTotalCount() {
        return appointmentRepository.countAll();
    }

    public long getCountByStatus(String status) {
        return appointmentRepository.countByStatus(status);
    }

    public void processAppointment(Long id, String status, String adminNote) {
        Appointment appointment = getById(id);
        if (appointment == null) return;

        appointment.setStatus(status);
        if (adminNote != null && !adminNote.trim().isEmpty()) {
            appointment.setAdminNote(adminNote.trim());
        }
        saveOrUpdate(appointment);

        // When completed: add stock + update donor stats
        if ("COMPLETED".equals(status)) {
            Donor donor = appointment.getDonor();
            stockService.addStock(donor.getBloodGroup(), 1);

            // Update donation count and dates
            int count = donor.getDonationCount() == null ? 0 : donor.getDonationCount();
            donor.setDonationCount(count + 1);
            donor.setLastDonationDate(appointment.getDate());
            // Donor must wait 90 days before next donation
            donor.setNextEligibleDate(appointment.getDate().plusDays(90));
            donorService.saveOrUpdate(donor);
        }
    }
}
