package com.artnest;


import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UpdateOrderStatusServlet")
public class UpdateOrderStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String orderId = request.getParameter("orderId");
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/artnest_db", "root", "root");
            
            PreparedStatement ps = con.prepareStatement("UPDATE orders SET status='Delivered' WHERE id=?");
            ps.setInt(1, Integer.parseInt(orderId));
            ps.executeUpdate();
            
            con.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
        
        // अपडेट झाल्यावर पुन्हा डॅशबोर्डवर पाठवणे
        response.sendRedirect("admin_orders.jsp");
    }
}