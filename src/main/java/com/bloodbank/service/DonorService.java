package com.bloodbank.service;

import com.bloodbank.model.Donor;
import com.bloodbank.repository.DonorRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class DonorService {

    @Autowired
    private DonorRepository donorRepository;

    public void saveOrUpdate(Donor donor) {
        donorRepository.saveOrUpdate(donor);
    }

    public void delete(Long id) {
        donorRepository.delete(id);
    }

    public Donor getById(Long id) {
        return donorRepository.findById(id);
    }

    public Donor getByUserId(Long userId) {
        return donorRepository.findByUserId(userId);
    }

    public List<Donor> getAllDonors() {
        return donorRepository.findAll();
    }

    public List<Donor> searchByBloodGroup(String bloodGroup) {
        return donorRepository.findByBloodGroup(bloodGroup);
    }

    public void registerDonor(Donor donor) {
        donorRepository.saveOrUpdate(donor);
    }

    public long getTotalCount() {
        return donorRepository.countAll();
    }
}
