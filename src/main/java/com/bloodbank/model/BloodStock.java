package com.bloodbank.model;

import javax.persistence.*;

@Entity
@Table(name = "blood_stock")
public class BloodStock {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "blood_group", unique = true)
    private String bloodGroup;

    private Integer units;

    public BloodStock() {}

    public BloodStock(String bloodGroup, Integer units) {
        this.bloodGroup = bloodGroup;
        this.units = units;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getBloodGroup() { return bloodGroup; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }

    public Integer getUnits() { return units; }
    public void setUnits(Integer units) { this.units = units; }
}
