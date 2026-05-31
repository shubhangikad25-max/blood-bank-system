package com.bloodbank.repository;

import com.bloodbank.model.Patient;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PatientRepository {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(Patient patient) {
        getSession().saveOrUpdate(patient);
    }

    public void delete(Long id) {
        Patient p = getSession().get(Patient.class, id);
        if (p != null) getSession().delete(p);
    }

    public Patient findById(Long id) {
        return getSession().get(Patient.class, id);
    }

    public Patient findByUserId(Long userId) {
        List<Patient> list = getSession()
            .createQuery("FROM Patient WHERE user.id = :uid", Patient.class)
            .setParameter("uid", userId)
            .list();
        return list.isEmpty() ? null : list.get(0);
    }

    public List<Patient> findAll() {
        return getSession().createQuery("FROM Patient", Patient.class).list();
    }

    public long countAll() {
        return (long) getSession()
            .createQuery("SELECT COUNT(p) FROM Patient p")
            .uniqueResult();
    }
}
