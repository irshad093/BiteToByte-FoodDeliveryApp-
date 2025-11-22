<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.b2b.models.Cart" %>
<%@ page import="java.util.*" %>
<%@ page import="com.b2b.models.CartItem" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Billing - Byte2Bite</title>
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
    .back-btn {
    	
        text-decoration: none;
        padding: 8px 14px;
        background: #A30034;
        color: white;
        border-radius: 6px;
        font-weight: 600;
        transition: background 0.2s ease;
    }
    .back-btn::before {
    content: "\2190";   /* ← unicode arrow */
    margin-right: 8px;  /* space between arrow and text */
    font-weight: bold;
}
    
    
    .back-btn:hover {
        background: #7a0026;
    }

    /* Billing Section */
    .container {
        width: 85%;
        margin: 30px auto;
        background: #fff;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 20px;
    }
    table th, table td {
        border: 1px solid #ddd;
        padding: 12px;
        text-align: center;
    }
    table th {
        background: #A30034;
        color: #fff;
    }
    table tr:nth-child(even) {
        background: #f9f9f9;
    }
    .fee, .total {
        text-align: right;
        margin: 10px 0;
        font-weight: bold;
    }
    .total {
        color: #A30034;
        font-size: 18px;
    }

    /* Form Styling */
    form {
        margin-top: 20px;
    }
    label {
        font-weight: 600;
    }
    select, textarea {
        width: 100%;
        padding: 10px;
        margin: 8px 0;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
    }
    input[type="submit"] {
        padding: 10px 18px;
        background: #A30034;
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-weight: 600;
        transition: background 0.2s ease;
    }
    input[type="submit"]:hover {
        background: #7a0026;
    }

    /* Footer */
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

<!-- Header -->
<header>
    <div class="logo-box">
        <img src="images/logo.png" alt="Byte2Bite Logo">
        <h2>Byte2Bite</h2>
    </div>
    <a href="cart.jsp" class="back-btn">Back to Cart</a>
</header>

<div class="container">
<%  
    Cart cart = (Cart)session.getAttribute("cart");
    Double total = (Double)session.getAttribute("total");

    if(cart != null && !cart.map.isEmpty()) {
        HashMap<Integer,CartItem> items = cart.map;
%>
    <h2>Billing Details</h2>
    <table>
        <tr>
            <th>Item Name</th>
            <th>Quantity</th>
            <th>Price </th>
            <th>Sub-Total </th>
        </tr>
<%
        for(CartItem item : items.values()) {
%>
        <tr>
            <td><%=item.getName()%></td>
            <td><%=item.getQuantity()%></td>
            <td><%=item.getPrice()%></td>
            <td><%=item.getSubTotal()%></td>
        </tr>
<%
        }
%>
    </table>
    <p class="fee">Convenience Fee: &#8377;18.76</p>
    <p class="total">Total Bill: &#8377;<%=total + 18.76%></p>

    <!-- Payment & Address Form -->
    <form action="confirmServlet" method="post">
        <label for="paymentMode">Payment Mode:</label>
        <select id="paymentMode" name="paymentMode" required>
            <option value="">-- Select Payment Mode --</option>
            <option value="credit">Credit Card</option>
            <option value="debit">Debit Card</option>
            <option value="netbanking">Net Banking</option>
            <option value="upi">UPI</option>
            <option value="cod">Cash on Delivery</option>
        </select>

        <label for="address">Address:</label>
        <textarea id="address" name="address" rows="5" required></textarea>

        <input type="submit" value="Confirm Order">
    </form>
<%  } else { %>
    <h2>Your cart is empty. Please add items before billing.</h2>
<% } %>
</div>

<footer>
    <p>© 2025 Byte2Bite. All rights reserved.</p>
</footer>

</body>
</html>
