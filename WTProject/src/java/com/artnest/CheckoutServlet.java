package com.artnest;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("customerName");
        String mobile = request.getParameter("mobile");
        String address = request.getParameter("address");
        String payment = request.getParameter("payment");
        String totalStr = request.getParameter("totalAmount");
        
        double total = 0;
        try {
            if(totalStr != null && !totalStr.isEmpty()) {
                total = Double.parseDouble(totalStr);
            }
        } catch(NumberFormatException e) {
            total = 0;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            // पासवर्ड रिकामा असेल तर "" ठेव, रूट असेल तर "root" ठेव
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/artnest_db", "root", "root");
            
            String sql = "INSERT INTO orders (customer_name, mobile, address, payment_method, total_amount, order_date, status) VALUES (?, ?, ?, ?, ?, NOW(), 'Pending')";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, mobile);
            pstmt.setString(3, address);
            pstmt.setString(4, payment);
            pstmt.setDouble(5, total);
            
            int i = pstmt.executeUpdate();
            
            if(i > 0) {
                out.println("<!DOCTYPE html><html><head><title>Order Success</title>");
                out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css' rel='stylesheet'></head>");
                out.println("<body class='bg-light text-center p-5'>");
                out.println("<div class='container bg-white p-5 rounded shadow' style='max-width: 600px;'>");
                out.println("<h2 class='text-success mb-3'>🎉 Order Placed Successfully!</h2>");
                out.println("<p>Thank you, <b>" + name + "</b>. Your order has been saved in the database.</p>");
                out.println("<p><b>Total Amount:</b> ₹" + total + "</p>");
                out.println("<a href='index.jsp' class='btn btn-primary mt-3'>Continue Shopping</a>");
                out.println("</div></body></html>");
            } else {
                out.println("<h3 class='text-danger'>Order failed to save. Please try again.</h3>");
            }
            conn.close();
            
        } catch(Exception e) {
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}