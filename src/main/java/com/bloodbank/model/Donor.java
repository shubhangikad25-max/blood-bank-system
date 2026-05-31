package com.bloodbank.model;

import javax.persistence.*;
import java.time.LocalDate;
import java.util.List;

@Entity
@Table(name = "donors")
public class Donor {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private Integer age;

    @Column(name = "blood_group")
    private String bloodGroup;

    private String contact;
    private String disease;
    private Boolean eligible;

    @Column(name = "donation_count")
    private Integer donationCount = 0;

    @Column(name = "last_donation_date")
    private LocalDate lastDonationDate;

    @Column(name = "next_eligible_date")
    private LocalDate nextEligibleDate;

    @OneToMany(mappedBy = "donor", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Appointment> appointments;

    @OneToOne(cascade = CascadeType.ALL, fetch = FetchType.EAGER)
    @JoinColumn(name = "user_id", referencedColumnName = "id")
    private User user;

    public Donor() {}

    // Badge logic based on donation count
    public String getBadge() {
        if (donationCount == null || donationCount < 3) return "New Donor";
        else if (donationCount < 6) return "Silver Donor";
        else if (donationCount < 10) return "Gold Donor";
        else return "Platinum Donor";
    }

    public String getBadgeColor() {
        if (donationCount == null || donationCount < 3) return "secondary";
        else if (donationCount < 6) return "info";
        else if (donationCount < 10) return "warning";
        else return "danger";
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public Integer getAge() { return age; }
    public void setAge(Integer age) { this.age = age; }

    public String getBloodGroup() { return bloodGroup; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }

    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }

    public String getDisease() { return disease; }
    public void setDisease(String disease) { this.disease = disease; }

    public Boolean getEligible() { return eligible; }
    public void setEligible(Boolean eligible) { this.eligible = eligible; }

    public Integer getDonationCount() { return donationCount == null ? 0 : donationCount; }
    public void setDonationCount(Integer donationCount) { this.donationCount = donationCount; }

    public LocalDate getLastDonationDate() { return lastDonationDate; }
    public void setLastDonationDate(LocalDate lastDonationDate) { this.lastDonationDate = lastDonationDate; }

    public LocalDate getNextEligibleDate() { return nextEligibleDate; }
    public void setNextEligibleDate(LocalDate nextEligibleDate) { this.nextEligibleDate = nextEligibleDate; }

    public List<Appointment> getAppointments() { return appointments; }
    public void setAppointments(List<Appointment> appointments) { this.appointments = appointments; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }
}
