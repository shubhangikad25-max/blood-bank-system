package com.bloodbank.repository;

import com.bloodbank.model.DonationCamp;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class DonationCampRepository {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(DonationCamp camp) {
        getSession().saveOrUpdate(camp);
    }

    public void delete(Long id) {
        DonationCamp camp = getSession().get(DonationCamp.class, id);
        if (camp != null) getSession().delete(camp);
    }

    public DonationCamp findById(Long id) {
        return getSession().get(DonationCamp.class, id);
    }

    public List<DonationCamp> findAll() {
        return getSession().createQuery("FROM DonationCamp ORDER BY date ASC", DonationCamp.class).list();
    }

    public List<DonationCamp> findUpcoming() {
        return getSession().createQuery(
            "FROM DonationCamp WHERE date >= CURRENT_DATE ORDER BY date ASC", DonationCamp.class).list();
    }
}
