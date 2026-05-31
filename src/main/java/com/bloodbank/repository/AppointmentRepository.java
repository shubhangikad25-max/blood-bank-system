package com.bloodbank.repository;

import com.bloodbank.model.Appointment;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class AppointmentRepository {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(Appointment appointment) {
        getSession().saveOrUpdate(appointment);
    }

    public Appointment findById(Long id) {
        return getSession().get(Appointment.class, id);
    }

    public List<Appointment> findAll() {
        return getSession()
            .createQuery("SELECT a FROM Appointment a JOIN FETCH a.donor ORDER BY a.date DESC", Appointment.class)
            .list();
    }

    public List<Appointment> findByDonorId(Long donorId) {
        return getSession()
            .createQuery("SELECT a FROM Appointment a JOIN FETCH a.donor WHERE a.donor.id = :did ORDER BY a.date DESC", Appointment.class)
            .setParameter("did", donorId)
            .list();
    }

    public long countAll() {
        return (long) getSession()
            .createQuery("SELECT COUNT(a) FROM Appointment a")
            .uniqueResult();
    }

    public long countByStatus(String status) {
        return (long) getSession()
            .createQuery("SELECT COUNT(a) FROM Appointment a WHERE a.status = :status")
            .setParameter("status", status)
            .uniqueResult();
    }
}
