<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.b2b.models.UserModel" %>
<%@ page import="com.b2b.models.RestaurantModel" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Byte2Bite - Home</title>
<style>
    body {
        font-family: 'Segoe UI', Arial, sans-serif;
        background: #F5F5F5;
        margin: 0;
        padding: 0;
        color: #333;
    }

    /* Header */
    header {
        background: #fff;
        padding: 12px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        position: sticky;
        top: 0;
        z-index: 100;
    }
    .logo-box {
        display: flex;
        align-items: center;
        gap: 10px;
    }
    .logo-box img {
        height: 40px;
        width: auto;
    }
    .logo-box h2 {
        margin: 0;
        font-size: 22px;
        color: #A30034;
        font-weight: 700;
        font-family: serif;
    }

    /* Navigation */
    nav {
        display: flex;
        gap: 18px;
        align-items: center;
    }
    nav span {
        font-weight: 600;
        color: #444;
        margin-right: 8px;
    }
    nav a {
        text-decoration: none;
        color: #A30034;
        font-weight: 600;
        padding: 8px 14px;
        border-radius: 6px;
        transition: all 0.2s ease;
    }
    nav a:hover {
        background: #A30034;
        color: #fff;
    }

    /* Container */
    .container {
        width: 90%;
        margin: 30px auto;
    }
    .container h2 {
        margin-bottom: 20px;
        font-size: 24px;
        font-weight: 700;
        color: #333;
    }

    /* Restaurants grid */
    .restaurants {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
        gap: 22px;
    }

    /* Restaurant Card */
    .restaurant-card {
        background: #fff;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        overflow: hidden;
        transition: transform 0.25s ease, box-shadow 0.25s ease;
        display: flex;
        flex-direction: column;
    }
    .restaurant-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    }
    .restaurant-card img {
    width: 100%;
    height: 200px;   /* increase height */
    object-fit: cover;
    border-bottom: 1px solid #eee; /* optional, for separation */
}

    .restaurant-card h3 {
        margin: 12px 0 6px;
        font-size: 18px;
        color: #A30034;
    }
    .restaurant-card p {
        margin: 4px 0;
        color: #666;
        font-size: 14px;
    }
    .restaurant-card a {
        margin-top: auto;
        display: inline-block;
        padding: 8px 12px;
        background: #A30034;
        color: white;
        border-radius: 6px;
        text-decoration: none;
        font-size: 14px;
        font-weight: 600;
        transition: background 0.2s ease;
    }
    .restaurant-card a:hover {
        background: #7a0026;
    }
    footer {
    background:  white;   /* primary reddish */
    color: #A30034;
    text-align: center;
    padding: 15px 0;
    margin-top: 40px;
    font-size: 14px;
    letter-spacing: 1px;
}
    
</style>
</head>
<body>

<%
    UserModel currentUser = (UserModel) session.getAttribute("loggedUser");
    if (currentUser == null) {
        currentUser = (UserModel) session.getAttribute("userOtp");
    }
%>

<!-- Header -->
<header>
    <div class="logo-box">
        <img src="images/logo.png" alt="Byte2Bite Logo">
        <h2>Byte2Bite</h2>
    </div>
    <nav>
        <% if (currentUser != null) { %>
            <span>Welcome, <%= currentUser.getUsername() %>!</span>
            <a href="homeServlet">Home</a>
            <a href="cart.jsp">View Cart</a>
            <a href="orderHistoryServlet">Order History</a>
            <a href="logoutServlet">Logout</a>
        <% } else { %>
            <a href="login.jsp">Login</a>
            <a href="signIn.jsp">Register</a>
        <% } %>
    </nav>
</header>

<!-- Content -->
<div class="container">
    <%
        List<RestaurantModel> restaurants = (List<RestaurantModel>) session.getAttribute("restaurants");
        if (restaurants != null && !restaurants.isEmpty()) {
    %>
        <h2>Restaurants For You</h2>
        <div class="restaurants">
        <% for (RestaurantModel restaursnt : restaurants) { %>
            <div class="restaurant-card">
                <img src="<%= restaursnt.getImgagePath() %>" alt="Image of <%= restaursnt.getRestaurantName() %>">
                <div style="padding: 12px;">
                    <h3><%= restaursnt.getRestaurantName() %></h3>
                    <p><%= restaursnt.getCuisineType() %> &bull; <%= restaursnt.getDeliveryTime() %> mins</p>
                    <p>&#9733; <%= (float) restaursnt.getRatings() %> / 5</p>
                    <a href="menuServlet?restId=<%= restaursnt.getRestaurantId() %>&restName=<%= restaursnt.getRestaurantName() %>">
                        View Menu
                    </a>
                </div>
            </div>
        <% } %>
        </div>
    <% } else { %>
        <h2>No restaurants found</h2>
    <% } %>
</div>
<footer>
    <p>© 2025 Byte2Bite. All rights reserved.</p>
</footer>

</body>
</html>
