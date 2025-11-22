<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.b2b.models.OrderHistoryModel" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Orders.b2b</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        background: #F5F5F5; /* secondary */
    }

    header {
        background: #A30034; /* primary */
        color: white;
        padding: 15px;
        text-align: center;
    }

    header a {
        color: white;
        margin: 0 10px;
        text-decoration: none;
        font-weight: bold;
    }

    .container {
        max-width: 800px;
        margin: 30px auto;
        padding: 20px;
    }

    h1 {
        text-align: center;
        margin-bottom: 30px;
        color: #A30034; /* primary */
    }

    .order-card {
        background: white;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        padding: 20px;
        margin-bottom: 20px;
        border-left: 6px solid #A30034; /* primary */
        transition: transform 0.2s ease-in-out;
    }

    .order-card:hover {
        transform: translateY(-5px);
    }

    .order-header {
        display: flex;
        justify-content: space-between;
        font-size: 16px;
        margin-bottom: 10px;
        color: #333;
    }

    .order-header span {
        font-weight: bold;
    }

    .view-btn {
        display: inline-block;
        margin-top: 10px;
        padding: 8px 15px;
        background: #A30034; /* primary */
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 14px;
        transition: background 0.3s ease;
    }

    .view-btn:hover {
        background: #800029; /* darker shade of primary */
    }
</style>
</head>
<body>

<header>
    <a href="home.jsp">Home</a>
    <a href="logoutServlet">Logout</a>
</header>

<div class="container">
    <h1>Your Order History</h1>

    <%
        List<OrderHistoryModel> orders = (List<OrderHistoryModel>) session.getAttribute("orders");
        int i=1;

        if(orders != null && !orders.isEmpty()) {
            for(OrderHistoryModel order: orders) {
    %>
                <div class="order-card">
                    <div class="order-header">
                        <span>Order #<%=i%></span>
                        <span>Date: <%=order.getOrderDate()%></span>
                    </div>
                    <a class="view-btn" href="orderServlet?orderId=<%=order.getOrderId()%>">View Items</a>
                </div>
    <%
                i++;
            }
        } else {
    %>
            <h3 style="text-align:center; color: #777;">No Orders Found</h3>
    <%
        }
    %>
</div>

</body>
</html>
