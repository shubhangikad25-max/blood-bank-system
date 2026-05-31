package com.bloodbank.service;

import com.bloodbank.model.DonationCamp;
import com.bloodbank.repository.DonationCampRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class DonationCampService {

    @Autowired
    private DonationCampRepository campRepository;

    public void saveOrUpdate(DonationCamp camp) {
        campRepository.saveOrUpdate(camp);
    }

    public void delete(Long id) {
        campRepository.delete(id);
    }

    public DonationCamp getById(Long id) {
        return campRepository.findById(id);
    }

    public List<DonationCamp> getAllCamps() {
        return campRepository.findAll();
    }

    public List<DonationCamp> getUpcomingCamps() {
        return campRepository.findUpcoming();
    }
}
