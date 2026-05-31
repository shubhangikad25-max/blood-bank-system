package com.bloodbank.thread;

import com.bloodbank.model.BloodStock;
import com.bloodbank.model.Request;
import com.bloodbank.ws.AlertWebSocketHandler;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import javax.annotation.PreDestroy;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

@Component
public class AlertMonitorTask {

    @Autowired private SessionFactory        sessionFactory;
    @Autowired private AlertWebSocketHandler webSocketHandler;

    private ExecutorService  executorService;
    private volatile boolean running = true;

    @PostConstruct
    public void init() {
        executorService = Executors.newSingleThreadExecutor();
        executorService.submit(() -> {
            while (running) {
                try {
                    monitorSystem();
                    Thread.sleep(60000); // Check every 1 min
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    private void monitorSystem() {
        Session session = sessionFactory.openSession();
        try {
            // Low stock alerts
            List<BloodStock> stocks = session
                .createQuery("FROM BloodStock", BloodStock.class).list();
            for (BloodStock stock : stocks) {
                if (stock.getUnits() < 5) {
                    webSocketHandler.broadcast(
                        "Low Stock: Only " + stock.getUnits()
                        + " units left for blood group " + stock.getBloodGroup());
                }
            }

            // Urgent pending requests
            List<Request> urgent = session
                .createQuery(
                    "SELECT r FROM Request r JOIN FETCH r.patient " +
                    "WHERE r.status = 'PENDING' AND r.urgency = 'HIGH'", Request.class)
                .list();
            for (Request req : urgent) {
                String emergency = Boolean.TRUE.equals(req.getIsEmergency()) ? " [EMERGENCY]" : "";
                webSocketHandler.broadcast(
                    "Urgent Request" + emergency + ": Patient "
                    + req.getPatient().getName() + " needs "
                    + req.getBloodGroup() + " urgently!");
            }
        } finally {
            session.close();
        }
    }

    @PreDestroy
    public void cleanup() {
        running = false;
        if (executorService != null) executorService.shutdownNow();
    }
}
