package com.ecommerce.dao;

import com.ecommerce.models.Order;
import com.ecommerce.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.List;

public class OrderDAO {
    public void saveOrder(Order order) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.persist(order);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
    }

    public List<Order> getAllOrders() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // Fetch join to avoid LazyInitializationException in JSP
            return session.createQuery(
                "select o from Order o " +
                "join fetch o.customer " +
                "join fetch o.product " +
                "order by o.id", Order.class).list();
        }
    }
}
