package com.bloodbank.repository;

import com.bloodbank.model.Donor;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class DonorRepository {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(Donor donor) {
        getSession().saveOrUpdate(donor);
    }

    public void delete(Long id) {
        Donor donor = getSession().get(Donor.class, id);
        if (donor != null) getSession().delete(donor);
    }

    public Donor findById(Long id) {
        return getSession().get(Donor.class, id);
    }

    public Donor findByUserId(Long userId) {
        List<Donor> list = getSession()
            .createQuery("FROM Donor WHERE user.id = :uid", Donor.class)
            .setParameter("uid", userId)
            .list();
        return list.isEmpty() ? null : list.get(0);
    }

    public List<Donor> findAll() {
        return getSession().createQuery("FROM Donor", Donor.class).list();
    }

    public List<Donor> findByBloodGroup(String bloodGroup) {
        return getSession()
            .createQuery("FROM Donor WHERE bloodGroup = :bg", Donor.class)
            .setParameter("bg", bloodGroup)
            .list();
    }

    public long countAll() {
        return (long) getSession()
            .createQuery("SELECT COUNT(d) FROM Donor d")
            .uniqueResult();
    }
}
