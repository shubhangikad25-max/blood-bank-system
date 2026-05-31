package com.bloodbank.repository;

import com.bloodbank.model.User;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class UserRepository {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(User user) {
        getSession().saveOrUpdate(user);
    }

    public User findByUsername(String username) {
        List<User> users = getSession()
                .createQuery("FROM User WHERE username = :username", User.class)
                .setParameter("username", username)
                .list();
        return users.isEmpty() ? null : users.get(0);
    }
}
