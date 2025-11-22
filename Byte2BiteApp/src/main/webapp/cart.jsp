<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.b2b.models.Cart" %>
<%@ page import="java.util.*" %>
<%@ page import="com.b2b.models.CartItem" %>
<%@ page import="com.b2b.models.UserModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Cart - Byte2Bite</title>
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

    /* Cart Grid */
    .cart-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
        gap: 22px;
    }

    /* Cart Card */
    .cart-card {
        background: #fff;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        padding: 16px;
        display: flex;
        flex-direction: column;
        transition: transform 0.25s ease, box-shadow 0.25s ease;
    }
    .cart-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    }
    .cart-card h3 {
        margin: 8px 0;
        font-size: 18px;
        color: #A30034;
    }
    .cart-card p {
        margin: 4px 0;
        font-size: 14px;
        color: #555;
    }
    .cart-card form {
        margin-top: 10px;
    }
    .cart-card input[type="number"] {
        width: 60px;
        padding: 5px;
        margin-right: 8px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    .cart-card input[type="submit"] {
        background: #A30034;
        color: white;
        border: none;
        padding: 6px 12px;
        border-radius: 6px;
        cursor: pointer;
        font-weight: 600;
        margin-right: 5px;
    }
    .cart-card input[type="submit"]:hover {
        background: #7a0026;
    }

    /* Grand Total */
    .grand-total {
        margin-top: 25px;
        font-size: 20px;
        font-weight: 700;
        color: #333;
    }

    .cart-actions {
        margin-top: 20px;
        display: flex;
        gap: 15px;
    }
    .cart-actions a, .cart-actions input[type="submit"] {
        background: #A30034;
        color: #fff;
        padding: 10px 16px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 600;
        border: none;
        cursor: pointer;
        transition: background 0.2s ease;
    }
    .cart-actions a:hover, .cart-actions input[type="submit"]:hover {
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

<div class="container">
    <%
        Cart cart = (Cart)session.getAttribute("cart");
        double total = 0;
        
        if(cart != null) {
            HashMap<Integer,CartItem> items = cart.map;
            if(items != null && !items.isEmpty()) {
    %>
        <h1>Your Cart</h1>
        <div class="cart-grid">
        <% for(CartItem item : items.values()) { %>
            <div class="cart-card">
                <h3><%=item.getName()%></h3>
                <p>Price: &#8377;<%=item.getPrice()%></p>
                <form action="cartServlet">
                    <input type="hidden" name="itemId" value="<%=item.getItemId()%>">
                    Quantity: <input type="number" value="<%=item.getQuantity()%>" min="1" name="quantity">
                    <input type="submit" name="action" value="update">
                    <input type="submit" name="action" value="delete">
                </form>
                <p><strong>Sub-Total:</strong> &#8377;<%=item.getSubTotal()%></p>
            </div>
        <% 
                total += item.getSubTotal();
                session.setAttribute("total", total);
            } %>
        </div>
        <p class="grand-total">Grand Total: &#8377;<%=total%></p>

        <div class="cart-actions">
            <a href="home.jsp">Add More Items</a>
            <form action="bill.jsp">
                <input type="submit" name="buy" value="Buy Now">
            </form>
        </div>
    <%  } else { %>
        <h2>No Items in Cart..</h2>
    <% } } else { %>
        <h2>Your cart is empty.</h2>
    <% } %>
</div>

<footer>
    <p>© 2025 Byte2Bite. All rights reserved.</p>
</footer>

</body>
</html>
