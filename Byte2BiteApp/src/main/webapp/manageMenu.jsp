<%@page import="com.b2b.daoimpl.MenuDAOImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.b2b.models.*,com.b2b.dao.MenuDAO, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Manage Menu - Byte2Bite</title>

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Arial, sans-serif;
        background-color: #f7f9fc;
        display: flex;
        justify-content: center;
        align-items: flex-start;
        min-height: 100vh;
        padding: 40px 0;
    }

    .container {
        background: #fff;
        width: 85%;
        max-width: 1100px;
        border-radius: 12px;
        box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
        padding: 30px 40px;
    }

    h2, h3 {
        text-align: center;
        color: #A30034;
        margin-bottom: 25px;
    }

    form {
        text-align: center;
        margin-bottom: 30px;
    }

    select {
        padding: 10px 15px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 15px;
        width: 250px;
        outline: none;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
        text-align: left;
        border-radius: 10px;
        overflow: hidden;
    }

    th {
        background-color: #A30034;
        color: white;
        padding: 14px;
        font-weight: 600;
    }

    td {
        background: #fff;
        padding: 12px;
        border-bottom: 1px solid #ddd;
    }

    tr:nth-child(even) td {
        background: #fbeaec;
    }

    img {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }

    .no-image {
        color: #888;
        font-style: italic;
    }

    .back-btn {
        display: inline-block;
        background-color: #A30034;
        color: white;
        padding: 10px 25px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: bold;
        margin-top: 25px;
        transition: 0.3s;
    }

    .back-btn:hover {
        background-color: #7a0026;
    }
</style>
</head>

<body>

<div class="container">
    <h2>Manage Menu</h2>

    <%
        List<RestaurantModel> restaurants = (List<RestaurantModel>) session.getAttribute("adminRestaurants");
    %>

    <form action="manageMenu.jsp" method="get">
        <select name="restaurantId" onchange="this.form.submit()">
            <option value="">-- Select Restaurant --</option>
            <% if (restaurants != null) {
                for (RestaurantModel r : restaurants) { %>
                    <option value="<%= r.getRestaurantId() %>"
                        <%= (request.getParameter("restaurantId") != null 
                            && Integer.parseInt(request.getParameter("restaurantId")) == r.getRestaurantId()) 
                            ? "selected" : "" %>>
                        <%= r.getRestaurantName() %>
                    </option>
            <%  } } %>
        </select>
    </form>

    <%
        if (request.getParameter("restaurantId") != null) {
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            MenuDAOImpl mdi = new MenuDAOImpl();
            List<MenuModel> menus = mdi.getMenuOnRestId(restaurantId);
    %>
        <h3>Menu Items</h3>
        <table>
            <tr>
                <th>Item Name</th>
                <th>Price</th>
                <th>Description</th>
                <th>Image</th>
            </tr>
            <% for (MenuModel m : menus) { %>
                <tr>
                    <td><%= m.getItemName() %></td>
                    <td>₹<%= m.getPrice() %></td>
                    <td><%= m.getDescription() %></td>
                    <td>
                        <% if (m.getImagePath() != null && !m.getImagePath().isEmpty()) { %>
                            <img src="<%= m.getImagePath() %>" alt="Item Image">
                        <% } else { %>
                            <span class="no-image">No Image</span>
                        <% } %>
                    </td>
                </tr>
            <% } %>
        </table>
    <% } %>

    <div style="text-align:center;">
        <a href="adminDashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>
    </div>
</div>

</body>
</html>
