package com.ecommerce.servlets;

import com.ecommerce.dao.OrderDAO;
import com.ecommerce.dao.CustomerDAO;
import com.ecommerce.dao.ProductDAO;
import com.ecommerce.models.Order;
import com.ecommerce.models.Customer;
import com.ecommerce.models.Product;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Date;
import java.util.List;

public class OrderServlet extends HttpServlet {
    private final OrderDAO orderDAO = new OrderDAO();
    private final CustomerDAO customerDAO = new CustomerDAO();
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Order> orders = orderDAO.getAllOrders();
        List<Customer> customers = customerDAO.getAllCustomers();
        List<Product> products = productDAO.getAllProducts();
        req.setAttribute("orders", orders);
        req.setAttribute("customers", customers);
        req.setAttribute("products", products);
        RequestDispatcher dispatcher = req.getRequestDispatcher("orders.jsp");
        dispatcher.forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String customerIdStr = req.getParameter("customerId");
        String productIdStr = req.getParameter("productId");
        if (customerIdStr != null && productIdStr != null) {
            int customerId = Integer.parseInt(customerIdStr);
            int productId = Integer.parseInt(productIdStr);
            Customer customer = customerDAO.getCustomer(customerId);
            Product product = productDAO.getProduct(productId);
            if (customer != null && product != null) {
                Order order = new Order(customer, product, new Date());
                orderDAO.saveOrder(order);
            }
        }
        resp.sendRedirect("orders");
    }
}
