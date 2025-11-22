<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*" %>
<%@ page import="com.b2b.models.MenuModel" %>
<%@ page import="com.b2b.models.UserModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Menu - Byte2Bite</title>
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
    .container h1 {
        margin-bottom: 20px;
        font-size: 26px;
        font-weight: 700;
        color: #A30034;
    }

    /* Menu Grid */
    .menu-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
        gap: 22px;
    }

    /* Menu Card */
    .menu-card {
        background: #fff;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        overflow: hidden;
        display: flex;
        flex-direction: column;
        transition: transform 0.25s ease, box-shadow 0.25s ease;
    }
    .menu-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    }
    .menu-card img {
        width: 100%;
        height: 200px;
        object-fit: contain;  /* Show full original image */
        background: #f5f5f5;
        padding: 5px;
    }
    .menu-card h3 {
        margin: 12px 0 6px;
        font-size: 18px;
        color: #A30034;
    }
    .menu-card p {
        margin: 4px 0;
        color: #666;
        font-size: 14px;
    }
    .menu-card form {
        margin-top: auto;
    }
    .menu-card input[type="number"] {
        width: 60px;
        padding: 5px;
        margin-right: 8px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    .menu-card input[type="submit"] {
        background: #A30034;
        color: white;
        border: none;
        padding: 6px 12px;
        border-radius: 6px;
        cursor: pointer;
        font-weight: 600;
    }
    .menu-card input[type="submit"]:hover {
        background: #7a0026;
    }

    footer {
        background: white;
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

<!-- Header with Navigation -->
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
            <a href="#">Order History</a>
            <a href="logoutServlet">Logout</a>
        <% } else { %>
            <a href="login.jsp">Login</a>
            <a href="signIn.jsp">Register</a>
        <% } %>
    </nav>
</header>

<div class="container">
    <%
        List<MenuModel> menus = (ArrayList<MenuModel>) session.getAttribute("menus"); 
        if(menus != null && !menus.isEmpty()) {
    %>
        <h1><%=session.getAttribute("restName")%> Menu</h1>
        <div class="menu-grid">
        <% for(MenuModel menu : menus) { %>
            <div class="menu-card">
                <img src="<%=menu.getImagePath()%>" alt="Image of <%=menu.getItemName()%>">
                <div style="padding: 12px;">
                    <h3><%=menu.getItemName()%></h3>
                    <p><%=menu.getDescription()%></p>
                    <p><b>&#8377;<%=menu.getPrice()%></b></p>
                    <form action="cartServlet">
                        <input type="hidden" name="itemId" value="<%=menu.getMenuId()%>">
                        Quantity: <input type="number" value="1" min="1" name="quantity">
                        <input type="hidden" name="action" value="add">
                        <input type="submit" value="Add to Cart">
                    </form>
                </div>
            </div>
        <% } %>
        </div>
    <% } else { %>
        <h2>No menu items found</h2>
    <% } %>
</div>

<footer>
    <p>© 2025 Byte2Bite. All rights reserved.</p>
</footer>

</body>
</html>
