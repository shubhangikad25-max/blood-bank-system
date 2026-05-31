package com.bloodbank.repository;

import com.bloodbank.model.Request;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class RequestRepository {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(Request request) {
        getSession().saveOrUpdate(request);
    }

    public Request findById(Long id) {
        return getSession().get(Request.class, id);
    }

    public List<Request> findAll() {
        return getSession()
            .createQuery("SELECT r FROM Request r JOIN FETCH r.patient ORDER BY r.requestedAt DESC", Request.class)
            .list();
    }

    public List<Request> findByPatientId(Long patientId) {
        return getSession()
            .createQuery("SELECT r FROM Request r JOIN FETCH r.patient WHERE r.patient.id = :pid ORDER BY r.requestedAt DESC", Request.class)
            .setParameter("pid", patientId)
            .list();
    }

    public List<Request> findByStatus(String status) {
        return getSession()
            .createQuery("SELECT r FROM Request r JOIN FETCH r.patient WHERE r.status = :status", Request.class)
            .setParameter("status", status)
            .list();
    }

    public List<Request> findEmergency() {
        return getSession()
            .createQuery("SELECT r FROM Request r JOIN FETCH r.patient WHERE r.isEmergency = true AND r.status = 'PENDING' ORDER BY r.requestedAt DESC", Request.class)
            .list();
    }

    public long countByStatus(String status) {
        return (long) getSession()
            .createQuery("SELECT COUNT(r) FROM Request r WHERE r.status = :status")
            .setParameter("status", status)
            .uniqueResult();
    }
}
