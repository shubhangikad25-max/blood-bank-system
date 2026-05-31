package com.bloodbank.service;

import com.bloodbank.model.BloodStock;
import com.bloodbank.repository.BloodStockRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class BloodStockService {

    @Autowired
    private BloodStockRepository stockRepository;

    public void saveOrUpdate(BloodStock stock) {
        stockRepository.saveOrUpdate(stock);
    }

    public List<BloodStock> getAllStock() {
        return stockRepository.findAll();
    }

    public BloodStock getStockByGroup(String bloodGroup) {
        return stockRepository.findByGroup(bloodGroup);
    }

    public void initializeDefaults() {
        String[] groups = {"A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"};
        for (String group : groups) {
            BloodStock stock = stockRepository.findByGroup(group);
            if (stock == null) {
                stockRepository.saveOrUpdate(new BloodStock(group, 0));
            }
        }
    }

    public boolean deductStock(String bloodGroup, int units) {
        BloodStock stock = stockRepository.findByGroup(bloodGroup);
        if (stock != null && stock.getUnits() >= units) {
            stock.setUnits(stock.getUnits() - units);
            stockRepository.saveOrUpdate(stock);
            return true;
        }
        return false;
    }

    public void addStock(String bloodGroup, int units) {
        BloodStock stock = stockRepository.findByGroup(bloodGroup);
        if (stock != null) {
            stock.setUnits(stock.getUnits() + units);
            stockRepository.saveOrUpdate(stock);
        }
    }
}
