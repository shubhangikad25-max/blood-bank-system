package com.bloodbank.service;

import com.bloodbank.model.Patient;
import com.bloodbank.repository.PatientRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class PatientService {

    @Autowired
    private PatientRepository patientRepository;

    public void saveOrUpdate(Patient patient) {
        patientRepository.saveOrUpdate(patient);
    }

    public void delete(Long id) {
        patientRepository.delete(id);
    }

    public Patient getById(Long id) {
        return patientRepository.findById(id);
    }

    public Patient getByUserId(Long userId) {
        return patientRepository.findByUserId(userId);
    }

    public List<Patient> getAllPatients() {
        return patientRepository.findAll();
    }

    public void registerPatient(Patient patient) {
        patientRepository.saveOrUpdate(patient);
    }

    public long getTotalCount() {
        return patientRepository.countAll();
    }
}
