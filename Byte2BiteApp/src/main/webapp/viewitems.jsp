<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.b2b.models.ViewItems" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Ordered Items.b2b</title>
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

    .item-card {
        background: white;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        padding: 20px;
        margin-bottom: 20px;
        border-left: 6px solid #A30034; /* primary */
    }

    .item-card h3 {
        margin: 0;
        color: #A30034;
    }
    
    .back-btn::before {
    content: "\2190";   /* ← unicode arrow */
    margin-right: 8px;  /* space between arrow and text */
    font-weight: bold;
}

    .summary {
        background: white;
        border-radius: 10px;
        padding: 20px;
        text-align: center;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        font-size: 18px;
        font-weight: bold;
        color: #333;
    }
</style>
</head>
<body>

<header>
    <a href="home.jsp" class="back-btn">Order More</a>
</header>

<div class="container">
    <h1>Your Ordered Items</h1>

    <%
        double total = 0;
        List<ViewItems> items = (List<ViewItems>) session.getAttribute("items");

        if(items != null && !items.isEmpty()) {
            for(ViewItems item : items) {
    %>
                <div class="item-card">
                    <h3><%=item.getItemName()%></h3>
                    <p><strong>Quantity:</strong> <%=item.getQuantity()%></p>
                    <p><strong>Item Price:</strong> &#8377;<%=item.getItemTotal()%></p>
                </div>
    <%
                total += item.getItemTotal();
            }
    %>
            <div class="summary">
                Total Amount : &#8377;<%=total%>
            </div>
    <%
        } else {
    %>
            <h3 style="text-align:center; color:#777;">No Ordered Items Found</h3>
    <%
        }
    %>
</div>

</body>
</html>
