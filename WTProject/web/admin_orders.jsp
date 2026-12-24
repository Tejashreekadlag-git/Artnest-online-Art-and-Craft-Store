<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - ArtNest</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 style="color: #6f42c1;">Admin Dashboard - Order Tracking</h2>
            <a href="index.jsp" class="btn btn-outline-secondary">Home</a>
        </div>

        <div class="card shadow p-4" style="border-radius: 12px;">
            <div class="table-responsive">
                <table class="table table-bordered table-striped align-middle">
                    <thead class="table-dark" style="background-color: #6f42c1;">
                        <tr>
                            <th>Order ID</th>
                            <th>Customer Name</th>
                            <th>Mobile</th>
                            <th>Address</th>
                            <th>Payment</th>
                            <th>Total Amount</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                // तुमच्या डेटाबेसचे नाव, युजरनेम आणि पासवर्ड इथे टाка
                                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/artnest_db", "root", "root");
                                Statement stmt = con.createStatement();
                                ResultSet rs = stmt.executeQuery("SELECT * FROM orders");
                                
                                while(rs.next()) {
                                    String status = rs.getString("status");
                        %>
                        <tr>
                            <td><%= rs.getInt("id") %></td>
                            <td><%= rs.getString("customer_name") %></td>
                            <td><%= rs.getString("mobile") %></td>
                            <td><%= rs.getString("address") %></td>
                            <td><%= rs.getString("payment_method") %></td>
                            <td>₹<%= rs.getDouble("total_amount") %></td>
                            <td><%= rs.getString("order_date") %></td>
                            <td>
                                <% if("Delivered".equals(status)) { %>
                                    <span class="badge bg-success">Delivered</span>
                                <% } else { %>
                                    <span class="badge bg-warning text-dark">Pending</span>
                                <% } %>
                            </td>
                            <td>
                                <% if(!"Delivered".equals(status)) { %>
                                <form action="UpdateOrderStatusServlet" method="POST" style="display:inline;">
                                    <input type="hidden" name="orderId" value="<%= rs.getInt("id") %>">
                                    <button type="submit" class="btn btn-sm text-white" style="background-color: #6f42c1;">Mark as Delivered</button>
                                </form>
                                <% } else { %>
                                    <span class="text-muted">Completed</span>
                                <% } %>
                            </td>
                        </tr>
                        <% 
                                }
                                con.close();
                            } catch(Exception e) {
                                out.println("<tr><td colspan='9' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</body>
</html>